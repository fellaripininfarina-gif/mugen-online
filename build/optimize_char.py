#!/usr/bin/env python3
"""Achica un personaje MUGEN para la descarga web SIN tocar lo que se ve en pelea.

Uso: optimize_char.py <carpeta del personaje (copia de staging)>

Reescribe en esa carpeta (nunca en content/):
  * el .sff (v2): quita solo los sprites que ninguna animación alcanzable usa.
    Una animación se considera alcanzable si su número aparece en cualquier parte
    del código del personaje (cns/cmd/st, también con prefijo S como sparkno=S7000),
    si es un número estándar del motor (0-199, 5000-5999, 9000+) o si cae en el
    rango de una animación calculada (p. ej. "anim = 180 + var(11)" conserva 180-279).
    Es conservador: ante la duda, se conserva. Grupo 9000 (retratos) siempre.
    Los sprites PNG8 que quedan se recomprimen SIN PÉRDIDA (mejor filtro por fila +
    deflate máximo; se verifica que los píxeles sean idénticos). Los demás se copian
    byte a byte. Requiere numpy y Pillow; sin ellos, se copian tal cual.
  * el .snd: cada WAV pasa a Ogg Vorbis (ffmpeg, calidad alta) si así pesa menos;
    el motor lo decodifica al cargar (engine/src/sound.go, oggToWav).
Escribe un informe en <carpeta>/../<id>.optimizacion.txt.
"""
import io, multiprocessing, os, pathlib, re, shutil, struct, subprocess, sys, tempfile, zlib
from concurrent.futures import ThreadPoolExecutor

try:
    import numpy as np
    from PIL import Image
except ImportError:  # sin recompresión PNG; el resto funciona igual
    np = Image = None

OGG_QUALITY = "6"  # escala Vorbis 0-10; 6 ≈ transparente para efectos y voces


def def_files(d):
    df = next(d.glob("*.def"))
    txt = df.read_text(errors="replace")
    sec = re.search(r"^\s*\[\s*files\s*\](.*?)(?=^\s*\[|\Z)", txt, re.M | re.I | re.S).group(1)
    files = {}
    for line in sec.splitlines():
        line = line.split(";", 1)[0]
        if "=" not in line:
            continue
        k, v = line.split("=", 1)
        k, v = k.strip().lower(), v.strip().strip('"')
        if v:
            files.setdefault(k, []).append((d / v).resolve())
    return files


def read_actions(air):
    acts, act = {}, None
    for line in air.read_text(errors="replace").splitlines():
        line = line.split(";", 1)[0]
        m = re.match(r"\s*\[\s*begin\s+action\s+(-?\d+)", line, re.I)
        if m:
            act = int(m.group(1)); acts.setdefault(act, set()); continue
        m = re.match(r"\s*(-?\d+)\s*,\s*(-?\d+)\s*,", line)
        if m and act is not None:
            acts[act].add((int(m.group(1)), int(m.group(2))))
    return acts


def reachable_actions(acts, code):
    code = re.sub(r";[^\n]*", "", code)
    lits = {int(x) for x in re.findall(r"(?<![\w.])[sS]?(\d+)(?![\w.])", code)}
    ranges = []
    for line in code.splitlines():
        if re.match(r"\s*(anim|value|projanim|projhitanim|projremanim|projcancelanim|sparkno|guard\.sparkno)\s*=", line, re.I) and not re.fullmatch(r"\s*\w[\w.]*\s*=\s*[sS]?-?\d+\s*", line):
            for n in re.findall(r"(?<![\w.])[sS]?(\d+)(?![\w.])", line):
                ranges.append((int(n), int(n) + 99))
    keep = set()
    for a in acts:
        if a in lits or a < 200 or 5000 <= a < 6000 or a >= 9000 or any(lo <= a <= hi for lo, hi in ranges):
            keep.add(a)
    # Variantes por desplazamiento: muchos personajes eligen la animación sumando un múltiplo de
    # 1000 a una estándar según su forma (p. ej. "anim = 5000 + var(10)" con var(10) = 1000, 3000:
    # golpes de transformación 6000+ y 8000+, o poses 2000+ y 11000+). El número final no aparece
    # escrito en el código, así que se conserva toda animación que sea una alcanzable más k*1000.
    base = set(keep)
    for a in acts:
        if a not in keep and any((a - 1000 * k) in base for k in range(1, 13)):
            keep.add(a)
    return keep


def _png_chunks(png):
    i = 8
    while i + 8 <= len(png):
        ln, = struct.unpack_from(">I", png, i)
        yield png[i + 4:i + 8], png[i + 8:i + 8 + ln]
        i += 12 + ln


def _chunk(t, c):
    return struct.pack(">I", len(c)) + t + c + struct.pack(">I", zlib.crc32(t + c) & 0xffffffff)


def recompress_png(png):
    """Recomprime sin pérdida un PNG de 8 bits con paleta (formato 10 de SFF v2):
    mismos píxeles exactos, mismas paletas y chunks; solo cambia el filtrado/deflate.
    Devuelve el PNG nuevo o None si no se gana nada o no aplica."""
    if np is None or png[:8] != b"\x89PNG\r\n\x1a\n":
        return None
    try:
        ch = list(_png_chunks(png))
        ihdr = dict(ch).get(b"IHDR")
        w, h, bd, ct, _, _, il = struct.unpack(">IIBBBBB", ihdr)
        if bd != 8 or ct != 3 or il != 0:
            return None
        orig_idat = sum(len(c) for t, c in ch if t == b"IDAT")
        im = Image.open(io.BytesIO(png)); im.load()
        px = np.asarray(im, dtype=np.uint8).reshape(h, w).astype(np.int16)
    except Exception:
        return None
    up = np.vstack([np.zeros((1, w), np.int16), px[:-1]])
    left = np.hstack([np.zeros((h, 1), np.int16), px[:, :-1]])
    ul = np.hstack([np.zeros((h, 1), np.int16), up[:, :-1]])
    p = left + up - ul
    pa, pb, pc = abs(p - left), abs(p - up), abs(p - ul)
    paeth = np.where((pa <= pb) & (pa <= pc), left, np.where(pb <= pc, up, ul))
    f = [px, px - left, px - up, px - ((left + up) >> 1), px - paeth]
    f = [(x & 255).astype(np.uint8) for x in f]
    cost = np.stack([np.minimum(x, 256 - x.astype(np.int16)).sum(1) for x in f])  # heurística por fila
    pick = cost.argmin(0)
    cands = [np.full(h, k) for k in range(5)] + [pick]
    best = None
    for sel in cands:
        rows = np.empty((h, w + 1), np.uint8)
        rows[:, 0] = sel
        stacked = np.stack(f)
        rows[:, 1:] = stacked[sel, np.arange(h)]
        co = zlib.compressobj(9, zlib.DEFLATED, 15, 9)
        z = co.compress(rows.tobytes()) + co.flush()
        if best is None or len(z) < len(best):
            best = z
    if len(best) >= orig_idat:
        return None
    out, done = bytearray(png[:8]), False
    for t, c in ch:
        if t == b"IDAT":
            if not done:
                out += _chunk(b"IDAT", best); done = True
            continue
        out += _chunk(t, c)
    # Verificación: píxeles idénticos
    try:
        im2 = Image.open(io.BytesIO(bytes(out))); im2.load()
        if not np.array_equal(np.asarray(im2, dtype=np.uint8).reshape(h, w), px.astype(np.uint8)):
            return None
    except Exception:
        return None
    return bytes(out)


def rle8_a_png(arg):
    """RLE8 (formato 2) a PNG de 8 bits (formato 10): mismos píxeles, bastante menos peso."""
    w, h, src = arg
    px, i = bytearray(), 0
    n, fin = w * h, len(src)
    while len(px) < n and i < fin:
        d = src[i]; i += 1
        if d & 0xC0 == 0x40 and i < fin:
            px += bytes((src[i],)) * (d & 0x3F); i += 1
        else:
            px.append(d)
    if not n or len(px) < n:
        return None  # dato raro: se deja como está
    im = Image.frombytes("P", (w, h), bytes(px[:n]))
    im.putpalette(bytes(v for c in range(256) for v in (c, c, c)))  # el motor usa la paleta del .sff
    out = io.BytesIO()
    im.save(out, "PNG", compress_level=9)
    return struct.pack("<I", n) + out.getvalue()


def rewrite_sff(path, keep_spr):
    data = path.read_bytes()
    if data[:12] != b"ElecbyteSpr\x00" or data[15] != 2:
        return None
    spr_ofs, nspr, pal_ofs, npal, lofs, llen, tofs, tlen = struct.unpack_from("<8I", data, 36)
    sp = [list(struct.unpack_from("<HHHHhhHBBIIHH", data, spr_ofs + 28 * k)) for k in range(nspr)]
    pals = [list(struct.unpack_from("<HHHHII", data, pal_ofs + 16 * k)) for k in range(npal)]
    keep = [(s[0], s[1]) in keep_spr or s[0] == 9000 for s in sp]
    # un sprite enlazado necesita a su original
    changed = True
    while changed:
        changed = False
        for k, s in enumerate(sp):
            if keep[k] and s[10] == 0 and s[6] != k and not keep[s[6]]:
                keep[s[6]] = True; changed = True
    remap, order = {}, []
    for k in range(nspr):
        if keep[k]:
            remap[k] = len(order); order.append(k)
    # ldata = paletas + sprites ldata ; tdata = sprites tdata
    ldata, tdata = bytearray(), bytearray()
    for p in pals:
        if p[5]:
            src = data[lofs + p[4]: lofs + p[4] + p[5]]
            p[4] = len(ldata); ldata += src
    rle = {}
    for k in order:
        s = sp[k]
        if s[10] > 4 and s[7] == 2:
            base = tofs if s[12] & 1 else lofs
            rle[k] = (s[2], s[3], data[base + s[9] + 4: base + s[9] + s[10]])
    nuevos = {}
    if rle:
        with multiprocessing.Pool() as pool:
            for k, out_png in zip(rle, pool.map(rle8_a_png, rle.values(), chunksize=16)):
                if out_png and len(out_png) < sp[k][10]:
                    nuevos[k] = out_png
    # Recompresión PNG8 sin pérdida en paralelo (un proceso por núcleo)
    pngs = {}
    for k in order:
        s = sp[k]
        if s[10] and s[7] == 10 and s[10] > 4:
            base = tofs if s[12] & 1 else lofs
            pngs[k] = data[base + s[9] + 4: base + s[9] + s[10]]  # 4 bytes de tamaño + PNG
    if pngs and np is not None:
        with multiprocessing.Pool() as pool:
            done = dict(zip(pngs, pool.map(recompress_png, pngs.values(), chunksize=16)))
    else:
        done = {}
    new_sp = []
    for k in order:
        s = list(sp[k])
        if s[10]:
            base = tofs if s[12] & 1 else lofs
            src = data[base + s[9]: base + s[9] + s[10]]
            if k in nuevos:
                src = nuevos[k]
                s[7] = 10
                s[10] = len(src)
            if done.get(k):
                src = src[:4] + done[k]
                s[10] = len(src)
            buf = tdata if s[12] & 1 else ldata
            s[9] = len(buf); buf += src
        else:
            s[6] = remap.get(s[6], 0)
        new_sp.append(s)
    head = bytearray(data[:512]) if spr_ofs >= 512 else bytearray(data[:spr_ofs])
    hlen = len(head)
    n_spr_ofs = hlen
    n_pal_ofs = n_spr_ofs + 28 * len(new_sp)
    n_lofs = n_pal_ofs + 16 * len(pals)
    n_tofs = n_lofs + len(ldata)
    struct.pack_into("<8I", head, 36, n_spr_ofs, len(new_sp), n_pal_ofs, len(pals), n_lofs, len(ldata), n_tofs, len(tdata))
    out = bytearray(head)
    for s in new_sp:
        out += struct.pack("<HHHHhhHBBIIHH", *s)
    for p in pals:
        out += struct.pack("<HHHHII", *p)
    out += ldata + tdata
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_bytes(out)
    path.unlink()  # la copia de staging puede ser un enlace duro al original
    tmp.rename(path)
    return nspr, len(new_sp), len(data), len(out)


def rewrite_snd(path):
    if not shutil.which("ffmpeg"):
        return None
    d = path.read_bytes()
    if d[:12] != b"ElecbyteSnd\x00":
        return None
    ver = d[12:16]
    nsnd, sub = struct.unpack_from("<II", d, 16)
    items = []
    for _ in range(nsnd):
        nxt, ln, g, n = struct.unpack_from("<IIii", d, sub)
        items.append((g, n, d[sub + 16: sub + 16 + ln]))
        if not nxt or nxt >= len(d):
            break
        sub = nxt
    with tempfile.TemporaryDirectory() as td:
        def one(arg):  # ffmpeg corre en su propio proceso: hilos alcanzan para paralelizar
            i, (g, n, w) = arg
            if len(w) < 128 and (not w or w[:4] == b"RIFF"):  # sonido vacío: el motor no lo puede leer; va un silencio corto
                pcm = bytes(8820)
                fmt = struct.pack("<IHHIIHH", 16, 1, 1, 44100, 88200, 2, 16)
                return (g, n, b"RIFF" + struct.pack("<I", 36 + len(pcm)) + b"WAVEfmt " + fmt + b"data" + struct.pack("<I", len(pcm)) + pcm), 1
            if w[:4] == b"RIFF":
                src, dst = pathlib.Path(td, f"{i}.wav"), pathlib.Path(td, f"{i}.ogg")
                src.write_bytes(w)
                r = subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(src), "-c:a", "libvorbis", "-q:a", OGG_QUALITY, str(dst)], capture_output=True)
                # Formatos que el motor no sabe leer (ADPCM, etc.: etiqueta distinta de PCM/float) se pasan a Ogg
                # aunque pesen más: si no, ese sonido no se oye.
                ilegible = len(w) >= 22 and struct.unpack_from("<H", w, 20)[0] not in (1, 3)
                if r.returncode == 0 and dst.exists() and (ilegible or dst.stat().st_size < len(w)):
                    return (g, n, dst.read_bytes()), 1
            return (g, n, w), 0
        with ThreadPoolExecutor(max_workers=os.cpu_count() or 2) as ex:
            res = list(ex.map(one, enumerate(items)))
        out_items = [r[0] for r in res]
        conv = sum(r[1] for r in res)
    out = bytearray(b"ElecbyteSnd\x00" + ver + struct.pack("<II", len(out_items), 512))
    out += bytes(512 - len(out))
    for i, (g, n, w) in enumerate(out_items):
        nxt = len(out) + 16 + len(w) if i + 1 < len(out_items) else 0
        out += struct.pack("<IIii", nxt, len(w), g, n) + w
    path.unlink()
    path.write_bytes(out)
    return len(items), conv, len(d), len(out)


def main(d):
    d = pathlib.Path(d)
    files = def_files(d)
    rep = [f"Optimización web de {d.name}"]
    air = (files.get("anim") or [None])[0]
    code = ""
    for k in ("cns", "st", "stcommon", "cmd") + tuple(f"st{i}" for i in range(10)):
        for p in files.get(k, []):
            if p.exists():
                code += p.read_text(errors="replace") + "\n"
    seen = set()
    if air and air.exists():
        acts = read_actions(air)
        keep_acts = reachable_actions(acts, code)
        keep_spr = set().union(*(acts[a] for a in keep_acts)) if keep_acts else set()
        rep.append(f"animaciones: {len(acts)}, alcanzables {len(keep_acts)}, sin uso: {sorted(set(acts) - keep_acts)}")
        for sff in files.get("sprite", []):
            if sff.exists() and sff not in seen:
                seen.add(sff)
                r = rewrite_sff(sff, keep_spr)
                if r:
                    rep.append(f"{sff.name}: sprites {r[0]} -> {r[1]}, {r[2]/1e6:.1f} MB -> {r[3]/1e6:.1f} MB")
    for snd in files.get("sound", []):
        if snd.exists() and snd not in seen:
            seen.add(snd)
            r = rewrite_snd(snd)
            if r:
                rep.append(f"{snd.name}: {r[0]} sonidos, {r[1]} a Ogg Vorbis, {r[2]/1e6:.1f} MB -> {r[3]/1e6:.1f} MB")
            else:
                rep.append(f"{snd.name}: sin cambios (falta ffmpeg o formato no reconocido)")
    txt = "\n".join(rep)
    print("\n".join("   " + l for l in rep))
    (d.parent / f"{d.name}.optimizacion.txt").write_text(txt + "\n")
    # marca para que el build de CI no vuelva a procesar este personaje (build/wasm.sh)
    (d / ".optimizado").write_text("1\n")


if __name__ == "__main__":
    for a in sys.argv[1:]:
        main(a)
