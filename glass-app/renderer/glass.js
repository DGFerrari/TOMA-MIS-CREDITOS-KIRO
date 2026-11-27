// Liquid Glass: captura la pantalla detrás de la ventana y la refracta con un shader WebGL2.
//
// Pipeline por frame de vídeo nuevo:
//   1. Sube el frame a u_video (solo cuando llega un frame nuevo).
//   2. Pase "compose": copia el frame a un acumulador, pero conserva los píxeles antiguos
//      en la zona donde está (o acaba de estar) el cursor -> el cursor capturado desaparece.
//   3. Genera mipmaps del acumulador -> desenfoque barato con textureLod.
// Pase final (solo si algo cambió): refracción + brillo sobre el canvas.

const PAD = 30;          // margen (CSS px) para la sombra; debe coincidir con main.js
const RADIUS = 36;       // radio de esquinas (CSS px)
const MAX_CAPTURE_W = 1440; // resolución máxima de captura (el cristal desenfoca, no hace falta más)
const MAX_CAPTURE_H = 900;
const CURSOR_TRAIL_MS = 180; // cuánto tiempo se enmascaran posiciones pasadas del cursor
const MAX_BOXES = 8;
// Caja del cursor relativa a su punto activo (DIP). Cubre flecha, mano e I-beam a escala 100-200%.
const CUR_BOX = { left: 18, top: 18, right: 44, bottom: 52 };

const canvas = document.getElementById('glass');
const video = document.getElementById('src');
const gl = canvas.getContext('webgl2', {
  premultipliedAlpha: true,
  alpha: true,
  antialias: false,
  powerPreference: 'high-performance',
});

let displayBounds = { x: 0, y: 0, width: screen.width, height: screen.height };
let stream = null;
let hasFrame = false;
let dirty = true;

// ---------- Shaders ----------
const VERT = `#version 300 es
in vec2 a_pos;
void main() { gl_Position = vec4(a_pos, 0.0, 1.0); }`;

// Copia el vídeo al acumulador salvo dentro de las cajas del cursor.
const COMPOSE_FRAG = `#version 300 es
precision highp float;
uniform sampler2D u_video;
uniform sampler2D u_prev;
uniform vec2 u_size;
uniform vec4 u_boxes[${MAX_BOXES}];
uniform int u_count;
uniform float u_hasPrev;
out vec4 outColor;
void main() {
  vec2 uv = gl_FragCoord.xy / u_size;
  bool hidden = false;
  for (int i = 0; i < ${MAX_BOXES}; i++) {
    if (i >= u_count) break;
    vec4 b = u_boxes[i];
    if (uv.x > b.x && uv.y > b.y && uv.x < b.z && uv.y < b.w) { hidden = true; break; }
  }
  if (hidden && u_hasPrev > 0.5) {
    outColor = texelFetch(u_prev, ivec2(gl_FragCoord.xy), 0);
  } else {
    outColor = texture(u_video, uv);
  }
}`;

const GLASS_FRAG = `#version 300 es
precision highp float;

uniform sampler2D u_tex;   // acumulador con mipmaps
uniform vec2  u_texSize;
uniform vec2  u_res;       // canvas en px físicos
uniform vec2  u_half;      // semitamaño del cristal en px físicos
uniform float u_radius;
uniform float u_dpr;
uniform vec4  u_winUV;     // xy = origen de la ventana en UV de pantalla, zw = tamaño en UV
uniform float u_ready;
uniform vec4  u_tint;      // rgb = color de tinte, a = intensidad (0 = sin tinte)
out vec4 outColor;

float sdRoundRect(vec2 p, vec2 b, float r) {
  vec2 q = abs(p) - b + r;
  return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

vec2 toUV(vec2 px) {
  return clamp(u_winUV.xy + (px / u_res) * u_winUV.zw, vec2(0.0), vec2(1.0));
}

// Desenfoque: 5 muestras trilineales sobre el nivel de mipmap adecuado
vec3 blurred(vec2 px, float radiusPx) {
  float texelsPerPx = (u_winUV.z * u_texSize.x) / u_res.x;
  float lod = max(log2(radiusPx * texelsPerPx), 0.0);
  float o = radiusPx * 0.5;
  vec3 c = textureLod(u_tex, toUV(px), lod).rgb * 0.4;
  c += textureLod(u_tex, toUV(px + vec2( o,  o)), lod).rgb * 0.15;
  c += textureLod(u_tex, toUV(px + vec2(-o,  o)), lod).rgb * 0.15;
  c += textureLod(u_tex, toUV(px + vec2( o, -o)), lod).rgb * 0.15;
  c += textureLod(u_tex, toUV(px + vec2(-o, -o)), lod).rgb * 0.15;
  return c;
}

vec3 saturate3(vec3 c, float s) {
  float l = dot(c, vec3(0.2126, 0.7152, 0.0722));
  return mix(vec3(l), c, s);
}

void main() {
  vec2 px = vec2(gl_FragCoord.x, u_res.y - gl_FragCoord.y);
  vec2 p = px - u_res * 0.5;
  float d = sdRoundRect(p, u_half, u_radius);

  // ----- Sombra exterior -----
  if (d > 1.0) {
    float ds = sdRoundRect(p - vec2(0.0, 6.0 * u_dpr), u_half, u_radius);
    float sh = 0.28 * exp(-max(ds, 0.0) / (10.0 * u_dpr));
    outColor = vec4(0.0, 0.0, 0.0, sh);
    return;
  }

  // Normal hacia fuera (gradiente del SDF)
  vec2 e = vec2(1.0, 0.0);
  vec2 n = normalize(vec2(
    sdRoundRect(p + e.xy, u_half, u_radius) - sdRoundRect(p - e.xy, u_half, u_radius),
    sdRoundRect(p + e.yx, u_half, u_radius) - sdRoundRect(p - e.yx, u_half, u_radius)
  ) + 1e-6);

  float dist = -d;
  float bezel = min(min(u_half.x, u_half.y) * 0.6, 34.0 * u_dpr);
  float edge = 1.0 - clamp(dist / bezel, 0.0, 1.0); // 1 en el borde, 0 en la zona plana

  float disp = pow(edge, 2.2) * 42.0 * u_dpr;
  float blurR = (2.5 + 4.0 * edge) * u_dpr;
  vec2 q = px - n * disp;

  vec3 col;
  if (edge > 0.02) {
    // Aberración cromática solo en el bisel
    vec2 ca = n * disp * 0.18 * edge;
    col.r = blurred(q - ca, blurR).r;
    col.g = blurred(q,      blurR).g;
    col.b = blurred(q + ca, blurR).b;
  } else {
    col = blurred(q, blurR);
  }

  if (u_ready < 0.5) {
    col = mix(vec3(0.55, 0.62, 0.75), vec3(0.30, 0.35, 0.45), px.y / u_res.y);
  }

  col = saturate3(col, 1.35);
  col = col * 1.04 + 0.03;
  col = mix(col, vec3(1.0), 0.06);

  // Tinte: el color se modula con la luminancia del fondo para que se siga
  // viendo lo que hay detrás (como un vidrio de color, no una capa opaca).
  // Se aplica antes de los brillos, que siguen siendo blancos.
  float luma = dot(col, vec3(0.2126, 0.7152, 0.0722));
  vec3 tinted = u_tint.rgb * (0.45 + 0.75 * luma);
  col = mix(col, tinted, u_tint.a);

  vec2 uvLocal = (p / u_half) * 0.5 + 0.5;
  col += vec3(0.07) * smoothstep(1.0, 0.0, uvLocal.y);

  vec2 L = normalize(vec2(-0.55, -0.85));
  float ndl = dot(n, L);
  float rim = smoothstep(2.2 * u_dpr, 0.0, dist);
  float rimWide = smoothstep(14.0 * u_dpr, 0.0, dist);
  float spec = pow(max(ndl, 0.0), 2.0) + 0.55 * pow(max(-ndl, 0.0), 3.0);
  col += vec3(1.0) * rim * (0.25 + 0.75 * spec);
  col += vec3(1.0) * rimWide * 0.12 * spec;
  col *= 1.0 - 0.08 * rimWide * max(n.y, 0.0);

  float alpha = clamp(0.5 - d, 0.0, 1.0);
  outColor = vec4(clamp(col, 0.0, 1.0) * alpha, alpha);
}`;

// ---------- Utilidades GL ----------
function compile(type, src) {
  const s = gl.createShader(type);
  gl.shaderSource(s, src);
  gl.compileShader(s);
  if (!gl.getShaderParameter(s, gl.COMPILE_STATUS)) throw new Error(gl.getShaderInfoLog(s));
  return s;
}

function program(fragSrc, uniforms) {
  const p = gl.createProgram();
  gl.attachShader(p, compile(gl.VERTEX_SHADER, VERT));
  gl.attachShader(p, compile(gl.FRAGMENT_SHADER, fragSrc));
  gl.bindAttribLocation(p, 0, 'a_pos');
  gl.linkProgram(p);
  if (!gl.getProgramParameter(p, gl.LINK_STATUS)) throw new Error(gl.getProgramInfoLog(p));
  const u = {};
  uniforms.forEach((n) => (u[n] = gl.getUniformLocation(p, n)));
  return { p, u };
}

function makeTex(mipmaps) {
  const t = gl.createTexture();
  gl.bindTexture(gl.TEXTURE_2D, t);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, mipmaps ? gl.LINEAR_MIPMAP_LINEAR : gl.LINEAR);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
  gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, 1, 1, 0, gl.RGBA, gl.UNSIGNED_BYTE, new Uint8Array([128, 128, 128, 255]));
  return t;
}

const compose = program(COMPOSE_FRAG, ['u_video', 'u_prev', 'u_size', 'u_boxes', 'u_count', 'u_hasPrev']);
// Ojo: no llamar a esta variable "glass", choca con window.glass del preload
const glassProg = program(GLASS_FRAG, ['u_tex', 'u_texSize', 'u_res', 'u_half', 'u_radius', 'u_dpr', 'u_winUV', 'u_ready', 'u_tint']);

// Triángulo que cubre todo el viewport
const vao = gl.createVertexArray();
gl.bindVertexArray(vao);
gl.bindBuffer(gl.ARRAY_BUFFER, gl.createBuffer());
gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 3, -1, -1, 3]), gl.STATIC_DRAW);
gl.enableVertexAttribArray(0);
gl.vertexAttribPointer(0, 2, gl.FLOAT, false, 0, 0);

const videoTex = makeTex(false);
// Ping-pong: acc[cur] es el último resultado limpio (sin cursor)
const acc = [makeTex(true), makeTex(true)];
const fbo = [gl.createFramebuffer(), gl.createFramebuffer()];
let cur = 0;
let accW = 0;
let accH = 0;
let accValid = false;

function ensureAccumulator(w, h) {
  if (w === accW && h === accH) return;
  accW = w;
  accH = h;
  accValid = false;
  const levels = Math.floor(Math.log2(Math.max(w, h))) + 1;
  for (let i = 0; i < 2; i++) {
    // Textura inmutable con todos los niveles de mipmap
    gl.deleteTexture(acc[i]);
    acc[i] = gl.createTexture();
    gl.bindTexture(gl.TEXTURE_2D, acc[i]);
    gl.texStorage2D(gl.TEXTURE_2D, levels, gl.RGBA8, w, h);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR_MIPMAP_LINEAR);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
    gl.bindFramebuffer(gl.FRAMEBUFFER, fbo[i]);
    gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, acc[i], 0);
  }
  gl.bindFramebuffer(gl.FRAMEBUFFER, null);
}

// ---------- Cursor ----------
const cursorTrail = []; // { x, y, t } en DIP de pantalla

window.glass.onCursor((p) => {
  cursorTrail.push({ x: p.x, y: p.y, t: performance.now() });
  if (cursorTrail.length > 64) cursorTrail.shift();
});

const boxData = new Float32Array(MAX_BOXES * 4);

// Cajas (en UV de la captura) de la posición actual y de las recientes,
// para cubrir el retraso entre el cursor real y el frame capturado.
function cursorBoxes() {
  const now = performance.now();
  while (cursorTrail.length > 1 && now - cursorTrail[1].t > CURSOR_TRAIL_MS) cursorTrail.shift();
  if (!cursorTrail.length) return 0;

  const b = displayBounds;
  const step = Math.max(1, Math.ceil(cursorTrail.length / MAX_BOXES));
  let count = 0;
  for (let i = cursorTrail.length - 1; i >= 0 && count < MAX_BOXES; i -= step) {
    const c = cursorTrail[i];
    boxData[count * 4 + 0] = (c.x - CUR_BOX.left - b.x) / b.width;
    boxData[count * 4 + 1] = (c.y - CUR_BOX.top - b.y) / b.height;
    boxData[count * 4 + 2] = (c.x + CUR_BOX.right - b.x) / b.width;
    boxData[count * 4 + 3] = (c.y + CUR_BOX.bottom - b.y) / b.height;
    count++;
  }
  // Asegura que la posición más antigua del rastro también queda cubierta
  if (count < MAX_BOXES && step > 1) {
    const c = cursorTrail[0];
    boxData.set(
      [
        (c.x - CUR_BOX.left - b.x) / b.width,
        (c.y - CUR_BOX.top - b.y) / b.height,
        (c.x + CUR_BOX.right - b.x) / b.width,
        (c.y + CUR_BOX.bottom - b.y) / b.height,
      ],
      count * 4
    );
    count++;
  }
  return count;
}

// ---------- Captura ----------
let rvfcHandle = null;

async function startCapture() {
  if (rvfcHandle !== null) video.cancelVideoFrameCallback(rvfcHandle);
  rvfcHandle = null;
  if (stream) stream.getTracks().forEach((t) => t.stop());
  hasFrame = false;
  accValid = false;
  try {
    stream = await navigator.mediaDevices.getDisplayMedia({
      video: {
        width: { max: MAX_CAPTURE_W },
        height: { max: MAX_CAPTURE_H },
        frameRate: { ideal: 60, max: 60 },
      },
      audio: false,
    });
    video.srcObject = stream;
    await video.play();
    rvfcHandle = video.requestVideoFrameCallback(onVideoFrame);
  } catch (err) {
    console.error('Error iniciando la captura:', err);
  }
}

// Solo se procesa la captura cuando llega un frame nuevo
function onVideoFrame() {
  const w = video.videoWidth;
  const h = video.videoHeight;
  if (w && h) {
    ensureAccumulator(w, h);

    gl.activeTexture(gl.TEXTURE0);
    gl.bindTexture(gl.TEXTURE_2D, videoTex);
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, video);

    const next = 1 - cur;
    gl.bindFramebuffer(gl.FRAMEBUFFER, fbo[next]);
    gl.viewport(0, 0, w, h);
    gl.useProgram(compose.p);
    gl.uniform1i(compose.u.u_video, 0);
    gl.activeTexture(gl.TEXTURE1);
    gl.bindTexture(gl.TEXTURE_2D, acc[cur]);
    gl.uniform1i(compose.u.u_prev, 1);
    gl.uniform2f(compose.u.u_size, w, h);
    const count = cursorBoxes();
    gl.uniform4fv(compose.u.u_boxes, boxData);
    gl.uniform1i(compose.u.u_count, count);
    gl.uniform1f(compose.u.u_hasPrev, accValid ? 1 : 0);
    gl.drawArrays(gl.TRIANGLES, 0, 3);
    gl.bindFramebuffer(gl.FRAMEBUFFER, null);

    gl.activeTexture(gl.TEXTURE0);
    gl.bindTexture(gl.TEXTURE_2D, acc[next]);
    gl.generateMipmap(gl.TEXTURE_2D);

    cur = next;
    accValid = true;
    hasFrame = true;
    dirty = true;
  }
  rvfcHandle = video.requestVideoFrameCallback(onVideoFrame);
}

window.glass.onDisplayInfo((info) => {
  displayBounds = info.bounds;
  dirty = true;
  if (info.changed) startCapture();
});

// ---------- Render ----------
let lastX = NaN;
let lastY = NaN;

function frame() {
  const dpr = window.devicePixelRatio || 1;
  const w = Math.round(window.innerWidth * dpr);
  const h = Math.round(window.innerHeight * dpr);
  if (canvas.width !== w || canvas.height !== h) {
    canvas.width = w;
    canvas.height = h;
    dirty = true;
  }
  if (window.screenX !== lastX || window.screenY !== lastY) {
    lastX = window.screenX;
    lastY = window.screenY;
    dirty = true;
  }

  if (dirty) {
    dirty = false;
    const b = displayBounds;
    gl.bindFramebuffer(gl.FRAMEBUFFER, null);
    gl.viewport(0, 0, w, h);
    gl.useProgram(glassProg.p);
    gl.activeTexture(gl.TEXTURE0);
    gl.bindTexture(gl.TEXTURE_2D, acc[cur]);
    gl.uniform1i(glassProg.u.u_tex, 0);
    gl.uniform2f(glassProg.u.u_texSize, accW || 1, accH || 1);
    gl.uniform2f(glassProg.u.u_res, w, h);
    gl.uniform2f(glassProg.u.u_half, (window.innerWidth / 2 - PAD) * dpr, (window.innerHeight / 2 - PAD) * dpr);
    // El radio no puede superar la mitad del lado más corto
    const radius = Math.min(RADIUS, window.innerWidth / 2 - PAD, window.innerHeight / 2 - PAD);
    gl.uniform1f(glassProg.u.u_radius, radius * dpr);
    gl.uniform1f(glassProg.u.u_dpr, dpr);
    gl.uniform4f(
      glassProg.u.u_winUV,
      (lastX - b.x) / b.width,
      (lastY - b.y) / b.height,
      window.innerWidth / b.width,
      window.innerHeight / b.height
    );
    gl.uniform1f(glassProg.u.u_ready, hasFrame ? 1 : 0);
    gl.uniform4f(glassProg.u.u_tint, tint.r, tint.g, tint.b, tint.enabled ? tint.strength : 0);
    gl.clearColor(0, 0, 0, 0);
    gl.clear(gl.COLOR_BUFFER_BIT);
    gl.drawArrays(gl.TRIANGLES, 0, 3);
  }
  requestAnimationFrame(frame);
}

// ---------- Tinte ----------
const TINT_KEY = 'glass-tint';
const tint = { enabled: false, hex: '#4f8cff', r: 0, g: 0, b: 0, strength: 0.35 };

function hexToRgb(hex) {
  const n = parseInt(hex.slice(1), 16);
  return [((n >> 16) & 255) / 255, ((n >> 8) & 255) / 255, (n & 255) / 255];
}

const tintBtn = document.getElementById('tint-btn');
const tintPanel = document.getElementById('tint-panel');
const tintCustom = document.getElementById('tint-custom');
const tintStrength = document.getElementById('tint-strength');
const swatches = [...tintPanel.querySelectorAll('.swatch[data-color]')];
// Color de cada muestra desde JS (la CSP no permite atributos style en el HTML)
swatches.forEach((s) => {
  if (s.dataset.color !== 'none') s.style.setProperty('--c', s.dataset.color);
});

function applyTint(save = true) {
  [tint.r, tint.g, tint.b] = hexToRgb(tint.hex);
  tintCustom.value = tint.hex;
  tintStrength.value = Math.round(tint.strength * 100);
  tintBtn.style.background = tint.enabled ? tint.hex : '';
  swatches.forEach((s) => {
    const active = tint.enabled ? s.dataset.color === tint.hex : s.dataset.color === 'none';
    s.setAttribute('aria-pressed', String(active));
  });
  dirty = true;
  if (save) {
    localStorage.setItem(
      TINT_KEY,
      JSON.stringify({ enabled: tint.enabled, hex: tint.hex, strength: tint.strength })
    );
  }
}

function setTintPanel(open) {
  tintPanel.hidden = !open;
  tintBtn.setAttribute('aria-expanded', String(open));
}

try {
  const saved = JSON.parse(localStorage.getItem(TINT_KEY) || 'null');
  if (saved && /^#[0-9a-f]{6}$/i.test(saved.hex)) {
    tint.enabled = !!saved.enabled;
    tint.hex = saved.hex.toLowerCase();
    tint.strength = Math.min(Math.max(Number(saved.strength) || 0.35, 0.05), 0.9);
  }
} catch {
  /* valores guardados corruptos: se usan los de por defecto */
}
applyTint(false);

tintBtn.addEventListener('click', () => setTintPanel(tintPanel.hidden));

swatches.forEach((s) =>
  s.addEventListener('click', () => {
    if (s.dataset.color === 'none') {
      tint.enabled = false;
    } else {
      tint.enabled = true;
      tint.hex = s.dataset.color;
    }
    applyTint();
  })
);

// "input" actualiza en vivo mientras se elige en el selector nativo
tintCustom.addEventListener('input', () => {
  tint.enabled = true;
  tint.hex = tintCustom.value.toLowerCase();
  applyTint();
});

tintStrength.addEventListener('input', () => {
  tint.strength = Number(tintStrength.value) / 100;
  if (!tint.enabled) tint.enabled = true;
  applyTint();
});

// ---------- Redimensionado ----------
// Captura del puntero: los movimientos siguen llegando aunque el ratón salga de la ventana.
document.querySelectorAll('.rz').forEach((el) => {
  el.addEventListener('pointerdown', (e) => {
    if (e.button !== 0) return;
    el.setPointerCapture(e.pointerId);
    window.glass.resizeStart(el.dataset.edge);
  });
  el.addEventListener('pointermove', (e) => {
    if (el.hasPointerCapture(e.pointerId)) window.glass.resizeMove();
  });
  const end = (e) => {
    if (el.hasPointerCapture(e.pointerId)) el.releasePointerCapture(e.pointerId);
    window.glass.resizeEnd();
  };
  el.addEventListener('pointerup', end);
  el.addEventListener('lostpointercapture', () => window.glass.resizeEnd());
});

// ---------- Controles ----------
document.getElementById('close').addEventListener('click', () => window.glass.close());
window.addEventListener('keydown', (e) => {
  if (e.key !== 'Escape') return;
  // Esc cierra primero el panel de tinte; si ya está cerrado, cierra la app
  if (!tintPanel.hidden) {
    setTintPanel(false);
    tintBtn.focus();
  } else {
    window.glass.close();
  }
});

window.glass.getDisplayInfo().then((info) => (displayBounds = info.bounds));
requestAnimationFrame(frame);
