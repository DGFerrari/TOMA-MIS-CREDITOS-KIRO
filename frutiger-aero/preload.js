'use strict';
const { contextBridge, ipcRenderer, webUtils } = require('electron');

contextBridge.exposeInMainWorld('aero', {
  openFiles: () => ipcRenderer.invoke('dialog:openFiles'),
  openFolder: () => ipcRenderer.invoke('dialog:openFolder'),
  expandPaths: (paths) => ipcRenderer.invoke('fs:expandPaths', paths),
  readMeta: (filePath) => ipcRenderer.invoke('meta:read', filePath),
  pathForFile: (file) => webUtils.getPathForFile(file),
  minimize: () => ipcRenderer.send('win:minimize'),
  close: () => ipcRenderer.send('win:close'),
  setSkin: (name) => ipcRenderer.send('win:setSkin', name),
  setExpanded: (expanded) => ipcRenderer.send('win:setExpanded', !!expanded),
  openSkinMenu: () => ipcRenderer.send('menu:open'),
  onSkinLeave: (cb) => ipcRenderer.on('skin:leave', (_e, name) => cb(name)),
  // Ventana del menú de estilos
  listSkins: () => ipcRenderer.invoke('skins:list'),
  chooseSkin: (name) => ipcRenderer.send('menu:choose', name),
  closeMenu: () => ipcRenderer.send('menu:close'),
  onMenuDismiss: (cb) => ipcRenderer.on('menu:dismiss', () => cb()),
});
