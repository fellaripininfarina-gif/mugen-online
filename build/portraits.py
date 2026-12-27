#!/usr/bin/env python3
"""Extrae el retrato de cada personaje (sprite 9000,1; si no existe, 9000,0) de su .sff
y lo guarda como web/portraits/<id>.png para el selector del lobby.

Lee SFF v2 (formatos raw, RLE8, RLE5, LZ5 y PNG) y SFF v1 (PCX). Los algoritmos de
descompresión son los mismos que usa el motor (engine/src/image.go).
Uso: portraits.py <id> <ruta .def> [<id> <ruta .def> ...]
"""
import io, pathlib, re, struct, sys
from PIL import Image, ImageDraw

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "web/portraits"


def rle8(src, n):
    p, i = bytearray(), 0
    while len(p) < n and i < len(src):
        d = src[i]; i += 1
        if d & 0xC0 == 0x40:
            cnt = d & 0x3F; d = src[i]; i += 1
            p += bytes([d]) * cnt
        else:
            p.append(d)
    return bytes(p[:n]).ljust(n, b"\0")


def rle5(src, n):
    p, i = bytearray(), 0
    while len(p) < n and i < len(src):
        rl = src[i]; i += 1
        dl = src[i] & 0x7F; c = 0
        if src[i] >> 7:
            i += 1; c = src[i]
        i += 1
        while True:
            p.append(c); rl -= 1
            if rl < 0:
                dl -= 1
                if dl < 0:
                    break
                c = src[i] & 0x1F; rl = src[i] >> 5; i += 1
    return bytes(p[:n]).ljust(n, b"\0")


def lz5(src, n):
    p = bytearray(); i = 0
    get = lambda k: src[k] if k < len(src) else 0
    ct = get(i); i += 1; cts = 0; rb = 0; rbc = 0
    while len(p) < n:
        d = get(i); i += 1
        if ct & (1 << cts):
            if d & 0x3F == 0:
                d = ((d << 2) | get(i)) + 1; i += 1
                cnt = get(i) + 2; i += 1
            else:
                rb |= (d & 0xC0) >> rbc; rbc += 2
                cnt = d & 0x3F
                if rbc < 8:
                    d = get(i) + 1; i += 1
                else:
                    d = rb + 1; rb = rbc = 0
            for _ in range(cnt + 1):
                p.append(p[len(p) - d] if len(p) >= d else 0)
        else:
            if d & 0xE0 == 0:
                cnt = get(i) + 8; i += 1
            else:
                cnt = d >> 5; d &= 0x1F
            p += bytes([d]) * cnt
        cts += 1
        if cts >= 8:
            ct = get(i); i += 1; cts = 0
    return bytes(p[:n])


def sff2(data, want):
    (spr_ofs, nspr, pal_ofs, npal, lofs, _d, tofs) = struct.unpack_from("<7I", data, 36)
    sprites = [struct.unpack_from("<HHHHhhHBBIIHH", data, spr_ofs + 28 * k) for k in range(nspr)]
    pals = [struct.unpack_from("<HHHHII", data, pal_ofs + 16 * k) for k in range(npal)]
    index = {}
    for k, s in enumerate(sprites):
        index.setdefault((s[0], s[1]), k)  # repetidos: vale el primero, como en el motor
    for key in want:
        if key not in index:
            continue
        k = index[key]
        s = sprites[k]
        while s[10] == 0 and s[6] != k:  # tamaño 0: sprite enlazado
            k = s[6]; s = sprites[k]
        g, num, w, h, ox, oy, link, fmt, depth, ofs, size, palidx, flags = s
        ofs += tofs if flags & 1 else lofs
        raw = data[ofs:ofs + size]
        if fmt in (10, 11, 12):
            img = Image.open(io.BytesIO(raw[4:]))
            if fmt != 10:
                return img.convert("RGBA")
            px = img.tobytes()
        elif fmt == 0:
            px = raw
        else:
            px = {2: rle8, 3: rle5, 4: lz5}[fmt](raw[4:], w * h)
        while pals[palidx][5] == 0 and pals[palidx][3] != palidx:
            palidx = pals[palidx][3]
        pg, pi, ncol, plink, pofs, psize = pals[palidx]
        pd = data[lofs + pofs:lofs + pofs + psize]
        rgba = bytearray()
        for b in px[:w * h]:
            r, gg, bb = pd[b * 4:b * 4 + 3] if b * 4 + 3 <= len(pd) else (0, 0, 0)
            rgba += bytes((r, gg, bb, 0 if b == 0 else 255))
        return Image.frombytes("RGBA", (w, h), bytes(rgba))
    return None


def sff1(data, want):
    nspr, ofs = struct.unpack_from("<II", data, 20)
    shared = None
    for _ in range(nspr):
        nxt, size, x, y, g, num, link, same = struct.unpack_from("<IIhhHHHB", data, ofs)
        body = data[ofs + 32:ofs + 32 + size]
        if (g, num) in want and size:
            img = Image.open(io.BytesIO(body))
            if img.mode == "P":
                img = img.convert("RGBA")
                px = img.load()
                bg = Image.open(io.BytesIO(body)).getpixel((0, 0))
                raw = Image.open(io.BytesIO(body))
                for yy in range(img.height):
                    for xx in range(img.width):
                        if raw.getpixel((xx, yy)) == 0:
                            px[xx, yy] = (0, 0, 0, 0)
            return img
        if nxt == 0:
            break
        ofs = nxt
    return None


def portrait(def_path):
    d = pathlib.Path(def_path)
    txt = d.read_text(errors="replace")
    m = re.search(r"^\s*sprite\s*=\s*([^;\r\n]+)", txt, re.M | re.I)
    if not m:
        return None
    sff = (d.parent / m.group(1).strip().strip('"')).resolve()
    data = sff.read_bytes()
    # se elige el más grande de los dos (algunos personajes tienen el 9000,1 como icono chico de 24x24)
    f = sff2 if data[15] == 2 else sff1
    imgs = []
    for k in ((9000, 1), (9000, 0)):
        try:  # un sprite roto no debe tapar al otro
            i = f(data, [k])
        except Exception:
            i = None
        if i is not None:
            imgs.append(i)
    return max(imgs, key=lambda i: i.width * i.height) if imgs else None


def stance_keys(d, txt):
    """(grupo, imagen) candidatos para la pose: la guardia (animación 0) y, si está vacía o rota, caminar y otros."""
    m = re.search(r"^\s*anim\s*=\s*([^;\r\n]+)", txt, re.M | re.I)
    air = d.parent / m.group(1).strip().strip('"') if m else None
    keys = []
    if air and air.is_file():
        t = air.read_text("latin-1")
        for n in (0, 20, 21, 5, 11, 40, 195, 200):
            a = re.search(r"\[\s*begin\s+action\s+%d\s*\](.*?)(?=\[\s*begin\s+action|\Z)" % n, t, re.I | re.S)
            for line in (a.group(1) if a else "").splitlines():
                f = re.match(r"\s*(\d+)\s*,\s*(\d+)\s*,", line)
                if f:
                    keys.append((int(f.group(1)), int(f.group(2))))
    return list(dict.fromkeys(keys + [(0, 0), (0, 1)]))


def sff1_stance(data, key, act):
    """Sprite de un SFF v1 con su paleta: la propia, la compartida o la del .act del personaje."""
    nspr, ofs = struct.unpack_from("<II", data, 20)
    entries, pal = [], None
    for i in range(nspr):
        if ofs + 32 > len(data):  # archivo recortado: vale lo leído hasta acá
            break
        nxt, size, _x, _y, g, num, link, same = struct.unpack_from("<IIhhHHHB", data, ofs)
        body = data[ofs + 32:ofs + (nxt - ofs if nxt > ofs + 32 else 32 + size)]
        if size:
            if not same or pal is None:
                pal = body[-768:]
            entries.append((g, num, body, pal, bool(same)))
        else:
            entries.append((g, num) + entries[link][2:] if link < len(entries) else (g, num, b"", pal, True))
        if nxt == 0:
            break
        ofs = nxt
    for g, num, body, pal, same in entries:
        if (g, num) == key and body:
            img = Image.open(io.BytesIO(body))
            if img.mode not in ("P", "L"):
                return img.convert("RGBA")
            px = img.tobytes()
            if act and (same or g == 0):  # el .act guarda los colores al revés
                pal = b"".join(act[3 * (255 - i):3 * (255 - i) + 3] for i in range(256))
            rgba = bytearray()
            for b in px:
                rgba += (pal[b * 3:b * 3 + 3] or b"\0\0\0").ljust(3, b"\0") + (b"\xff" if b else b"\0")
            return Image.frombytes("RGBA", img.size, bytes(rgba))
    return None


def stance(def_path):
    d = pathlib.Path(def_path)
    txt = d.read_text(errors="replace")
    m = re.search(r"^\s*sprite\s*=\s*([^;\r\n]+)", txt, re.M | re.I)
    if not m:
        return None
    sff = d.parent / m.group(1).strip().strip('"')
    if not sff.is_file():  # el motor no distingue mayúsculas en los nombres; Linux sí
        sff = next((f for f in sff.parent.glob("*") if f.name.lower() == sff.name.lower()), sff)
    data = sff.read_bytes()
    act = None
    a = re.search(r"^\s*pal1\s*=\s*([^;\r\n]+)", txt, re.M | re.I)
    if a and data[15] != 2:
        f = d.parent / a.group(1).strip().strip('"').replace("\\", "/")
        if f.is_file() and f.stat().st_size >= 768:
            act = f.read_bytes()[:768]
    img = None
    for key in stance_keys(d, txt):
        try:  # un sprite roto no debe tapar a los otros
            i = sff2(data, [key]) if data[15] == 2 else sff1_stance(data, key, act)
        except Exception:
            continue
        if i is not None and i.getbbox():
            img = i
            break
    if img is None:
        return None
    # fondo liso opaco (hay sprites sobre blanco): se vacía desde las esquinas
    esquinas = [(0, 0), (img.width - 1, 0), (0, img.height - 1), (img.width - 1, img.height - 1)]
    colores = {img.getpixel(p) for p in esquinas}
    if len(colores) == 1 and next(iter(colores))[3]:
        for p in esquinas:
            if img.getpixel(p)[3]:
                ImageDraw.floodfill(img, p, (0, 0, 0, 0))
    img = img.crop(img.getbbox())
    img.thumbnail((400, 400), Image.LANCZOS)
    return img


def main(args):
    OUT.mkdir(parents=True, exist_ok=True)
    sprites = OUT.parent / "sprites"
    sprites.mkdir(parents=True, exist_ok=True)
    for cid, path in zip(args[0::2], args[1::2]):
        try:
            pose = pathlib.Path(path).parent / "pose.png"  # pose elegida a mano (la de guardia no está en la anim 0)
            sp = Image.open(pose) if pose.exists() else stance(path)
            if sp is not None:
                sp.save(sprites / f"{cid}.png")
        except Exception as e:  # sin sprite la ficha se muestra igual
            print(f"   sprite de {cid}: no se pudo leer ({e})")
        manual = pathlib.Path(path).parent / "retrato.png"  # retrato elegido a mano (tiene prioridad)
        try:
            img = Image.open(manual) if manual.exists() else portrait(path)
        except Exception as e:  # un retrato roto no debe romper el build
            print(f"   retrato de {cid}: no se pudo leer ({e})")
            continue
        if img is None:
            print(f"   retrato de {cid}: el personaje no tiene sprite 9000,1 ni 9000,0")
            continue
        img.save(OUT / f"{cid}.png", optimize=True)
        print(f"   retrato de {cid}: {img.width}x{img.height}")


if __name__ == "__main__":
    main(sys.argv[1:])
