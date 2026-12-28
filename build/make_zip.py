#!/usr/bin/env python3
"""MUGEN-ONLINE: arma web/content.zip de forma determinista.

Mismo contenido => mismos bytes: rutas en orden alfabético (salvo escenarios pesados, al final), fecha fija y permisos
fijos. Así, entre publicaciones, las piezas de la descarga que no cambiaron conservan
su hash (y su nombre), y el navegador y Cloudflare las reutilizan.

Uso: make_zip.py SALIDA.zip RAIZ1 [RAIZ2 ...] [-- dirs]
Cada RAIZ es "carpeta:sub1,sub2,..." (subcarpetas a incluir). Las raíces posteriores
pisan a las anteriores en las rutas repetidas (content/ gana sobre engine/).
"""
import fnmatch, os, sys, zipfile, zlib
from collections import deque
from concurrent.futures import ThreadPoolExecutor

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


HILOS = os.cpu_count() or 2
YA_COMPRIMIDOS = (".png", ".ogg", ".jpg", ".jpeg", ".mp3")


class Hecho:
    """Compresor que entrega lo que otro hilo ya comprimió (zipfile sigue armando el archivo)."""

    def __init__(self, datos):
        self.datos = datos

    def compress(self, _):
        return b""

    def flush(self):
        return self.datos


def preparar(rel, full):
    """Lee y comprime un archivo (zlib suelta el GIL: varios a la vez usan todos los núcleos)."""
    with open(full, "rb") as f:
        datos = f.read()
    if rel.lower().endswith(YA_COMPRIMIDOS):
        return rel, datos, None
    c = zlib.compressobj(6, zlib.DEFLATED, -15)  # igual que zipfile: mismos bytes
    return rel, datos, c.compress(datos) + c.flush()


def en_orden(files, orden):
    """Comprime en paralelo y entrega en el orden pedido, sin juntar demasiado en memoria."""
    with ThreadPoolExecutor(HILOS) as pool:
        cola, bytes_en_cola, i = deque(), 0, 0
        while i < len(orden) or cola:
            while i < len(orden) and len(cola) < HILOS * 4 and bytes_en_cola < 600e6:
                n = os.path.getsize(files[orden[i]])
                cola.append((pool.submit(preparar, orden[i], files[orden[i]]), n))
                bytes_en_cola += n
                i += 1
            futuro, n = cola.popleft()
            bytes_en_cola -= n
            yield futuro.result()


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
    escribir(out, files, dirs)
    print(f"==> content.zip: {len(files)} archivos, {os.path.getsize(out) / 1e6:.1f} MB")


def escribir(out, files, dirs):
    """Zip determinista con esas carpetas y archivos {nombre: ruta}."""
    tmp = out + ".tmp"
    with zipfile.ZipFile(tmp, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for d in sorted(dirs):  # carpetas (también las vacías)
            zi = zipfile.ZipInfo(d, FIXED_DATE)
            zi.external_attr = (0o40755 << 16) | 0x10
            zi.create_system = 3
            z.writestr(zi, b"")
        original = zipfile._get_compressor
        listo = [None]
        zipfile._get_compressor = lambda tipo, nivel=None: Hecho(listo[0]) if tipo == zipfile.ZIP_DEFLATED else original(tipo, nivel)
        try:
            for rel, datos, comprimido in en_orden(files, sorted(files, key=lambda r: (pesado_al_final(r), r))):
                zi = zipfile.ZipInfo(rel, FIXED_DATE)
                # PNG/Ogg/JPG/MP3 ya vienen comprimidos: se guardan tal cual (deflate nivel 9 sobre ellos
                # tarda minutos y no ahorra casi nada); el resto va en nivel 6 (apenas más grande que el 9, mucho más rápido)
                zi.compress_type = zipfile.ZIP_STORED if comprimido is None else zipfile.ZIP_DEFLATED
                zi.external_attr = 0o644 << 16
                zi.create_system = 3
                listo[0] = comprimido
                z.writestr(zi, datos, compresslevel=6)
        finally:
            zipfile._get_compressor = original
    os.replace(tmp, out)


if __name__ == "__main__":
    main()
