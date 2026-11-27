'use strict';

const api = window.aero;
const $ = (id) => document.getElementById(id);

const els = {
  title: $('title'), artist: $('artist'), album: $('album'), chip: $('chip'),
  cover: $('cover'), coverImg: $('coverImg'),
  seek: $('seek'), current: $('current'), duration: $('duration'),
  play: $('btnPlay'), prev: $('btnPrev'), next: $('btnNext'),
  shuffle: $('btnShuffle'), repeat: $('btnRepeat'),
  volume: $('volume'), mute: $('btnMute'),
  list: $('list'), empty: $('empty'), count: $('count'), drop: $('drop'),
  viz: $('viz'), bubbles: $('bubbles'),
};

const STORAGE_KEY = 'aero-player-state';
const audio = new Audio();
audio.preload = 'metadata';

const state = {
  tracks: [],        // [{ path, error? }]
  index: -1,
  shuffle: false,
  repeat: 'off',     // 'off' | 'all' | 'one'
  seeking: false,
  lastVolume: 0.8,
  errorStreak: 0,
};
const metaCache = new Map();

// ---------- Utilidades ----------
const toUrl = (p) => `app://bundle/media/${encodeURIComponent(p)}`;
const baseName = (p) => p.split(/[\\/]/).pop().replace(/\.[^.]+$/, '');
const fmtTime = (s) => {
  if (!Number.isFinite(s) || s < 0) return '0:00';
  s = Math.floor(s);
  const h = Math.floor(s / 3600);
  const m = Math.floor((s % 3600) / 60);
  const sec = String(s % 60).padStart(2, '0');
  return h ? `${h}:${String(m).padStart(2, '0')}:${sec}` : `${m}:${sec}`;
};
// Segmentos encendidos por dígito (a=arriba, b/c=derecha, d=abajo, e/f=izquierda, g=centro)
const SEGMENTS = {
  0: 'abcdef', 1: 'bc', 2: 'abdeg', 3: 'abcdg', 4: 'bcfg',
  5: 'acdfg', 6: 'acdefg', 7: 'abc', 8: 'abcdefg', 9: 'abcdfg',
};
// Escribe un tiempo; si el elemento tiene data-seg se dibuja como display de 7 segmentos
function setTime(el, seconds) {
  const text = fmtTime(seconds);
  if (!('seg' in el.dataset)) { el.textContent = text; return; }
  if (el.dataset.value === text) return;
  el.dataset.value = text;
  el.setAttribute('aria-label', text);
  el.replaceChildren(...[...text].map((ch) => {
    const d = document.createElement('span');
    if (ch === ':') { d.className = 'seg-colon'; return d; }
    d.className = 'seg-digit';
    for (const k of 'abcdefg') {
      const s = document.createElement('i');
      s.className = SEGMENTS[ch].includes(k) ? `s-${k} on` : `s-${k}`;
      d.append(s);
    }
    return d;
  }));
}
const fillRange = (el) => {
  const p = ((el.value - el.min) / (el.max - el.min)) * 100;
  el.style.setProperty('--p', `${p}%`);
};

function getMeta(p) {
  if (!metaCache.has(p)) {
    metaCache.set(p, api.readMeta(p)
      .then((m) => m || { title: baseName(p), artist: '', album: '', cover: null })
      .catch(() => ({ title: baseName(p), artist: '', album: '', cover: null })));
  }
  return metaCache.get(p);
}

// ---------- Persistencia ----------
function save() {
  try {
    localStorage.setItem(STORAGE_KEY, JSON.stringify({
      paths: state.tracks.map((t) => t.path),
      index: state.index,
      volume: audio.volume,
      shuffle: state.shuffle,
      repeat: state.repeat,
    }));
  } catch { /* almacenamiento lleno o no disponible */ }
}

function load() {
  try {
    const s = JSON.parse(localStorage.getItem(STORAGE_KEY) || 'null');
    if (!s) return;
    state.tracks = Array.isArray(s.paths) ? s.paths.filter((p) => typeof p === 'string').map((path) => ({ path })) : [];
    state.shuffle = !!s.shuffle;
    state.repeat = ['off', 'all', 'one'].includes(s.repeat) ? s.repeat : 'off';
    if (typeof s.volume === 'number') audio.volume = Math.min(1, Math.max(0, s.volume));
    if (Number.isInteger(s.index) && s.index >= 0 && s.index < state.tracks.length) state.index = s.index;
  } catch { /* estado corrupto: se ignora */ }
}

// ---------- Audio / visualizador ----------
let ctx = null;
let analyser = null;
let freq = null;

function ensureGraph() {
  if (!ctx) {
    ctx = new AudioContext();
    const src = ctx.createMediaElementSource(audio);
    analyser = ctx.createAnalyser();
    analyser.fftSize = 256;
    analyser.smoothingTimeConstant = 0.78;
    src.connect(analyser);
    analyser.connect(ctx.destination);
    freq = new Uint8Array(analyser.frequencyBinCount);
  }
  if (ctx.state === 'suspended') ctx.resume();
}

const BARS = 36;
const LCD_BARS = 16;
const levels = new Float32Array(BARS);
const peaks = new Float32Array(BARS);
const g = els.viz.getContext('2d');
const vizMode = document.body.dataset.viz || 'aero';
const trackLevel = 'level' in document.body.dataset; // el skin usa --level para animar con la música
let level = 0;
let lastLevel = '';

function resizeCanvas() {
  // clientWidth/Height no se ven afectados por transformaciones CSS (animación de entrada)
  const dpr = window.devicePixelRatio || 1;
  els.viz.width = Math.round(els.viz.clientWidth * dpr);
  els.viz.height = Math.round(els.viz.clientHeight * dpr);
  g.setTransform(dpr, 0, 0, dpr, 0, 0);
}

function updateLevels(n, live, t) {
  for (let i = 0; i < n; i++) {
    let target;
    if (live) {
      // Mapeo casi logarítmico para que los graves no acaparen todo
      const bin = Math.min(freq.length - 1, Math.floor(Math.pow(i / n, 1.7) * freq.length * 0.72) + 1);
      target = freq[bin] / 255;
    } else {
      target = 0.06 + 0.04 * Math.sin(t / 700 + i * 0.45 * (BARS / n));
    }
    levels[i] += (target - levels[i]) * 0.3;
    peaks[i] = Math.max(peaks[i] - 0.006, levels[i]);
  }
}

// Colores del LCD configurables por skin con variables CSS en #viz
const vizStyle = getComputedStyle(els.viz);
const vizVar = (name, fallback) => vizStyle.getPropertyValue(name).trim() || fallback;
const LCD_COLORS = {
  on: vizVar('--viz-on', '#8ff4ff'),
  hi: vizVar('--viz-hi', '#eafdff'),
  peak: vizVar('--viz-peak', '#d6fbff'),
  off: vizVar('--viz-off', 'rgba(143,244,255,0.1)'),
};

// Barras segmentadas tipo pantalla LCD
function drawLcd(w, h) {
  const gap = 3;
  const step = 4;
  const bw = (w - gap * (LCD_BARS - 1)) / LCD_BARS;
  const rows = Math.floor((h + 1) / step);
  for (let i = 0; i < LCD_BARS; i++) {
    const lit = Math.round(levels[i] * rows);
    const peak = Math.min(rows - 1, Math.round(peaks[i] * rows));
    const x = i * (bw + gap);
    for (let r = 0; r < rows; r++) {
      if (r < lit) g.fillStyle = r >= rows * 0.75 ? LCD_COLORS.hi : LCD_COLORS.on;
      else if (r === peak && peak > 0) g.fillStyle = LCD_COLORS.peak;
      else g.fillStyle = LCD_COLORS.off;
      g.fillRect(x, h - (r + 1) * step + 1, bw, step - 1);
    }
  }
}

function drawViz(t) {
  requestAnimationFrame(drawViz);
  const w = els.viz.clientWidth;
  const h = els.viz.clientHeight;
  g.clearRect(0, 0, w, h);

  const live = analyser && !audio.paused;
  if (live) analyser.getByteFrequencyData(freq);

  if (trackLevel) {
    let target = 0;
    if (live) {
      let sum = 0;
      for (let i = 1; i < 24; i++) sum += freq[i];
      target = Math.min(1, (sum / 23 / 255) * 1.35);
    }
    level += (target - level) * (target > level ? 0.5 : 0.12);
    const v = level.toFixed(2);
    if (v !== lastLevel) {
      lastLevel = v;
      document.body.style.setProperty('--level', v);
    }
  }

  if (vizMode === 'lcd') {
    updateLevels(LCD_BARS, live, t);
    drawLcd(w, h);
    return;
  }
  updateLevels(BARS, live, t);

  const base = h * 0.74;           // línea base; debajo va el reflejo
  const maxH = base - 10;
  const gap = 4;
  const bw = (w - 16 - gap * (BARS - 1)) / BARS;

  const grad = g.createLinearGradient(0, base - maxH, 0, base);
  grad.addColorStop(0, '#d9ff8a');
  grad.addColorStop(0.45, '#5fdc4a');
  grad.addColorStop(1, '#13a3e6');

  for (let i = 0; i < BARS; i++) {
    const x = 8 + i * (bw + gap);
    const bh = Math.max(3, levels[i] * maxH);

    // Barra
    g.fillStyle = grad;
    g.beginPath();
    g.roundRect(x, base - bh, bw, bh, [bw / 2, bw / 2, 2, 2]);
    g.fill();

    // Brillo vítreo en la mitad izquierda
    g.fillStyle = 'rgba(255,255,255,0.38)';
    g.beginPath();
    g.roundRect(x + 1, base - bh + 1, bw * 0.42, Math.max(1, bh - 2), bw / 3);
    g.fill();

    // Reflejo
    g.fillStyle = 'rgba(80,200,255,0.18)';
    g.fillRect(x, base + 2, bw, Math.min(h - base - 2, bh * 0.35));

    // Burbuja de pico
    const py = base - peaks[i] * maxH - 7;
    const r = Math.max(2.2, bw * 0.32);
    const bub = g.createRadialGradient(x + bw / 2 - r / 3, py - r / 3, 0.5, x + bw / 2, py, r);
    bub.addColorStop(0, 'rgba(255,255,255,0.95)');
    bub.addColorStop(0.5, 'rgba(190,245,255,0.5)');
    bub.addColorStop(1, 'rgba(255,255,255,0.85)');
    g.fillStyle = bub;
    g.beginPath();
    g.arc(x + bw / 2, py, r, 0, Math.PI * 2);
    g.fill();
  }

  // Línea de horizonte brillante
  g.fillStyle = 'rgba(255,255,255,0.7)';
  g.fillRect(4, base + 0.5, w - 8, 1);
}

// ---------- UI ----------
function setPlayingUI(playing) {
  document.body.classList.toggle('playing', playing);
  els.play.setAttribute('aria-label', playing ? 'Pausa' : 'Reproducir');
  els.chip.textContent = state.index < 0 ? 'Listo' : playing ? 'Reproduciendo' : 'En pausa';
}

function resetNowPlaying() {
  els.title.textContent = 'Sin reproducción';
  els.artist.textContent = 'Arrastra canciones aquí o usa “Archivos”';
  els.album.textContent = '';
  els.cover.classList.remove('has-art');
  els.coverImg.removeAttribute('src');
  setTime(els.current, 0);
  setTime(els.duration, 0);
  els.seek.value = 0;
  fillRange(els.seek);
  document.title = 'Aero Player';
  setPlayingUI(false);
}

function showMeta(m) {
  els.title.textContent = m.title;
  els.artist.textContent = m.artist || 'Artista desconocido';
  els.album.textContent = m.album || '';
  if (m.cover) {
    els.coverImg.src = m.cover;
    els.cover.classList.add('has-art');
  } else {
    els.coverImg.removeAttribute('src');
    els.cover.classList.remove('has-art');
  }
  document.title = `${m.title} · Aero Player`;

  if ('mediaSession' in navigator) {
    navigator.mediaSession.metadata = new MediaMetadata({
      title: m.title,
      artist: m.artist || '',
      album: m.album || '',
      artwork: m.cover ? [{ src: m.cover }] : [],
    });
  }
}

function renderList() {
  els.list.textContent = '';
  els.count.textContent = String(state.tracks.length);
  els.empty.classList.toggle('show', state.tracks.length === 0);

  const frag = document.createDocumentFragment();
  state.tracks.forEach((track, i) => {
    const li = document.createElement('li');
    li.className = 'track';
    if (i === state.index) li.classList.add('active');
    if (track.error) li.classList.add('error');

    const main = document.createElement('button');
    main.className = 'track-main';
    main.dataset.index = String(i);

    const num = document.createElement('span');
    num.className = 'num';
    num.textContent = String(i + 1);

    const eq = document.createElement('span');
    eq.className = 'eq';
    eq.append(document.createElement('i'), document.createElement('i'), document.createElement('i'));

    const txt = document.createElement('span');
    txt.className = 'txt';
    const tTitle = document.createElement('span');
    tTitle.className = 't-title';
    tTitle.textContent = baseName(track.path);
    const tArtist = document.createElement('span');
    tArtist.className = 't-artist';
    txt.append(tTitle, tArtist);

    main.append(num, eq, txt);
    main.setAttribute('aria-label', `Reproducir ${tTitle.textContent}`);

    const rm = document.createElement('button');
    rm.className = 'track-remove';
    rm.dataset.remove = String(i);
    rm.setAttribute('aria-label', `Quitar ${tTitle.textContent}`);
    rm.textContent = '×';

    li.append(main, rm);
    frag.append(li);

    getMeta(track.path).then((m) => {
      tTitle.textContent = m.title;
      tArtist.textContent = m.artist || 'Artista desconocido';
      main.setAttribute('aria-label', `Reproducir ${m.title}`);
    });
  });
  els.list.append(frag);
  updateTrackNo();
}

function updateTrackNo() {
  const el = $('trackNo'); // opcional, solo en algunos skins
  if (!el) return;
  const pad = (n) => String(n).padStart(2, '0');
  el.textContent = state.index >= 0 ? `${pad(state.index + 1)}/${pad(state.tracks.length)}` : '--/--';
}

function highlightActive() {
  [...els.list.children].forEach((li, i) => li.classList.toggle('active', i === state.index));
  updateTrackNo();
  // Desplaza solo la lista (scrollIntoView movería también contenedores ocultos del skin)
  const li = els.list.children[state.index];
  if (!li) return;
  const { scrollTop, clientHeight } = els.list;
  if (li.offsetTop < scrollTop) {
    els.list.scrollTo({ top: li.offsetTop, behavior: 'smooth' });
  } else if (li.offsetTop + li.offsetHeight > scrollTop + clientHeight) {
    els.list.scrollTo({ top: li.offsetTop + li.offsetHeight - clientHeight, behavior: 'smooth' });
  }
}

function updateToggles() {
  els.shuffle.classList.toggle('active', state.shuffle);
  els.shuffle.setAttribute('aria-pressed', String(state.shuffle));
  els.repeat.classList.toggle('active', state.repeat !== 'off');
  els.repeat.dataset.mode = state.repeat;
  els.repeat.setAttribute('aria-pressed', String(state.repeat !== 'off'));
  els.repeat.title = { off: 'Repetir: no', all: 'Repetir: todo', one: 'Repetir: una' }[state.repeat];
}

function updateVolumeUI() {
  els.volume.value = Math.round(audio.volume * 100);
  fillRange(els.volume);
  els.mute.classList.toggle('muted', audio.volume === 0);
}

// ---------- Reproducción ----------
async function playIndex(i, autoplay = true) {
  if (i < 0 || i >= state.tracks.length) return;
  state.index = i;
  const track = state.tracks[i];
  audio.src = toUrl(track.path);
  highlightActive();
  save();

  if (autoplay) {
    ensureGraph();
    try { await audio.play(); } catch (e) { if (e.name !== 'AbortError') console.error(e); }
  } else {
    setPlayingUI(false);
  }

  const m = await getMeta(track.path);
  if (state.index === i) showMeta(m);
}

function pickNext(dir) {
  const n = state.tracks.length;
  if (!n) return -1;
  if (state.shuffle && n > 1) {
    let r;
    do { r = Math.floor(Math.random() * n); } while (r === state.index);
    return r;
  }
  const j = state.index + dir;
  if (j >= n) return state.repeat === 'all' ? 0 : -1;
  if (j < 0) return state.repeat === 'all' ? n - 1 : 0;
  return j;
}

function togglePlay() {
  if (!state.tracks.length) return;
  if (state.index < 0 || !audio.src) return void playIndex(Math.max(0, state.index));
  if (audio.paused) {
    ensureGraph();
    audio.play().catch((e) => console.error(e));
  } else {
    audio.pause();
  }
}

function next() {
  const j = pickNext(1);
  if (j >= 0) playIndex(j);
}

function prev() {
  if (audio.currentTime > 3) { audio.currentTime = 0; return; }
  const j = pickNext(-1);
  if (j >= 0) playIndex(j);
}

function stop() {
  audio.pause();
  audio.removeAttribute('src');
  audio.load();
}

async function addPaths(paths) {
  if (!paths?.length) return;
  const files = await api.expandPaths(paths);
  addFiles(files);
}

function addFiles(files) {
  const known = new Set(state.tracks.map((t) => t.path));
  const fresh = files.filter((p) => !known.has(p));
  if (!fresh.length) return;
  const firstNew = state.tracks.length;
  state.tracks.push(...fresh.map((path) => ({ path })));
  renderList();
  save();
  if (state.index < 0 || (!audio.src && audio.paused)) playIndex(firstNew);
}

function removeTrack(i) {
  const wasCurrent = i === state.index;
  const wasPlaying = !audio.paused;
  state.tracks.splice(i, 1);

  if (!state.tracks.length) {
    state.index = -1;
    stop();
    resetNowPlaying();
  } else if (wasCurrent) {
    playIndex(Math.min(i, state.tracks.length - 1), wasPlaying);
  } else if (i < state.index) {
    state.index--;
  }
  renderList();
  save();
}

function clearList() {
  state.tracks = [];
  state.index = -1;
  stop();
  resetNowPlaying();
  renderList();
  save();
}

// ---------- Eventos de audio ----------
audio.addEventListener('play', () => setPlayingUI(true));
audio.addEventListener('pause', () => setPlayingUI(false));
audio.addEventListener('playing', () => {
  state.errorStreak = 0;
  const t = state.tracks[state.index];
  if (t?.error) { t.error = false; els.list.children[state.index]?.classList.remove('error'); }
});

audio.addEventListener('loadedmetadata', () => {
  setTime(els.duration, audio.duration);
});

audio.addEventListener('timeupdate', () => {
  if (state.seeking || !audio.duration) return;
  setTime(els.current, audio.currentTime);
  els.seek.value = Math.round((audio.currentTime / audio.duration) * 1000);
  fillRange(els.seek);
});

audio.addEventListener('ended', () => {
  if (state.repeat === 'one') {
    audio.currentTime = 0;
    audio.play();
    return;
  }
  const j = pickNext(1);
  if (j >= 0) playIndex(j);
  else setPlayingUI(false);
});

audio.addEventListener('error', () => {
  if (!audio.getAttribute('src') || state.index < 0) return;
  const t = state.tracks[state.index];
  if (t) t.error = true;
  els.list.children[state.index]?.classList.add('error');
  els.chip.textContent = 'Error';
  els.artist.textContent = 'No se pudo reproducir este archivo';
  state.errorStreak++;
  if (state.errorStreak < state.tracks.length) setTimeout(next, 900);
});

// ---------- Controles ----------
els.play.addEventListener('click', togglePlay);
els.next.addEventListener('click', next);
els.prev.addEventListener('click', prev);

els.shuffle.addEventListener('click', () => {
  state.shuffle = !state.shuffle;
  updateToggles();
  save();
});

els.repeat.addEventListener('click', () => {
  state.repeat = { off: 'all', all: 'one', one: 'off' }[state.repeat];
  updateToggles();
  save();
});

els.seek.addEventListener('input', () => {
  state.seeking = true;
  fillRange(els.seek);
  if (audio.duration) setTime(els.current, (els.seek.value / 1000) * audio.duration);
});
els.seek.addEventListener('change', () => {
  if (audio.duration) audio.currentTime = (els.seek.value / 1000) * audio.duration;
  state.seeking = false;
});

els.volume.addEventListener('input', () => {
  audio.volume = els.volume.value / 100;
  if (audio.volume > 0) state.lastVolume = audio.volume;
  updateVolumeUI();
});
els.volume.addEventListener('change', save);

els.mute.addEventListener('click', () => {
  if (audio.volume > 0) {
    state.lastVolume = audio.volume;
    audio.volume = 0;
  } else {
    audio.volume = state.lastVolume || 0.8;
  }
  updateVolumeUI();
  save();
});

els.list.addEventListener('click', (e) => {
  const rm = e.target.closest('[data-remove]');
  if (rm) return removeTrack(Number(rm.dataset.remove));
  const item = e.target.closest('[data-index]');
  if (item) playIndex(Number(item.dataset.index));
});

$('btnAddFiles').addEventListener('click', async () => addFiles(await api.openFiles()));
$('btnAddFolder').addEventListener('click', async () => addFiles(await api.openFolder()));
$('btnClear').addEventListener('click', clearList);
$('btnMin').addEventListener('click', () => api.minimize());
$('btnClose').addEventListener('click', () => {
  // Baja el volumen mientras el reproductor se "desmonta" y luego cierra
  const v0 = audio.volume;
  const t0 = performance.now();
  const fade = () => {
    const k = Math.min(1, (performance.now() - t0) / 450);
    audio.volume = v0 * (1 - k);
    if (k < 1) requestAnimationFrame(fade);
  };
  requestAnimationFrame(fade);
  fxLeave().then(() => api.close());
});

// Arrastrar y soltar
let dragDepth = 0;
window.addEventListener('dragenter', (e) => {
  e.preventDefault();
  dragDepth++;
  els.drop.classList.add('show');
});
window.addEventListener('dragover', (e) => e.preventDefault());
window.addEventListener('dragleave', () => {
  dragDepth = Math.max(0, dragDepth - 1);
  if (!dragDepth) els.drop.classList.remove('show');
});
window.addEventListener('drop', (e) => {
  e.preventDefault();
  dragDepth = 0;
  els.drop.classList.remove('show');
  const paths = [...e.dataTransfer.files].map((f) => api.pathForFile(f)).filter(Boolean);
  addPaths(paths);
});

// Atajos de teclado
window.addEventListener('keydown', (e) => {
  const onRange = e.target instanceof HTMLInputElement;
  switch (e.code) {
    case 'Space':
      if (e.target instanceof HTMLButtonElement) return; // el botón ya gestiona su propia activación
      e.preventDefault();
      togglePlay();
      break;
    case 'ArrowRight':
      if (onRange) return;
      if (e.ctrlKey) next(); else if (audio.duration) audio.currentTime = Math.min(audio.duration, audio.currentTime + 5);
      break;
    case 'ArrowLeft':
      if (onRange) return;
      if (e.ctrlKey) prev(); else audio.currentTime = Math.max(0, audio.currentTime - 5);
      break;
    case 'ArrowUp':
      if (onRange) return;
      e.preventDefault();
      audio.volume = Math.min(1, audio.volume + 0.05);
      updateVolumeUI();
      break;
    case 'ArrowDown':
      if (onRange) return;
      e.preventDefault();
      audio.volume = Math.max(0, audio.volume - 0.05);
      updateVolumeUI();
      break;
    default:
  }
});

// Teclas multimedia del sistema
if ('mediaSession' in navigator) {
  navigator.mediaSession.setActionHandler('play', togglePlay);
  navigator.mediaSession.setActionHandler('pause', togglePlay);
  navigator.mediaSession.setActionHandler('nexttrack', next);
  navigator.mediaSession.setActionHandler('previoustrack', prev);
}

// ---------- Burbujas de fondo ----------
// data-bubbles="cantidad,tamañoMin,tamañoMax,duraciónMin,duraciónMax" en <body>
function spawnBubbles() {
  const [n, minS, maxS, minD, maxD] = (document.body.dataset.bubbles || '22,14,70,14,32').split(',').map(Number);
  const frag = document.createDocumentFragment();
  for (let i = 0; i < n; i++) {
    const b = document.createElement('span');
    b.className = 'bubble';
    const size = minS + Math.random() * (maxS - minS);
    b.style.width = b.style.height = `${size}px`;
    b.style.left = `${Math.random() * 100}%`;
    b.style.animationDuration = `${minD + Math.random() * (maxD - minD)}s`;
    b.style.animationDelay = `${-Math.random() * maxD}s`;
    b.style.setProperty('--drift', `${(Math.random() - 0.5) * maxS * 1.7}px`);
    frag.append(b);
  }
  els.bubbles.append(frag);
}

// ---------- Animaciones de entrada / salida ----------
// Cada pieza con data-fx="pop|zoom|drop|rise|left|right|spin|unfold|stretch|fade" entra
// escalonada según su orden (data-fx-order o posición en el DOM) y sale en orden inverso.
const FX_STAGGER = 60;
const FX_LEAVE_STAGGER = 35;
const FX_IN_MS = 650;
const FX_OUT_MS = 380;
const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
const fxEls = [...document.querySelectorAll('[data-fx]')];
let fxSteps = 0;
fxEls.forEach((el, i) => {
  const order = el.dataset.fxOrder !== undefined ? Number(el.dataset.fxOrder) : i;
  el.style.setProperty('--i', String(order));
  fxSteps = Math.max(fxSteps, order + 1);
});
document.body.style.setProperty('--n', String(fxSteps));

function fxEnter() {
  if (reducedMotion) { document.body.classList.remove('fx-enter'); return; }
  document.body.classList.add('fx-enter');
  setTimeout(() => document.body.classList.remove('fx-enter'), 80 + fxSteps * FX_STAGGER + FX_IN_MS + 100);
}

let leaving = null;
function fxLeave() {
  if (leaving) return leaving;
  leaving = new Promise((resolve) => {
    if (reducedMotion) return resolve();
    document.body.classList.remove('fx-enter');
    document.body.classList.add('fx-leave');
    setTimeout(resolve, fxSteps * FX_LEAVE_STAGGER + FX_OUT_MS + 60);
  });
  return leaving;
}

// ---------- Marquesina (si el título está dentro de un contenedor .marquee) ----------
function setupMarquee() {
  const box = els.title.parentElement;
  if (!box.classList.contains('marquee')) return;
  const update = () => {
    els.title.classList.remove('scroll');
    const overflow = els.title.scrollWidth - box.clientWidth;
    if (overflow > 4) {
      els.title.style.setProperty('--dist', `${-overflow - 12}px`);
      els.title.style.setProperty('--dur', `${Math.max(5, overflow / 16)}s`);
      els.title.classList.add('scroll');
    }
  };
  new MutationObserver(update).observe(els.title, { childList: true, characterData: true, subtree: true });
  update();
}

// ---------- Cambio de skin (conserva canción, posición y estado) ----------
const RESUME_KEY = 'aero-player-resume';
$('btnSkin')?.addEventListener('click', () => api.openSkinMenu());

// El menú de estilos pide al reproductor que se despida antes de cambiar
api.onSkinLeave((name) => {
  fxLeave().then(() => {
    try {
      sessionStorage.setItem(RESUME_KEY, JSON.stringify({ time: audio.currentTime, playing: !audio.paused }));
    } catch { /* sin sessionStorage: se reanuda desde el principio */ }
    save();
    api.setSkin(name);
  });
});

function takeResume() {
  try {
    const r = JSON.parse(sessionStorage.getItem(RESUME_KEY) || 'null');
    sessionStorage.removeItem(RESUME_KEY);
    return r && typeof r === 'object' ? r : null;
  } catch {
    return null;
  }
}

// ---------- Arranque ----------
load();
spawnBubbles();
updateToggles();
updateVolumeUI();
fillRange(els.seek);
renderList();
resetNowPlaying();
if (state.index >= 0) {
  const resume = takeResume();
  if (resume && resume.time > 0) {
    audio.addEventListener('loadedmetadata', () => {
      audio.currentTime = Math.min(resume.time, audio.duration || resume.time);
    }, { once: true });
  }
  playIndex(state.index, !!resume?.playing);
}
resizeCanvas();
window.addEventListener('resize', resizeCanvas);
requestAnimationFrame(drawViz);
setupMarquee();
fxEnter();
