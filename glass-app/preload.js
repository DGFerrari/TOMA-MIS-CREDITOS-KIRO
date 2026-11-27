const { contextBridge, ipcRenderer } = require('electron');

contextBridge.exposeInMainWorld('glass', {
  onDisplayInfo: (cb) => ipcRenderer.on('display-info', (_e, info) => cb(info)),
  resizeStart: (edge) => ipcRenderer.send('resize-start', edge),
  resizeMove: () => ipcRenderer.send('resize-move'),
  resizeEnd: () => ipcRenderer.send('resize-end'),
  onCursor: (cb) => ipcRenderer.on('cursor', (_e, p) => cb(p)),
  getDisplayInfo: () => ipcRenderer.invoke('get-display-info'),
  close: () => ipcRenderer.send('close-app'),
});
