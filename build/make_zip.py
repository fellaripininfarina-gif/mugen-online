#!/usr/bin/env python3
"""MUGEN-ONLINE: arma web/content.zip de forma determinista.

Mismo contenido => mismos bytes: rutas en orden alfabético (salvo escenarios pesados, al final), fecha fija y permisos
fijos. Así, entre publicaciones, las piezas de la descarga que no cambiaron conservan
su hash (y su nombre), y el navegador y Cloudflare las reutilizan.

Uso: make_zip.py SALIDA.zip RAIZ1 [RAIZ2 ...] [-- dirs]
Cada RAIZ es "carpeta:sub1,sub2,..." (subcarpetas a incluir). Las raíces posteriores
pisan a las anteriores en las rutas repetidas (content/ gana sobre engine/).
"""
import fnmatch, os, sys, zipfile

EXCLUDE = ["*.git*", "*.spv", "external/icons/*.ico", "external/icons/icon-src/*",
           "MANIFEST.md", "*.part-[0-9][0-9]", "*.sha256", "*.optimizacion.txt", ".optimizado"]
FIXED_DATE = (1980, 1, 1, 0, 0, 0)


def pesado_al_final(rel):
    """Los .sff de escenarios y su música (.ogg) van al final del zip. El motor lee TODOS los
    .def de escenarios al arrancar (los lista en la votación); si cada .def quedara pegado a su
    .sff de varios MB, el arranque bajaría una pieza de 4 MiB por mapa. Así los .def quedan
    juntos y al elegir un mapa solo se bajan su .sff y su .ogg."""
    return (rel.startswith("stages/") and rel.endswith(".sff")) or (rel.startswith("sound/") and rel.endswith(".ogg"))


def excluded(rel):
    return any(fnmatch.fnmatch(rel, p) or fnmatch.fnmatch(os.path.basename(rel), p) for p in EXCLUDE)


def main():
    out, roots = sys.argv[1], sys.argv[2:]
    files, dirs = {}, set()
    for spec in roots:
        base, _, subs = spec.partition(":")
        for sub in [s for s in subs.split(",") if s]:
            top = os.path.join(base, sub)
            if not os.path.isdir(top):
                continue
            for dp, dns, fns in os.walk(top):
                dns.sort()
                reld = os.path.relpath(dp, base).replace(os.sep, "/")
                if not excluded(reld):
                    dirs.add(reld + "/")
                for fn in fns:
                    full = os.path.join(dp, fn)
                    rel = os.path.relpath(full, base).replace(os.sep, "/")
                    if not excluded(rel):
                        files[rel] = full
    tmp = out + ".tmp"
    with zipfile.ZipFile(tmp, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for d in sorted(dirs):  # carpetas (también las vacías)
            zi = zipfile.ZipInfo(d, FIXED_DATE)
            zi.external_attr = (0o40755 << 16) | 0x10
            zi.create_system = 3
            z.writestr(zi, b"")
        for rel in sorted(files, key=lambda r: (pesado_al_final(r), r)):
            zi = zipfile.ZipInfo(rel, FIXED_DATE)
            # PNG/Ogg/JPG/MP3 ya vienen comprimidos: se guardan tal cual (deflate nivel 9 sobre ellos
            # tarda minutos y no ahorra casi nada); el resto va en nivel 6 (apenas más grande que el 9, mucho más rápido)
            zi.compress_type = zipfile.ZIP_STORED if rel.lower().endswith((".png", ".ogg", ".jpg", ".jpeg", ".mp3")) else zipfile.ZIP_DEFLATED
            zi.external_attr = 0o644 << 16
            zi.create_system = 3
            with open(files[rel], "rb") as f:
                z.writestr(zi, f.read(), compresslevel=6)
    os.replace(tmp, out)
    print(f"==> content.zip: {len(files)} archivos, {os.path.getsize(out) / 1e6:.1f} MB")


if __name__ == "__main__":
    main()
