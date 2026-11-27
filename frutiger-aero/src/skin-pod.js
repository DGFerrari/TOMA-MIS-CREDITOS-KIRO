'use strict';
// Comportamiento propio del skin "Lime Pod": alternar la pantalla entre "ahora suena" y la lista.
(() => {
  const screen = document.getElementById('screen');
  const btnList = document.getElementById('btnList');
  const KEY = 'aero-pod-list';

  function setListMode(on) {
    screen.classList.toggle('list-mode', on);
    btnList.classList.toggle('active', on);
    btnList.setAttribute('aria-pressed', String(on));
    btnList.title = on ? 'Volver a la pantalla principal' : 'Mostrar lista';
    try { localStorage.setItem(KEY, on ? '1' : '0'); } catch { /* sin almacenamiento */ }
  }

  btnList.addEventListener('click', () => setListMode(!screen.classList.contains('list-mode')));

  let saved = false;
  try { saved = localStorage.getItem(KEY) === '1'; } catch { /* sin almacenamiento */ }
  if (saved) setListMode(true);
})();
