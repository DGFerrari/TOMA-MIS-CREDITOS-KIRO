'use strict';
// Menú de estilos: tarjetas de cristal con miniatura de cada skin.
const api = window.aero;
const cardsEl = document.getElementById('cards');
const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
let busy = false;

function leave(then) {
  if (busy) return;
  busy = true;
  document.body.classList.remove('enter');
  document.body.classList.add('leave');
  setTimeout(then, reducedMotion ? 0 : 480);
}
const dismiss = () => leave(() => api.closeMenu());

function choose(skin, card) {
  if (busy) return;
  if (skin.current) return dismiss();
  // La tarjeta elegida destella y crece; el resto cae; luego se va el panel
  card.classList.add('chosen');
  document.body.classList.add('choosing');
  setTimeout(() => leave(() => api.chooseSkin(skin.id)), reducedMotion ? 0 : 520);
}

function buildCard(skin, i) {
  const card = document.createElement('button');
  card.className = 'card';
  card.setAttribute('role', 'listitem');
  card.style.setProperty('--i', String(i));
  card.setAttribute('aria-label', `${skin.name}${skin.current ? ' (en uso)' : ''}. ${skin.description}`);
  if (skin.current) card.classList.add('current');

  const frame = document.createElement('span');
  frame.className = 'frame';
  if (skin.preview) {
    const img = document.createElement('img');
    img.src = skin.preview;
    img.alt = '';
    frame.append(img);
  } else {
    frame.classList.add('no-preview');
  }
  const shine = document.createElement('span');
  shine.className = 'shine';
  frame.append(shine);

  const name = document.createElement('span');
  name.className = 'name';
  name.textContent = skin.name;

  const desc = document.createElement('span');
  desc.className = 'desc';
  desc.textContent = skin.description;

  card.append(frame, name, desc);
  if (skin.current) {
    const badge = document.createElement('span');
    badge.className = 'badge';
    badge.textContent = 'En uso';
    card.append(badge);
  }
  card.addEventListener('click', () => choose(skin, card));
  return card;
}

function spawnBubbles(n) {
  const host = document.getElementById('bubbles');
  for (let i = 0; i < n; i++) {
    const b = document.createElement('span');
    b.className = 'bubble';
    const size = 10 + Math.random() * 40;
    b.style.width = b.style.height = `${size}px`;
    b.style.left = `${Math.random() * 100}%`;
    b.style.animationDuration = `${8 + Math.random() * 10}s`;
    b.style.animationDelay = `${-Math.random() * 18}s`;
    b.style.setProperty('--drift', `${(Math.random() - 0.5) * 80}px`);
    host.append(b);
  }
}

document.getElementById('btnClose').addEventListener('click', dismiss);
document.getElementById('backdrop').addEventListener('click', dismiss);
api.onMenuDismiss(dismiss);

window.addEventListener('keydown', (e) => {
  if (e.key === 'Escape') return dismiss();
  if (e.key !== 'ArrowLeft' && e.key !== 'ArrowRight') return;
  const cards = [...cardsEl.children];
  const at = cards.indexOf(document.activeElement);
  const step = e.key === 'ArrowRight' ? 1 : -1;
  cards[(at + step + cards.length) % cards.length]?.focus();
});

spawnBubbles(16);
api.listSkins().then((skins) => {
  skins.forEach((s, i) => cardsEl.append(buildCard(s, i)));
  (cardsEl.querySelector('.current') || cardsEl.firstElementChild)?.focus({ preventScroll: true });
});
