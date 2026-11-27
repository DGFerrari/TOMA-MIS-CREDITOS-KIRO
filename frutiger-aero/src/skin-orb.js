'use strict';
// Comportamiento propio del skin "Orb": cajón de la lista y ondas del play.
(() => {
  const body = document.body;
  const btnList = document.getElementById('btnList');
  const drawer = document.getElementById('drawer');
  const dial = document.querySelector('.dial');
  const DRAWER_KEY = 'aero-orb-drawer';
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  // ---------- Cajón de la lista ----------
  let open = false;
  let shrinkTimer = 0;

  function setOpen(value, instant = false) {
    open = value;
    btnList.classList.toggle('active', open);
    btnList.setAttribute('aria-expanded', String(open));
    btnList.setAttribute('aria-label', open ? 'Ocultar lista' : 'Mostrar lista');
    try { localStorage.setItem(DRAWER_KEY, open ? '1' : '0'); } catch { /* sin almacenamiento */ }
    clearTimeout(shrinkTimer);

    body.classList.toggle('no-anim', instant || reducedMotion);
    if (open) {
      // Primero crece la ventana y después baja el cajón
      window.aero.setExpanded(true);
      setTimeout(() => body.classList.add('list-open'), instant ? 0 : 40);
    } else {
      body.classList.remove('list-open');
      // La ventana se encoge cuando el cajón ha terminado de subir
      shrinkTimer = setTimeout(() => window.aero.setExpanded(false), instant || reducedMotion ? 0 : 520);
    }
  }

  btnList.addEventListener('click', () => setOpen(!open));
  drawer.addEventListener('transitionend', () => body.classList.remove('no-anim'));

  let saved = false;
  try { saved = localStorage.getItem(DRAWER_KEY) === '1'; } catch { /* sin almacenamiento */ }
  // Si estaba abierta, el cajón baja cuando la carcasa ya ha terminado de montarse
  if (saved) setTimeout(() => setOpen(true, reducedMotion), reducedMotion ? 0 : 900);

  // ---------- Ondas de agua al pulsar play ----------
  document.getElementById('btnPlay').addEventListener('click', () => {
    if (reducedMotion) return;
    for (const cls of ['ripple', 'ripple r2']) {
      const r = document.createElement('span');
      r.className = cls;
      r.addEventListener('animationend', () => r.remove());
      dial.append(r);
    }
  });
})();
