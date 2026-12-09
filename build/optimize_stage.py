#!/usr/bin/env python3
"""Achica un escenario MUGEN (.def + .sff + música) para la descarga web.

Uso: optimize_stage.py <origen.def> <carpeta_salida> <slug> "<Nombre visible>" [<música original>]

Escribe en <carpeta_salida>:
  stages/<slug>.def   (spr y bgmusic reapuntados, nombre limpio)
  stages/<slug>.sff   (siempre SFF v2)
  sound/<slug>.ogg    (si hay música)
y devuelve por stdout una línea JSON con los pesos antes/después.

SFF:
  * v1 (PCX) -> v2 con PNG8 sin pérdida (paleta propia de cada sprite en la tabla).
  * v2 PNG8 (formato 10): recompresión sin pérdida (build/optimize_char.recompress_png).
  * v2 PNG24/32 (formatos 11 y 12): se pasa a PNG con paleta de 256 colores
    (cuantización con difusión de error) SOLO si el resultado se parece al original
    (PSNR >= PSNR_MIN sobre color premultiplicado + alfa); si no, se deja sin pérdida.
    El motor decodifica estos PNG con png.Decode y los convierte a RGBA, así que
    un PNG con paleta y tRNS entra por el mismo camino que uno RGBA.
  * RLE8/RLE5/LZ5 y sprites enlazados se copian tal cual.
Música: mp3 -> Ogg Vorbis ABR 40 kbps, 32 kHz estéreo (ffmpeg).
"""
import io, json, multiprocessing, pathlib, re, struct, subprocess, sys

import numpy as np
from PIL import Image

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from optimize_char import recompress_png  # noqa: E402

PSNR_MIN = 33.0
OGG_BITRATE = "40k"  # Vorbis ABR; 32 kHz estéreo (con menos, libvorbis rechaza la configuración)
SPR = "<HHHHhhHBBIIHH"


def _psnr(a, b):
    a = np.asarray(a.convert("RGBA"), dtype=np.float32)
    b = np.asarray(b.convert("RGBA"), dtype=np.float32)
    pa = a[..., :3] * a[..., 3:] / 255
    pb = b[..., :3] * b[..., 3:] / 255
    m = ((pa - pb) ** 2).mean() * 0.75 + ((a[..., 3] - b[..., 3]) ** 2).mean() * 0.25
    return 99.0 if m == 0 else 10 * np.log10(255 * 255 / m)


def _save_png(im, **kw):
    b = io.BytesIO()
    im.save(b, "PNG", optimize=True, **kw)
    out = b.getvalue()
    better = recompress_png(out)
    return better or out


def shrink_truecolor(payload):
    """payload = 4 bytes de prefijo + PNG RGB/RGBA. Devuelve payload nuevo (nunca peor)."""
    pre, png = payload[:4], payload[4:]
    try:
        im = Image.open(io.BytesIO(png)); im.load()
    except Exception:
        return payload
    if im.mode == "P":  # ya tiene paleta
        r = recompress_png(png)
        return pre + r if r and len(r) < len(png) else payload
    rgba = im.convert("RGBA")
    if rgba.getchannel("A").getextrema()[0] == 255:
        src = rgba.convert("RGB")
        q = src.quantize(256, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.FLOYDSTEINBERG)
    else:
        src = rgba
        q = src.quantize(256, method=Image.Quantize.FASTOCTREE, dither=Image.Dither.FLOYDSTEINBERG)
    cand = _save_png(q)
    ok = _psnr(rgba, q.convert("RGBA")) >= PSNR_MIN
    if ok and len(cand) < len(png):
        return pre + cand
    # sin pérdida: mismo PNG recomprimido a lo máximo
    lossless = _save_png(im)
    return pre + lossless if len(lossless) < len(png) else payload


def _job(args):
    kind, payload = args
    return shrink_truecolor(payload) if kind == "tc" else payload


# --------------------------------------------------------------------------- lectura
def read_v2(d):
    spr_ofs, nspr, pal_ofs, npal, lofs, llen, tofs, tlen = struct.unpack_from("<8I", d, 36)
    pals = []
    for k in range(npal):
        g, i, nc, link, off, sz = struct.unpack_from("<HHHHII", d, pal_ofs + 16 * k)
        pals.append([g, i, nc, link, d[lofs + off: lofs + off + sz] if sz else b""])
    sprs = []
    for k in range(nspr):
        g, i, w, h, x, y, link, fmt, cd, off, ln, pi, fl = struct.unpack_from(SPR, d, spr_ofs + 28 * k)
        data = b""
        if ln:
            base = tofs if fl & 1 else lofs
            data = d[base + off: base + off + ln]
        sprs.append(dict(g=g, i=i, w=w, h=h, x=x, y=y, link=link, fmt=fmt, cd=cd, pal=pi, data=data, fl=fl))
    return sprs, pals


def read_v1(d):
    sprs, pals, palkey = [], [], {}
    off = struct.unpack_from("<I", d, 24)[0]
    prev = None
    while off and off < len(d):
        nxt, ln, x, y, g, i, link, same = struct.unpack_from("<IIhhHHHB", d, off)
        if ln:
            im = Image.open(io.BytesIO(d[off + 32: off + 32 + ln])); im.load()
            pal = prev if (same and prev) else (im.getpalette() or [])
            prev = pal
            pal = (list(pal) + [0] * 768)[:768]
            rgba = bytearray()
            for c in range(256):
                rgba += bytes([pal[3 * c], pal[3 * c + 1], pal[3 * c + 2], 0 if c == 0 else 255])
            rgba = bytes(rgba)
            if rgba not in palkey:
                palkey[rgba] = len(pals)
                pals.append([0, len(pals), 256, 0, rgba])
            idx = Image.frombytes("P", im.size, im.tobytes())
            idx.putpalette(pal)
            png = _save_png(idx)
            sprs.append(dict(g=g, i=i, w=im.width, h=im.height, x=x, y=y, link=0, fmt=10, cd=8,
                             pal=palkey[rgba], data=struct.pack("<I", im.width * im.height) + png, fl=0))
        else:
            t = sprs[link] if link < len(sprs) else sprs[-1]
            sprs.append(dict(g=g, i=i, w=t["w"], h=t["h"], x=x, y=y, link=link, fmt=t["fmt"], cd=t["cd"],
                             pal=t["pal"], data=b"", fl=0))
        if nxt <= off:
            break
        off = nxt
    return sprs, pals


def optimize_sff(src, dst):
    d = src.read_bytes()
    if d[:12] != b"ElecbyteSpr\x00":
        raise SystemExit(f"{src}: no es un SFF")
    sprs, pals = (read_v2(d) if d[15] == 2 else read_v1(d))
    jobs = []
    for s in sprs:
        if s["data"] and s["fmt"] in (11, 12) and len(s["data"]) > 3000:
            jobs.append(("tc", s["data"]))
        elif s["data"] and s["fmt"] == 10 and d[15] == 2:
            jobs.append(("p8", s["data"]))
        else:
            jobs.append(("raw", s["data"]))
    with multiprocessing.Pool() as pool:
        res = pool.map(_job, jobs, chunksize=4)
    for s, r in zip(sprs, res):
        if s["fmt"] == 10 and s["data"] and d[15] == 2:
            png = recompress_png(r[4:])
            if png:
                r = r[:4] + png
        s["data"] = r
    ldata = bytearray()
    paltab = []
    for g, i, nc, link, raw in pals:
        if raw:
            paltab.append((g, i, nc, link, len(ldata), len(raw))); ldata += raw
        else:
            paltab.append((g, i, nc, link, 0, 0))
    sprtab = []
    for s in sprs:
        off = len(ldata)
        ldata += s["data"]
        sprtab.append((s["g"], s["i"], s["w"], s["h"], s["x"], s["y"], s["link"], s["fmt"], s["cd"],
                       off if s["data"] else 0, len(s["data"]), s["pal"], 0))
    head = bytearray(512)
    head[:36] = (d[:36] if d[15] == 2 else b"ElecbyteSpr\x00\x00\x01\x00\x02" + b"\x00" * 20)
    head[12:16] = b"\x00\x01\x00\x02"  # v2.1
    spr_ofs = 512
    pal_ofs = spr_ofs + 28 * len(sprtab)
    lofs = pal_ofs + 16 * len(paltab)
    struct.pack_into("<8I", head, 36, spr_ofs, len(sprtab), pal_ofs, len(paltab), lofs, len(ldata),
                     lofs + len(ldata), 0)
    out = bytearray(head)
    for t in sprtab:
        out += struct.pack(SPR, *t)
    for t in paltab:
        out += struct.pack("<HHHHII", *t)
    out += ldata
    dst.write_bytes(out)
    return len(d), len(out), d[15]


# --------------------------------------------------------------------------- def y música
def rewrite_def(src, dst, slug, nombre, tiene_musica):
    txt = src.read_bytes().decode("latin-1")
    def sub(pat, rep, s):
        return re.sub(pat, rep, s, count=1, flags=re.I | re.M)
    txt = sub(r"^\s*name\s*=.*$", f'name = "{nombre}"', txt)
    if re.search(r"^\s*displayname\s*=", txt, re.I | re.M):
        txt = sub(r"^\s*displayname\s*=.*$", f'displayname = "{nombre}"', txt)
    txt = sub(r"^\s*spr\s*=.*$", f"spr = stages/{slug}.sff", txt)
    if tiene_musica:
        txt = sub(r"^\s*bgmusic\s*=.*$", f"bgmusic = sound/{slug}.ogg", txt)
    dst.write_bytes(txt.encode("latin-1"))


def music(src, dst):
    subprocess.run(["ffmpeg", "-nostdin", "-y", "-loglevel", "error", "-i", str(src), "-vn", "-map_metadata", "-1",
                    "-ar", "32000", "-ac", "2", "-c:a", "libvorbis", "-b:a", OGG_BITRATE, str(dst)], check=True)


def main():
    defp, out, slug, nombre = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]), sys.argv[3], sys.argv[4]
    mus = pathlib.Path(sys.argv[5]) if len(sys.argv) > 5 else None
    (out / "stages").mkdir(parents=True, exist_ok=True)
    (out / "sound").mkdir(parents=True, exist_ok=True)
    sff = next(p for p in (defp.with_suffix(".sff"), defp.parent / (re.search(r"^\s*spr\s*=\s*(.+?)\s*$",
               defp.read_text("latin-1"), re.I | re.M).group(1).split("/")[-1])) if p.exists())
    a0, a1, ver = optimize_sff(sff, out / "stages" / f"{slug}.sff")
    m0 = m1 = 0
    if mus:
        m0 = mus.stat().st_size
        music(mus, out / "sound" / f"{slug}.ogg")
        m1 = (out / "sound" / f"{slug}.ogg").stat().st_size
    rewrite_def(defp, out / "stages" / f"{slug}.def", slug, nombre, bool(mus))
    print(json.dumps(dict(slug=slug, nombre=nombre, sffv=ver, sff_antes=a0, sff_despues=a1,
                          mus_antes=m0, mus_despues=m1)))


if __name__ == "__main__":
    main()
