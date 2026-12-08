#!/usr/bin/env python3
"""Achica un personaje MUGEN para la descarga web SIN tocar lo que se ve en pelea.

Uso: optimize_char.py <carpeta del personaje (copia de staging)>

Reescribe en esa carpeta (nunca en content/):
  * el .sff (v2): quita solo los sprites que ninguna animación alcanzable usa.
    Una animación se considera alcanzable si su número aparece en cualquier parte
    del código del personaje (cns/cmd/st, también con prefijo S como sparkno=S7000),
    si es un número estándar del motor (0-199, 5000-5999, 9000+) o si cae en el
    rango de una animación calculada (p. ej. "anim = 180 + var(11)" conserva 180-279).
    Es conservador: ante la duda, se conserva. Los sprites que quedan se copian
    byte a byte (sin recomprimir ni perder calidad). Grupo 9000 (retratos) siempre.
  * el .snd: cada WAV pasa a Ogg Vorbis (ffmpeg, calidad alta) si así pesa menos;
    el motor lo decodifica al cargar (engine/src/sound.go, oggToWav).
Escribe un informe en <carpeta>/../<id>.optimizacion.txt.
"""
import pathlib, re, shutil, struct, subprocess, sys, tempfile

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
    return keep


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
    new_sp = []
    for k in order:
        s = list(sp[k])
        if s[10]:
            base = tofs if s[12] & 1 else lofs
            src = data[base + s[9]: base + s[9] + s[10]]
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
    conv = 0
    with tempfile.TemporaryDirectory() as td:
        out_items = []
        for i, (g, n, w) in enumerate(items):
            new = w
            if w[:4] == b"RIFF":
                src, dst = pathlib.Path(td, f"{i}.wav"), pathlib.Path(td, f"{i}.ogg")
                src.write_bytes(w)
                r = subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(src), "-c:a", "libvorbis", "-q:a", OGG_QUALITY, str(dst)], capture_output=True)
                if r.returncode == 0 and dst.exists() and dst.stat().st_size < len(w):
                    new = dst.read_bytes(); conv += 1
            out_items.append((g, n, new))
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


if __name__ == "__main__":
    for a in sys.argv[1:]:
        main(a)
