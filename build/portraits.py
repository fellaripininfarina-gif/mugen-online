#!/usr/bin/env python3
"""Extrae el retrato de cada personaje (sprite 9000,1; si no existe, 9000,0) de su .sff
y lo guarda como web/portraits/<id>.png para el selector del lobby.

Lee SFF v2 (formatos raw, RLE8, RLE5, LZ5 y PNG) y SFF v1 (PCX). Los algoritmos de
descompresión son los mismos que usa el motor (engine/src/image.go).
Uso: portraits.py <id> <ruta .def> [<id> <ruta .def> ...]
"""
import io, pathlib, re, struct, sys
from PIL import Image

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
    index = {(s[0], s[1]): k for k, s in enumerate(sprites)}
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


def main(args):
    OUT.mkdir(parents=True, exist_ok=True)
    for cid, path in zip(args[0::2], args[1::2]):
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
