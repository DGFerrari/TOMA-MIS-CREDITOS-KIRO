const { app, BrowserWindow, screen, session, desktopCapturer, ipcMain } = require('electron');
const path = require('path');

// Tamaño del rectángulo de cristal (DIP) y margen para la sombra
const GLASS_W = 420;
const GLASS_H = 260;
const PAD = 30;
const MIN_GLASS_W = 140;
const MIN_GLASS_H = 90;

let win;
let currentDisplayId = null;

function getDisplayForWindow() {
  return screen.getDisplayMatching(win.getBounds());
}

// Solo avisa al renderer cuando la ventana cambia de pantalla (la posición
// la lee el renderer directamente con window.screenX/Y, sin IPC en cada movimiento).
function sendDisplayInfo(force = false) {
  if (!win || win.isDestroyed()) return;
  const display = getDisplayForWindow();
  const changed = display.id !== currentDisplayId;
  if (!changed && !force) return;
  currentDisplayId = display.id;
  win.webContents.send('display-info', {
    bounds: display.bounds,
    changed,
  });
}

function createWindow() {
  win = new BrowserWindow({
    width: GLASS_W + PAD * 2,
    height: GLASS_H + PAD * 2,
    transparent: true,
    frame: false,
    hasShadow: false,
    // resizable: true para que setBounds no esté limitado; el tamaño se cambia
    // con las zonas propias del renderer (sin thickFrame no hay borde nativo).
    resizable: true,
    thickFrame: false,
    alwaysOnTop: true,
    backgroundColor: '#00000000',
    webPreferences: {
      preload: path.join(__dirname, 'preload.js'),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
      backgroundThrottling: false,
    },
  });

  // Excluye la ventana de la captura de pantalla (WDA_EXCLUDEFROMCAPTURE en Windows).
  // Así el cristal "ve" lo que hay detrás sin verse a sí mismo.
  win.setContentProtection(true);

  win.loadFile(path.join(__dirname, 'renderer', 'index.html'));

  // Reenvía errores del renderer a la terminal para depurar
  win.webContents.on('console-message', (e) => {
    if (e.level === 'error' || e.level === 'warning') console.log(`[renderer] ${e.message}`);
  });

  win.on('move', () => sendDisplayInfo());
  win.webContents.on('did-finish-load', () => {
    currentDisplayId = null;
    sendDisplayInfo(true);
  });
}

app.whenReady().then(() => {
  // Responde a getDisplayMedia() con la pantalla donde está la ventana, sin selector.
  session.defaultSession.setDisplayMediaRequestHandler(async (_request, callback) => {
    try {
      const sources = await desktopCapturer.getSources({ types: ['screen'] });
      const display = getDisplayForWindow();
      const source =
        sources.find((s) => s.display_id === String(display.id)) || sources[0];
      callback({ video: source });
    } catch (err) {
      console.error('No se pudo capturar la pantalla:', err);
      callback({});
    }
  });

  ipcMain.on('close-app', () => app.quit());

  // ----- Redimensionado manual (las ventanas transparentes sin marco no lo traen) -----
  // Se usa la posición del cursor desde main (DIP) para no mezclar escalas de pantalla.
  let resizeState = null;
  ipcMain.on('resize-start', (_e, edge) => {
    if (!/^(n|s|e|w|ne|nw|se|sw)$/.test(edge)) return;
    resizeState = {
      edge,
      bounds: win.getBounds(),
      cursor: screen.getCursorScreenPoint(),
    };
  });
  ipcMain.on('resize-move', () => {
    if (!resizeState) return;
    const { edge, bounds, cursor } = resizeState;
    const p = screen.getCursorScreenPoint();
    const dx = p.x - cursor.x;
    const dy = p.y - cursor.y;
    const minW = MIN_GLASS_W + PAD * 2;
    const minH = MIN_GLASS_H + PAD * 2;
    let { x, y, width, height } = bounds;

    if (edge.includes('e')) width = Math.max(minW, bounds.width + dx);
    if (edge.includes('s')) height = Math.max(minH, bounds.height + dy);
    if (edge.includes('w')) {
      width = Math.max(minW, bounds.width - dx);
      x = bounds.x + bounds.width - width;
    }
    if (edge.includes('n')) {
      height = Math.max(minH, bounds.height - dy);
      y = bounds.y + bounds.height - height;
    }
    win.setBounds({ x, y, width, height });
  });
  ipcMain.on('resize-end', () => {
    resizeState = null;
    sendDisplayInfo();
  });
  ipcMain.handle('get-display-info', () => ({
    bounds: getDisplayForWindow().bounds,
  }));

  createWindow();

  // Envía la posición del cursor (DIP) para borrarlo de la captura.
  // Hace falta desde main porque la zona de arrastre no recibe eventos de ratón.
  let lastCur = null;
  setInterval(() => {
    if (!win || win.isDestroyed()) return;
    const p = screen.getCursorScreenPoint();
    if (lastCur && p.x === lastCur.x && p.y === lastCur.y) return;
    lastCur = p;
    win.webContents.send('cursor', p);
  }, 8);
});

app.on('window-all-closed', () => app.quit());
