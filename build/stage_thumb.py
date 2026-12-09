#!/usr/bin/env python3
"""Miniatura de cada escenario: compone las capas de fondo del .def (aprox., sin animar).

Uso: stage_thumb.py <carpeta con stages/*.def> <carpeta de salida>
Genera <salida>/<slug>.jpg (320x180). Se corre a mano al agregar escenarios y el
resultado se versiona en build/stage-thumbs/ (CI no lo regenera)."""
import struct, io, re, sys, pathlib
from PIL import Image, ImageChops, ImageDraw

def load_sff(path):
    """-> dict (g,i) -> (Image RGBA, axx, axy) or None"""
    d = path.read_bytes(); out = {}
    if d[15] == 2:
        spr_ofs, nspr, pal_ofs, npal, lofs, llen, tofs, tlen = struct.unpack_from("<8I", d, 36)
        pals = []
        for k in range(npal):
            g, i, nc, link, off, sz = struct.unpack_from("<HHHHII", d, pal_ofs + 16 * k)
            pals.append((off, sz))
        sp = [struct.unpack_from("<HHHHhhHBBIIHH", d, spr_ofs + 28 * k) for k in range(nspr)]
        cache = {}
        def pal_of(idx):
            off, sz = pals[idx]
            raw = d[lofs + off: lofs + off + sz]
            p = []
            for j in range(0, len(raw) - 3, 4): p += [raw[j], raw[j+1], raw[j+2]]
            return (p + [0] * 768)[:768]
        def dec(k):
            if k in cache: return cache[k]
            g, i, w, h, ax, ay, link, fmt, cd, off, ln, pi, fl = sp[k]
            if ln == 0:
                r = dec(link) if link != k else None
            else:
                base = tofs if fl & 1 else lofs
                raw = d[base + off + 4: base + off + ln]
                r = None
                try:
                    if fmt == 2:
                        out_ = bytearray(); j = 4; raw2 = d[base + off: base + off + ln]
                        j = 4
                        while j < len(raw2):
                            b = raw2[j]; j += 1
                            if b & 0xC0 == 0x40 and j < len(raw2):
                                out_ += bytes([raw2[j]]) * (b & 0x3F); j += 1
                            else: out_.append(b)
                        out_ = bytes(out_[: w * h]).ljust(w * h, b"\0")
                        im = Image.frombytes("P", (w, h), out_); im.putpalette(pal_of(pi))
                        m = Image.frombytes("L", (w, h), bytes(out_)).point(lambda v: 0 if v == 0 else 255)
                        im = im.convert("RGBA"); im.putalpha(m); r = im
                    elif fmt in (10, 11, 12):
                        im = Image.open(io.BytesIO(raw))
                        if im.mode == "P" and fmt == 10:
                            im.putpalette(pal_of(pi)); 
                            m = Image.frombytes("L", im.size, im.tobytes()).point(lambda v: 0 if v == 0 else 255)
                            im = im.convert("RGBA"); im.putalpha(m)
                        else: im = im.convert("RGBA")
                        r = im
                except Exception: r = None
            cache[k] = r; return r
        for k, s in enumerate(sp):
            im = dec(k)
            if im: out[(s[0], s[1])] = (im, s[4], s[5])
    else:
        off = struct.unpack_from("<I", d, 24)[0]; prev = None
        while off and off < len(d):
            nxt, ln, x, y, g, i, link, same = struct.unpack_from("<IIhhHHHB", d, off)
            try:
                if ln:
                    im = Image.open(io.BytesIO(d[off + 32: off + 32 + ln]))
                    pal = im.getpalette()
                    if same and prev: im.putpalette(prev)
                    else: prev = pal
                    m = Image.frombytes("L", im.size, im.tobytes()).point(lambda v: 0 if v == 0 else 255)
                    im = im.convert("RGBA"); im.putalpha(m)
                    out[(g, i)] = (im, x, y); last = (g, i)
                elif (g, i) and link < 99999:
                    pass
            except Exception: pass
            if nxt <= off: break
            off = nxt
    return out

def parse_def(path):
    secs = []; cur = None
    for line in path.read_text(errors="replace").splitlines():
        line = line.split(";")[0].strip()
        if not line: continue
        m = re.match(r"\[(.+)\]", line)
        if m: cur = [m.group(1).strip().lower(), {}]; secs.append(cur); continue
        if "=" in line and cur:
            k, v = line.split("=", 1); cur[1][k.strip().lower()] = v.strip().strip('"')
    return secs

def nums(s, n=2, d=0):
    v = [float(x) for x in re.findall(r"-?\d+\.?\d*", s or "")]
    return (v + [d] * n)[:n]

def render(defp):
    secs = parse_def(defp)
    info = next((s[1] for s in secs if s[0] == "stageinfo"), {})
    bgdef = next((s[1] for s in secs if s[0] == "bgdef"), {})
    cam = next((s[1] for s in secs if s[0] == "camera"), {})
    lc = nums(info.get("localcoord"), 2, 0)
    W, H = (int(lc[0]), int(lc[1])) if lc[0] else (320, 240)
    sprname = bgdef.get("spr", "")
    cand = [defp.parent / sprname, defp.parent / pathlib.Path(sprname).name, defp.with_suffix(".sff")]
    sff = next((c for c in cand if c.exists()), None)
    if not sff: return None, "sin sff"
    spr = load_sff(sff)
    # animaciones
    actions = {}
    for name, kv in secs: pass
    cur = None
    for line in defp.read_text(errors="replace").splitlines():
        line = line.split(";")[0].strip()
        m = re.match(r"\[begin action (\d+)\]", line, re.I)
        if m: cur = int(m.group(1)); actions[cur] = None; continue
        if re.match(r"\[", line): cur = None; continue
        if cur is not None and actions[cur] is None:
            p = [x.strip() for x in line.split(",")]
            if len(p) >= 2 and re.match(r"-?\d+$", p[0]) and re.match(r"-?\d+$", p[1]) and int(p[0]) >= 0:
                actions[cur] = (int(p[0]), int(p[1]), int(p[2]) if len(p) > 2 and re.match(r"-?\d+$", p[2]) else 0, int(p[3]) if len(p) > 3 and re.match(r"-?\d+$", p[3]) else 0)
    scale = 1.0
    bgs = []
    for name, kv in secs:
        if name.startswith("bg ") and kv.get("type", "normal").lower() in ("normal", "parallax", "anim"):
            bgs.append(kv)
    bgs.sort(key=lambda kv: int(nums(kv.get("layerno"), 1)[0]))
    canvas = Image.new("RGBA", (W, H), (0, 0, 0, 255))
    zoff = float(info.get("zoffset", 200 if H == 240 else 0) or 0) if False else 0
    miss = 0
    for kv in bgs:
        t = kv.get("type", "normal").lower()
        if t == "anim":
            a = actions.get(int(nums(kv.get("actionno"), 1)[0]))
            key = (a[0], a[1]) if a else None; ox, oy = (a[2], a[3]) if a else (0, 0)
        else:
            sg, si = nums(kv.get("spriteno"), 2); key = (int(sg), int(si)); ox = oy = 0
        if key not in spr: miss += 1; continue
        im, ax, ay = spr[key]
        sx, sy = nums(kv.get("start"), 2)
        tile = nums(kv.get("tile"), 2); ts = nums(kv.get("tilespacing"), 2)
        x = W / 2 + (sx + ox) * scale - ax; y = (sy + oy) * scale - ay
        tx = int(tile[0]) != 0; ty = int(tile[1]) != 0
        tw = im.width + int(ts[0]); th = im.height + int(ts[1])
        xs = [x]; ys = [y]
        if tx and tw > 0:
            n = int(W / tw) + 2; x0 = x - tw * (int((x) // tw) + 1) if x > 0 else x
            x0 = x % tw - tw; xs = [x0 + k * tw for k in range(int(W / tw) + 3)]
        if ty and th > 0:
            y0 = y % th - th; ys = [y0 + k * th for k in range(int(H / th) + 3)]
        trans = kv.get("trans", "none").lower()
        layer = Image.new("RGBA", (W, H), (0, 0, 0, 0))
        for yy in ys:
            for xx in xs: layer.alpha_composite(im, (int(xx), int(yy))) if (-im.width < xx < W and -im.height < yy < H) else None
        if trans.startswith("add"):
            rgb = ImageChops.add(canvas.convert("RGB"), Image.composite(layer.convert("RGB"), Image.new("RGB", (W, H)), layer.split()[3]))
            canvas = rgb.convert("RGBA")
        else:
            canvas.alpha_composite(layer)
    return canvas.convert("RGB"), f"{len(bgs)} capas, {miss} sin sprite"

if __name__ == "__main__":
    src, out = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
    out.mkdir(parents=True, exist_ok=True)
    for f in sorted(src.glob("stages/*.def")):
        im, note = render(f)
        print(f.stem, note)
        if im:
            im.thumbnail((320, 180))
            im.save(out / (f.stem + ".jpg"), quality=72, optimize=True)
