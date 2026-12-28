#!/usr/bin/env python3
"""Corta content.zip en piezas y permite rearmar SOLO lo que cambió.

  armado.py cortar WEB                 (armado completo, desde build/wasm.sh) corta content.zip e ikemen.wasm en
                                       piezas de 4 MiB con nombre por contenido y anota en WEB/armado.json qué
                                       piezas y qué entradas del zip tiene cada personaje/carpeta.
  armado.py incremental WEB ANTERIOR   con el armado.json publicado: baja del repositorio solo los personajes que
                                       cambiaron, arma sus piezas y reutiliza las demás. El zip resultante es igual,
                                       byte por byte, al de un armado completo. Sale con código 3 si hace falta
                                       armar todo (cambió el motor o no hay datos).

El zip está ordenado por carpeta y cortado donde cambia de personaje, y las cabeceras de cada archivo no dependen de
su posición: por eso las piezas de lo que no cambió sirven tal cual y solo se rehace el índice del final.
"""
import hashlib, io, json, os, pathlib, shutil, subprocess, sys, tempfile, time, zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "build"))
import make_zip  # noqa: E402

PART = 4 * 1024 * 1024
ESTADO = "armado.json"
# si cambia algo de esto, las piezas viejas no sirven: armado completo
MOTOR = ["engine/go.mod", "engine/go.sum", "engine/src", "build/wasm.sh", "build/make_zip.py", "build/armado.py"]


def git(*args, **kw):
    return subprocess.run(["git", "-C", str(ROOT), *args], check=True, stdout=subprocess.PIPE, **kw).stdout


def arbol(*rutas):
    """[(ruta, id de contenido)] de lo que hay en HEAD (no baja los archivos)."""
    out = []
    for linea in git("ls-tree", "-r", "-z", "HEAD", "--", *rutas).decode("utf-8", "surrogateescape").split("\0"):
        if linea:
            meta, ruta = linea.split("\t", 1)
            out.append((ruta, meta.split()[2]))
    return out


def motor():
    return hashlib.sha256(repr(arbol(*MOTOR)).encode()).hexdigest()[:20]


def grupo(nombre):
    """Misma división en la que se corta el zip: un personaje, un archivo pesado de escenario o una carpeta."""
    t = nombre.split("/")
    if nombre.endswith("/"):
        return "carpetas"
    if t[0] == "chars" and len(t) > 2:
        return t[1]
    return nombre if t[0] in ("stages", "sound") and nombre.endswith((".sff", ".ogg")) else t[0]


def fuentes():
    """Lo que va al zip según el repositorio: {nombre en el zip: [(ruta, id), ...]} y sus carpetas.
    content/ pisa a engine/; un archivo partido en .part-NN es uno solo."""
    archivos, carpetas = {}, set()
    for base, rutas in (("engine/", ["engine/data", "engine/external", "engine/font"]), ("content/", ["content"])):
        capa = {}
        for ruta, oid in arbol(*rutas):
            rel = ruta[len(base):]
            if "/" not in rel:
                continue
            partes = rel.split("/")
            for i in range(1, len(partes)):
                d = "/".join(partes[:i])
                if not make_zip.excluded(d):
                    carpetas.add(d + "/")
            entero, sep, n = rel.rpartition(".part-")
            if sep and len(n) == 2 and n.isdigit():
                capa.setdefault(entero, []).append((ruta, oid))
            elif not make_zip.excluded(rel):
                capa[rel] = [(ruta, oid)]
        archivos.update(capa)
    return archivos, carpetas


def tramos(nombres):
    """Nombres en el orden del zip -> [(grupo, [nombres])], un tramo cada vez que cambia el grupo."""
    out = []
    for n in nombres:
        g = grupo(n)
        if not out or out[-1][0] != g:
            out.append((g, []))
        out[-1][1].append(n)
    return out


def en_el_zip(archivos):
    return sorted(archivos, key=lambda r: (make_zip.pesado_al_final(r), r))


def claves(archivos):
    """[(grupo, clave, [nombres])]: la clave cambia si cambia algo que entra en el tramo."""
    opt = dict(arbol("build/optimize_char.py")).get("build/optimize_char.py", "")
    marcados = {r.split("/")[2] for r, _ in arbol("content/chars") if r.endswith("/.optimizado")}
    out = []
    for g, nombres in tramos(en_el_zip(archivos)):
        sin_comprimir = nombres[0].startswith("chars/") and g not in marcados
        k = repr([g, [(n, [o for _, o in archivos[n]]) for n in nombres], opt if sin_comprimir else ""])
        out.append((g, hashlib.sha256(k.encode("utf-8", "surrogateescape")).hexdigest()[:24], nombres))
    return out


def pieza(web, datos, nombre="content.zip"):
    h = hashlib.sha256(datos).hexdigest()
    pn = f"{nombre}.p-{h[:20]}"
    (web / pn).write_bytes(datos)
    return {"name": pn, "size": len(datos), "sha256": h}


def entrada(e, base):
    return [e.filename, e.CRC, e.compress_size, e.file_size, e.compress_type, e.header_offset - base, e.external_attr, e.flag_bits]


def manifiesto_partes(web, nombre, tipo, partes, entero):
    (web / (nombre + ".parts.json")).write_text(json.dumps({"type": tipo, "sha256": entero, "parts": partes}))


def cortar(web):
    for nombre, tipo in (("content.zip", "application/zip"), ("ikemen.wasm", "application/wasm")):
        f = web / nombre
        if not f.exists():
            continue
        for viejo in list(web.glob(nombre + ".[0-9][0-9][0-9]")) + list(web.glob(nombre + ".p-*")):
            viejo.unlink()
        total, lista, marcas = f.stat().st_size, [], []
        if nombre.endswith(".zip"):
            with zipfile.ZipFile(f) as z:
                for e in sorted(z.infolist(), key=lambda e: e.header_offset):
                    g = grupo(e.filename)
                    if not marcas or marcas[-1][0] != g:
                        marcas.append((g, e.header_offset, []))
                    marcas[-1][2].append(entrada(e, marcas[-1][1]))
                indice = z.start_dir
        else:
            marcas, indice = [("", 0, [])], total
        partes, entero, cuales = [], hashlib.sha256(), []
        limites = [m[1] for m in marcas] + [indice, total]
        with f.open("rb") as src:  # los cortes cubren el archivo entero, en orden
            for a, b in zip(limites, limites[1:]):
                propias = []
                for i in range(a, b, PART):
                    datos = src.read(min(PART, b - i))
                    entero.update(datos)
                    propias.append(pieza(web, datos, nombre))
                partes += propias
                cuales.append(propias)
        manifiesto_partes(web, nombre, tipo, partes, entero.hexdigest())
        f.unlink()
        print(f"==> {nombre}: {total / 1e6:.1f} MB en {len(partes)} piezas")
        if nombre.endswith(".zip"):
            guardar_estado(web, marcas, cuales)


def guardar_estado(web, marcas, piezas):
    archivos, _ = fuentes()
    esperados = claves(archivos)
    reales = [m for m in marcas if m[0] != "carpetas"]
    if [g for g, _, _ in esperados] != [m[0] for m in reales]:
        print("aviso: el zip no coincide con el repositorio; la próxima publicación arma todo")
        (web / ESTADO).unlink(missing_ok=True)
        return
    propias = [p for m, p in zip(marcas, piezas) if m[0] != "carpetas"]
    lista = [{"clave": k, "piezas": p, "entradas": m[2]} for (_, k, _), m, p in zip(esperados, reales, propias)]
    (web / ESTADO).write_text(json.dumps({"motor": motor(), "tramos": lista}))


def bajar(oids):
    """Trae del servidor, en pocos pedidos, los archivos de lo que cambió (en un clon parcial no están)."""
    oids = sorted(set(oids))
    for i in range(0, len(oids), 2000):
        git("-c", "fetch.negotiationAlgorithm=noop", "fetch", "-q", "origin", "--no-tags", "--no-write-fetch-head",
            "--recurse-submodules=no", "--filter=blob:none", "--stdin", input=("\n".join(oids[i:i + 2000]) + "\n").encode())


def escribir_archivos(lista):
    """Deja en el árbol de trabajo [(ruta, id)]."""
    for ruta, oid in lista:
        destino = ROOT / ruta
        destino.parent.mkdir(parents=True, exist_ok=True)
        with open(destino, "wb") as f:
            subprocess.run(["git", "-C", str(ROOT), "cat-file", "blob", oid], stdout=f, check=True)


def preparar_tramo(g, nombres, archivos, escena, comprimido):
    """Arma en `escena` los archivos de un tramo como lo hace wasm.sh. Devuelve {nombre: ruta}."""
    origen = [p for n in nombres for p in archivos[n]]
    escribir_archivos(origen)
    for n in nombres:
        destino = escena / n
        destino.parent.mkdir(parents=True, exist_ok=True)
        with open(destino, "wb") as out:
            for ruta, _ in archivos[n]:
                with open(ROOT / ruta, "rb") as src:
                    shutil.copyfileobj(src, out)
        if ".part-" in archivos[n][0][0]:  # los retratos leen el .sff entero desde content/
            shutil.copyfile(destino, ROOT / "content" / n)
    carpeta = escena / "chars" / g
    if nombres[0].startswith("chars/") and carpeta.is_dir() and any(carpeta.glob("*.def")) and not comprimido:
        print(f"==> optimizando {g}", flush=True)
        subprocess.run([sys.executable, str(ROOT / "build/optimize_char.py"), str(carpeta)], check=True)
    if nombres[0].startswith("chars/") and len(nombres[0].split("/")) > 2:
        return {p.relative_to(escena).as_posix(): str(p) for p in carpeta.rglob("*") if p.is_file() and not make_zip.excluded(p.relative_to(escena).as_posix())}
    return {n: str(escena / n) for n in nombres}


def segmento(web, temporal, files, dirs):
    """Zip con solo esos archivos -> (piezas de sus bytes, sus entradas)."""
    z_tmp = str(temporal / "tramo.zip")
    make_zip.escribir(z_tmp, files, dirs)
    with zipfile.ZipFile(z_tmp) as z:
        entradas = [entrada(e, 0) for e in sorted(z.infolist(), key=lambda e: e.header_offset)]
        fin = z.start_dir
    partes = []
    with open(z_tmp, "rb") as f:
        for i in range(0, fin, PART):
            partes.append(pieza(web, f.read(min(PART, fin - i))))
    return partes, entradas


def indice(temporal, entradas, inicio):
    """El índice final del zip (lo escribe zipfile sobre un archivo vacío del tamaño de los datos)."""
    ruta = temporal / "indice.zip"
    with open(ruta, "wb") as f:
        with zipfile.ZipFile(f, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
            for nombre, crc, csize, usize, metodo, pos, attr, flags in entradas:
                e = zipfile.ZipInfo(nombre, make_zip.FIXED_DATE)
                e.CRC, e.compress_size, e.file_size, e.compress_type = crc, csize, usize, metodo
                e.header_offset, e.external_attr, e.flag_bits, e.create_system = pos, attr, flags, 3
                z.filelist.append(e)
                z.NameToInfo[nombre] = e
            f.seek(inicio)
            z.start_dir = inicio
            z._didModify = True
    with open(ruta, "rb") as f:
        f.seek(inicio)
        return f.read()


def incremental(web, anterior):
    estado = json.loads(pathlib.Path(anterior).read_text())
    if estado.get("motor") != motor():
        print("armado completo: cambió el motor o la forma de armar")
        sys.exit(3)
    web = pathlib.Path(web)
    archivos, carpetas = fuentes()
    nuevos_tramos = claves(archivos)
    viejos = {t["clave"]: t for t in estado["tramos"]}
    cambian = [(g, k, n) for g, k, n in nuevos_tramos if k not in viejos]
    print(f"==> {len(nuevos_tramos)} partes del juego; cambiaron {len(cambian)}: {', '.join(g for g, _, _ in cambian)[:600]}", flush=True)
    bajar([o for _, _, n in cambian for x in n for _, o in archivos[x]])
    temporal = pathlib.Path(tempfile.mkdtemp())
    lista, piezas, entradas, pos, personajes = [], [], [], 0, []
    marcados = {r.split("/")[2] for r, _ in arbol("content/chars") if r.endswith("/.optimizado")}

    def agregar(partes, propias):
        nonlocal pos
        piezas.extend(partes)
        entradas.extend(e[:5] + [e[5] + pos] + e[6:] for e in propias)
        pos += sum(p["size"] for p in partes)

    agregar(*segmento(web, temporal, {}, carpetas))
    for g, k, nombres in nuevos_tramos:
        t = viejos.get(k)
        if t is None:
            escena = temporal / "escena"
            shutil.rmtree(escena, ignore_errors=True)
            partes, propias = segmento(web, temporal, preparar_tramo(g, nombres, archivos, escena, g in marcados), [])
            t = {"clave": k, "piezas": partes, "entradas": propias}
            if nombres[0].startswith("chars/"):
                personajes.append(g)
        lista.append(t)
        agregar(t["piezas"], t["entradas"])
    cola = indice(temporal, entradas, pos)
    piezas += [pieza(web, cola[i:i + PART]) for i in range(0, len(cola), PART)]
    marca = hashlib.sha256("".join(p["sha256"] for p in piezas).encode()).hexdigest()
    manifiesto_partes(web, "content.zip", "application/zip", piezas, marca)
    (web / ESTADO).write_text(json.dumps({"motor": estado["motor"], "tramos": lista}))
    (web / "version.txt").write_text(f"{git('rev-parse', '--short=7', 'HEAD').decode().strip()}-{time.strftime('%Y%m%d%H%M', time.gmtime())}\n")
    shutil.rmtree(temporal)
    (web.parent / "personajes-nuevos.txt").write_text("\n".join(personajes))
    print(f"==> content.zip: {(pos + len(cola)) / 1e6:.1f} MB en {len(piezas)} piezas")


if __name__ == "__main__":
    if sys.argv[1] == "cortar":
        cortar(pathlib.Path(sys.argv[2]))
    else:
        incremental(sys.argv[2], sys.argv[3])
