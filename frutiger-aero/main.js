'use strict';
const { app, BrowserWindow, ipcMain, dialog, protocol, net, screen: electronScreen } = require('electron');
const path = require('path');
const fs = require('fs');
const { Readable } = require('stream');
const { pathToFileURL } = require('url');
const { readMeta } = require('./id3');

const SRC_DIR = path.join(__dirname, 'src');
const SMOKE = process.argv.includes('--smoke-test');
const argValue = (name) => {
  const a = process.argv.find((x) => x.startsWith(`--${name}=`));
  return a ? a.slice(name.length + 3) : null;
};
// En modo prueba se usa un perfil temporal para no tocar la lista real del usuario
// (uno nuevo por ejecución; se limpian los de ejecuciones anteriores).
if (SMOKE) {
  const tmp = app.getPath('temp');
  for (const d of fs.readdirSync(tmp)) {
    if (d.startsWith('aero-player-smoke')) {
      try { fs.rmSync(path.join(tmp, d), { recursive: true, force: true }); } catch { /* aún en uso */ }
    }
  }
  app.setPath('userData', path.join(tmp, `aero-player-smoke-${process.pid}`));
}

// Skins disponibles. "extra" = alto adicional cuando se despliega la lista.
const SKINS = {
  aero: {
    name: 'Aero Sky',
    description: 'Ventana panorámica de cristal con cielo, colinas y burbujas.',
    page: 'index.html', width: 1000, height: 660, extra: 0,
  },
  orb: {
    name: 'Aqua Orb',
    description: 'Dial cromado con orbe de agua y pantalla LCD azul, estilo WMP.',
    page: 'skin-orb.html', width: 780, height: 310, extra: 210,
  },
  pod: {
    name: 'Lime Pod',
    description: 'Gadget vertical con LCD verde y tanque de burbujas.',
    page: 'skin-pod.html', width: 340, height: 560, extra: 0,
  },
};
const MENU_SIZE = { width: 720, height: 460 };
const clamp = (v, min, max) => Math.max(min, Math.min(max, v));
const settingsFile = () => path.join(app.getPath('userData'), 'settings.json');
function loadSkinName() {
  try {
    const s = JSON.parse(fs.readFileSync(settingsFile(), 'utf8'));
    if (Object.hasOwn(SKINS, s.skin)) return s.skin;
  } catch { /* primera ejecución o ajustes corruptos */ }
  return 'aero';
}
function saveSkinName(name) {
  try {
    fs.mkdirSync(path.dirname(settingsFile()), { recursive: true });
    fs.writeFileSync(settingsFile(), JSON.stringify({ skin: name }));
  } catch { /* sin permisos: el skin no se recordará */ }
}
let currentSkin = 'aero';
const validSkinName = (name) => typeof name === 'string' && Object.hasOwn(SKINS, name);
const MAX_FILES = 5000;
// El audio se sirve desde el mismo origen que la interfaz (app://bundle) para
// cumplir la CSP (media-src 'self') y que Web Audio pueda leer las muestras.
const MEDIA_PREFIX = '/media/';
const AUDIO_MIME = {
  '.mp3': 'audio/mpeg',
  '.wav': 'audio/wav',
  '.ogg': 'audio/ogg',
  '.oga': 'audio/ogg',
  '.opus': 'audio/ogg',
  '.flac': 'audio/flac',
  '.m4a': 'audio/mp4',
  '.aac': 'audio/aac',
};
const isAudio = (p) => typeof p === 'string' && path.extname(p).toLowerCase() in AUDIO_MIME;

// Permite reproducir sin gesto previo (p. ej. al soltar archivos)
app.commandLine.appendSwitch('autoplay-policy', 'no-user-gesture-required');

// Esquema propio: la interfaz y el audio comparten origen, así el visualizador
// (Web Audio) puede leer las muestras sin bloqueos CORS.
protocol.registerSchemesAsPrivileged([
  { scheme: 'app', privileges: { standard: true, secure: true, supportFetchAPI: true, stream: true } },
]);

function serveBundle(url) {
  const file = path.normalize(path.join(SRC_DIR, decodeURIComponent(url.pathname)));
  if (!file.startsWith(SRC_DIR + path.sep)) return new Response('Forbidden', { status: 403 });
  return net.fetch(pathToFileURL(file).toString());
}

// Sirve audio local con soporte de rangos (necesario para poder buscar en la pista)
async function serveMedia(request, url) {
  const file = decodeURIComponent(url.pathname.slice(MEDIA_PREFIX.length));
  if (!isAudio(file) || !path.isAbsolute(file)) return new Response('Forbidden', { status: 403 });

  let stat;
  try {
    stat = await fs.promises.stat(file);
    if (!stat.isFile()) throw new Error('not a file');
  } catch {
    return new Response('Not found', { status: 404 });
  }

  const total = stat.size;
  const type = AUDIO_MIME[path.extname(file).toLowerCase()];
  const range = request.headers.get('range');

  if (range) {
    const m = /bytes=(\d*)-(\d*)/.exec(range);
    let start = m && m[1] ? parseInt(m[1], 10) : 0;
    let end = m && m[2] ? parseInt(m[2], 10) : total - 1;
    if (m && !m[1] && m[2]) {
      start = Math.max(0, total - parseInt(m[2], 10));
      end = total - 1;
    }
    end = Math.min(end, total - 1);
    if (start >= total || start > end) {
      return new Response(null, { status: 416, headers: { 'Content-Range': `bytes */${total}` } });
    }
    return new Response(Readable.toWeb(fs.createReadStream(file, { start, end })), {
      status: 206,
      headers: {
        'Content-Type': type,
        'Content-Length': String(end - start + 1),
        'Content-Range': `bytes ${start}-${end}/${total}`,
        'Accept-Ranges': 'bytes',
      },
    });
  }

  return new Response(Readable.toWeb(fs.createReadStream(file)), {
    status: 200,
    headers: { 'Content-Type': type, 'Content-Length': String(total), 'Accept-Ranges': 'bytes' },
  });
}

async function expandPaths(paths) {
  const out = [];
  const seen = new Set();

  async function walk(p, depth) {
    if (out.length >= MAX_FILES || depth > 8) return;
    let st;
    try { st = await fs.promises.stat(p); } catch { return; }
    if (st.isDirectory()) {
      let entries;
      try { entries = await fs.promises.readdir(p); } catch { return; }
      entries.sort((a, b) => a.localeCompare(b, undefined, { numeric: true, sensitivity: 'base' }));
      for (const e of entries) await walk(path.join(p, e), depth + 1);
    } else if (st.isFile() && isAudio(p) && !seen.has(p)) {
      seen.add(p);
      out.push(p);
    }
  }

  if (Array.isArray(paths)) {
    for (const p of paths) if (typeof p === 'string' && path.isAbsolute(p)) await walk(p, 0);
  }
  return out;
}

let win;

// Coloca un rectángulo centrado sobre otro, sin salirse del área de trabajo de la pantalla
function centeredBounds(over, width, height) {
  const area = electronScreen.getDisplayMatching(over).workArea;
  return {
    x: clamp(Math.round(over.x + over.width / 2 - width / 2), area.x, area.x + area.width - width),
    y: clamp(Math.round(over.y + over.height / 2 - height / 2), area.y, area.y + area.height - height),
    width,
    height,
  };
}

function applySkin(name) {
  const s = SKINS[name];
  currentSkin = name;
  // El nuevo reproductor aparece centrado donde estaba el anterior
  win.setBounds(centeredBounds(win.getBounds(), s.width, s.height));
  win.loadURL(`app://bundle/${s.page}`);
}

let menuWin = null;

function openMenu() {
  if (!win) return null;
  if (menuWin) { menuWin.focus(); return menuWin; }
  menuWin = new BrowserWindow({
    ...centeredBounds(win.getBounds(), MENU_SIZE.width, MENU_SIZE.height),
    parent: win,
    frame: false,
    transparent: true,
    backgroundColor: '#00000000',
    resizable: false,
    maximizable: false,
    minimizable: false,
    skipTaskbar: true,
    show: false,
    title: 'Elige tu estilo',
    webPreferences: {
      preload: path.join(__dirname, 'preload.js'),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
    },
  });
  menuWin.webContents.on('will-navigate', (e) => e.preventDefault());
  menuWin.webContents.setWindowOpenHandler(() => ({ action: 'deny' }));
  menuWin.once('ready-to-show', () => menuWin.show());
  // Si pierde el foco, el menú se despide con su animación y se cierra solo
  menuWin.on('blur', () => { if (!SMOKE) menuWin?.webContents.send('menu:dismiss'); });
  menuWin.on('closed', () => { menuWin = null; });
  menuWin.loadURL('app://bundle/menu.html');
  return menuWin;
}

function createWindow() {
  const forced = SMOKE && argValue('skin');
  currentSkin = forced && Object.hasOwn(SKINS, forced) ? forced : loadSkinName();
  win = new BrowserWindow({
    width: SKINS[currentSkin].width,
    height: SKINS[currentSkin].height,
    resizable: false,
    maximizable: false,
    frame: false,
    transparent: true,
    backgroundColor: '#00000000',
    show: false,
    title: 'Aero Player',
    webPreferences: {
      preload: path.join(__dirname, 'preload.js'),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
    },
  });

  // Nada de navegar fuera de la app (p. ej. al soltar un archivo fuera de la zona)
  win.webContents.on('will-navigate', (e) => e.preventDefault());
  win.webContents.setWindowOpenHandler(() => ({ action: 'deny' }));
  win.once('ready-to-show', () => win.show());

  if (SMOKE) {
    win.webContents.on('console-message', (_e, level, message) => console.log(`[renderer:${level}] ${message}`));
    win.webContents.once('did-fail-load', (_e, code, desc) => {
      console.log(`SMOKE FAIL: ${code} ${desc}`);
      app.exit(1);
    });
    win.webContents.once('did-finish-load', () => {
      setTimeout(async () => {
        const ok = await win.webContents.executeJavaScript(
          "typeof window.aero === 'object' && !!document.getElementById('viz') && document.querySelectorAll('.bubble').length > 0"
        );
        console.log(ok ? 'SMOKE OK' : 'SMOKE FAIL: UI incompleta');

        // --smoke-file=<ruta>: reproduce un archivo real y comprueba audio, búsqueda y metadatos
        const file = argValue('smoke-file');
        if (ok && file) {
          const report = await win.webContents.executeJavaScript(`(async () => {
            const wait = (ms) => new Promise((r) => setTimeout(r, ms));
            clearList();
            addFiles(${JSON.stringify([file])});
            await wait(4000);
            const bins = new Uint8Array(analyser ? analyser.frequencyBinCount : 0);
            if (analyser) analyser.getByteFrequencyData(bins);
            const r = {
              src: audio.src, paused: audio.paused, time: audio.currentTime, duration: audio.duration,
              error: audio.error ? audio.error.code + ' ' + audio.error.message : null,
              ctx: ctx && ctx.state, signal: bins.reduce((a, b) => a + b, 0),
              title: els.title.textContent, artist: els.artist.textContent,
              album: els.album.textContent, cover: els.cover.classList.contains('has-art'),
            };
            audio.currentTime = Math.min(60, (audio.duration || 0) / 2);
            await wait(1500);
            r.afterSeek = audio.currentTime;
            return JSON.stringify(r, null, 1);
          })()`);
          console.log(`SMOKE FILE ${report}`);
        }

        // --open-list: despliega la lista (skins con cajón)
        if (ok && process.argv.includes('--open-list')) {
          await win.webContents.executeJavaScript("document.getElementById('btnList')?.click()");
          await new Promise((r) => setTimeout(r, 1200));
        }
        const wait = (ms) => new Promise((r) => setTimeout(r, ms));

        // --switch=<skin>: recorre el flujo real (salida animada → nuevo skin → reanudar)
        const target = argValue('switch');
        if (ok && validSkinName(target)) {
          const before = await win.webContents.executeJavaScript('audio.currentTime');
          const loaded = new Promise((r) => win.webContents.once('did-finish-load', r));
          win.webContents.send('skin:leave', target);
          await loaded;
          await wait(3000);
          const after = await win.webContents.executeJavaScript(
            'JSON.stringify({ skin: document.body.dataset.skin, time: audio.currentTime, paused: audio.paused, classes: document.body.className })'
          );
          console.log(`SMOKE SWITCH before=${before.toFixed(2)} after=${after}`);
        }
        console.log(`SMOKE SIZE ${win.getSize().join('x')} skin=${currentSkin}`);

        // --shot=<ruta.png>: captura de pantalla para revisar el aspecto
        const shot = argValue('shot');
        if (ok && shot) {
          const img = await win.webContents.capturePage();
          fs.writeFileSync(shot, img.toPNG());
          console.log(`SMOKE SHOT ${shot}`);
        }

        // --preview=<ruta.png>: miniatura para el menú de estilos
        const preview = argValue('preview');
        if (ok && preview) {
          const img = await win.webContents.capturePage();
          fs.mkdirSync(path.dirname(preview), { recursive: true });
          fs.writeFileSync(preview, img.resize({ width: 340, quality: 'best' }).toPNG());
          console.log(`SMOKE PREVIEW ${preview}`);
        }

        // --menu-shot=<ruta.png>: abre el menú de estilos y lo captura
        const menuShot = argValue('menu-shot');
        if (ok && menuShot) {
          const m = openMenu();
          await new Promise((r) => m.webContents.once('did-finish-load', r));
          await wait(2000);
          const cards = await m.webContents.executeJavaScript("document.querySelectorAll('.card').length");
          const img = await m.webContents.capturePage();
          fs.writeFileSync(menuShot, img.toPNG());
          console.log(`SMOKE MENU cards=${cards} ${menuShot}`);
        }
        app.exit(ok ? 0 : 1);
      }, 2500);
    });
  }

  win.loadURL(`app://bundle/${SKINS[currentSkin].page}`);
}

app.whenReady().then(() => {
  protocol.handle('app', (request) => {
    const url = new URL(request.url);
    if (url.host !== 'bundle') return new Response('Not found', { status: 404 });
    if (url.pathname.startsWith(MEDIA_PREFIX)) return serveMedia(request, url);
    return serveBundle(url);
  });

  ipcMain.handle('dialog:openFiles', async () => {
    const res = await dialog.showOpenDialog(win, {
      title: 'Añadir canciones',
      properties: ['openFile', 'multiSelections'],
      filters: [
        { name: 'Audio', extensions: Object.keys(AUDIO_MIME).map((e) => e.slice(1)) },
        { name: 'Todos los archivos', extensions: ['*'] },
      ],
    });
    return res.canceled ? [] : expandPaths(res.filePaths);
  });

  ipcMain.handle('dialog:openFolder', async () => {
    const res = await dialog.showOpenDialog(win, { title: 'Añadir carpeta', properties: ['openDirectory'] });
    return res.canceled ? [] : expandPaths(res.filePaths);
  });

  ipcMain.handle('fs:expandPaths', (_e, paths) => expandPaths(paths));

  ipcMain.handle('meta:read', (_e, filePath) => {
    if (!isAudio(filePath) || !path.isAbsolute(filePath)) return null;
    return readMeta(filePath);
  });

  ipcMain.on('win:minimize', () => win?.minimize());
  ipcMain.on('win:close', () => win?.close());

  const fromPlayer = (e) => win && e.sender === win.webContents;
  const fromMenu = (e) => menuWin && e.sender === menuWin.webContents;
  const validSkin = (name) => typeof name === 'string' && Object.hasOwn(SKINS, name);

  // El reproductor ya terminó su animación de salida: cargar el nuevo skin
  ipcMain.on('win:setSkin', (e, name) => {
    if (!fromPlayer(e) || !validSkin(name) || name === currentSkin) return;
    if (!SMOKE) saveSkinName(name);
    applySkin(name);
  });

  ipcMain.on('menu:open', (e) => { if (fromPlayer(e)) openMenu(); });
  ipcMain.on('menu:close', (e) => { if (fromMenu(e)) menuWin.close(); });

  ipcMain.handle('skins:list', () => Object.entries(SKINS).map(([id, s]) => ({
    id,
    name: s.name,
    description: s.description,
    preview: fs.existsSync(path.join(SRC_DIR, 'previews', `${id}.png`)) ? `previews/${id}.png` : null,
    current: id === currentSkin,
  })));

  // Elegido en el menú: se cierra el menú y el reproductor se despide antes de cambiar
  ipcMain.on('menu:choose', (e, name) => {
    if (!fromMenu(e) || !validSkin(name)) return;
    menuWin.close();
    if (name !== currentSkin) win.webContents.send('skin:leave', name);
  });

  ipcMain.on('win:setExpanded', (_e, expanded) => {
    const s = SKINS[currentSkin];
    if (!win || !s.extra) return;
    win.setSize(s.width, s.height + (expanded === true ? s.extra : 0));
  });

  createWindow();
});

app.on('window-all-closed', () => app.quit());
