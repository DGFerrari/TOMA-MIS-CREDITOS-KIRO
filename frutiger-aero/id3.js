'use strict';
// Lector mínimo de etiquetas ID3v2 (v2.2 / v2.3 / v2.4): título, artista, álbum y carátula.
const fs = require('fs/promises');
const path = require('path');

const MAX_TAG_SIZE = 32 * 1024 * 1024;
const TEXT_FRAMES = {
  TIT2: 'title', TT2: 'title',
  TPE1: 'artist', TP1: 'artist',
  TALB: 'album', TAL: 'album',
};
const SAFE_MIME = new Set(['image/jpeg', 'image/jpg', 'image/png', 'image/gif', 'image/webp']);

const syncsafe = (b, o) =>
  ((b[o] & 0x7f) << 21) | ((b[o + 1] & 0x7f) << 14) | ((b[o + 2] & 0x7f) << 7) | (b[o + 3] & 0x7f);

// Deshace la "unsynchronisation" (0xFF 0x00 -> 0xFF)
function unsync(buf) {
  const out = Buffer.alloc(buf.length);
  let j = 0;
  for (let i = 0; i < buf.length; i++) {
    out[j++] = buf[i];
    if (buf[i] === 0xff && buf[i + 1] === 0x00) i++;
  }
  return out.subarray(0, j);
}

function decodeUtf16(buf, bigEndian) {
  const even = Buffer.from(buf.subarray(0, buf.length - (buf.length % 2)));
  if (bigEndian) even.swap16();
  return even.toString('utf16le');
}

function decodeText(enc, buf) {
  let s;
  switch (enc) {
    case 0: s = buf.toString('latin1'); break;
    case 1:
      if (buf[0] === 0xfe && buf[1] === 0xff) s = decodeUtf16(buf.subarray(2), true);
      else if (buf[0] === 0xff && buf[1] === 0xfe) s = decodeUtf16(buf.subarray(2), false);
      else s = decodeUtf16(buf, false);
      break;
    case 2: s = decodeUtf16(buf, true); break;
    default: s = buf.toString('utf8');
  }
  return s.split('\0')[0].trim();
}

function findTerminator(buf, start, enc) {
  if (enc === 1 || enc === 2) {
    for (let i = start; i + 1 < buf.length; i += 2) if (buf[i] === 0 && buf[i + 1] === 0) return i;
    return -1;
  }
  return buf.indexOf(0, start);
}

function parsePicture(id, body) {
  const enc = body[0];
  let p;
  let mime;
  if (id === 'PIC') {
    mime = body.toString('latin1', 1, 4).toLowerCase() === 'png' ? 'image/png' : 'image/jpeg';
    p = 4;
  } else {
    const end = body.indexOf(0, 1);
    if (end < 0) return null;
    mime = body.toString('latin1', 1, end).toLowerCase();
    if (!mime.includes('/')) mime = `image/${mime}`;
    p = end + 1;
  }
  if (!SAFE_MIME.has(mime)) mime = 'image/jpeg';
  p += 1; // tipo de imagen
  const term = findTerminator(body, p, enc);
  if (term < 0) return null;
  p = term + (enc === 1 || enc === 2 ? 2 : 1);
  const img = body.subarray(p);
  return img.length ? `data:${mime};base64,${img.toString('base64')}` : null;
}

async function readMeta(file) {
  const meta = { title: path.basename(file, path.extname(file)), artist: '', album: '', cover: null };
  if (path.extname(file).toLowerCase() !== '.mp3') return meta;

  let fh;
  try {
    fh = await fs.open(file, 'r');
    const head = Buffer.alloc(10);
    await fh.read(head, 0, 10, 0);
    if (head.toString('latin1', 0, 3) !== 'ID3') return meta;

    const ver = head[3];
    const flags = head[5];
    const size = syncsafe(head, 6);
    if (size <= 0 || size > MAX_TAG_SIZE) return meta;

    let tag = Buffer.alloc(size);
    const { bytesRead } = await fh.read(tag, 0, size, 10);
    tag = tag.subarray(0, bytesRead);
    if (flags & 0x80 && ver < 4) tag = unsync(tag);

    let pos = 0;
    if (flags & 0x40) pos = ver === 4 ? syncsafe(tag, 0) : tag.readUInt32BE(0) + 4;

    const v22 = ver === 2;
    const hdr = v22 ? 6 : 10;

    while (pos + hdr <= tag.length) {
      const id = tag.toString('latin1', pos, pos + (v22 ? 3 : 4));
      const fsize = v22
        ? tag.readUIntBE(pos + 3, 3)
        : ver === 4 ? syncsafe(tag, pos + 4) : tag.readUInt32BE(pos + 4);
      if (!/^[A-Z0-9]{3,4}$/.test(id) || fsize <= 0) break;

      const start = pos + hdr;
      const end = start + fsize;
      if (end > tag.length) break;
      pos = end;

      let body = tag.subarray(start, end);
      if (ver === 4) {
        const fflags = tag[start - 1];
        if (fflags & 0x0c) continue; // comprimido o cifrado: se ignora
        if (fflags & 0x40) body = body.subarray(1);
        if (fflags & 0x01) body = body.subarray(4);
        if (fflags & 0x02) body = unsync(body);
      }
      if (!body.length) continue;

      if (TEXT_FRAMES[id]) {
        const value = decodeText(body[0], body.subarray(1));
        if (value) meta[TEXT_FRAMES[id]] = value;
      } else if ((id === 'APIC' || id === 'PIC') && !meta.cover) {
        meta.cover = parsePicture(id, body);
      }
    }
  } catch {
    // Etiqueta corrupta o archivo ilegible: devolvemos lo que haya
  } finally {
    await fh?.close();
  }
  return meta;
}

module.exports = { readMeta };
