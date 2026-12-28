#!/usr/bin/env python3
"""Publica web/ en Cloudflare Pages usando todos los núcleos (misma API de subida directa que wrangler).

  pages_deploy.py completo CARPETA            sube la carpeta armada entera (solo viaja lo que falta)
  pages_deploy.py incremental CARPETA ANTERIOR  CARPETA tiene lo del repo más las piezas de los personajes nuevos
                                              (build/armado.py); el resto se toma del manifiesto publicado
  pages_deploy.py rapido   CARPETA ANTERIOR   cambios solo de web/: CARPETA tiene lo que está en el repo;
                                              los personajes y mapas se toman del manifiesto publicado

El sitio publica deploy-manifest.json (commit y hash de cada archivo): con eso el modo rápido arma la
versión nueva sin bajar ni rearmar el juego.
Entorno: CLOUDFLARE_API_TOKEN, CLOUDFLARE_ACCOUNT_ID, COMMIT; opcional PAGES_BRANCH (main).
"""
import base64, json, os, re, sys, time, urllib.error, urllib.request, uuid
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor

from blake3 import blake3

PROYECTO = "mugen-online"
API = "https://api.cloudflare.com/client/v4"
MANIFIESTO = "deploy-manifest.json"
# lo que genera build/wasm.sh (no está en el repositorio): en modo rápido se conserva lo publicado
GENERADO = re.compile(r"^(content\.zip\.|ikemen\.wasm\.|armado\.json$|roster\.json$|wasm_exec\.js$|version\.txt$|portraits/|sprites/|stage-thumbs/)")
EXCLUIR = re.compile(r"(^|/)(node_modules|__pycache__|\.git|\.DS_Store)(/|$)|^(test/|dev-server\.mjs$|serve\.py$|_headers$|_redirects$|deploy-manifest\.json$)")
TIPOS = {"html": "text/html", "js": "application/javascript", "mjs": "application/javascript", "css": "text/css",
         "json": "application/json", "txt": "text/plain", "png": "image/png", "jpg": "image/jpeg", "jpeg": "image/jpeg",
         "gif": "image/gif", "webp": "image/webp", "svg": "image/svg+xml", "ico": "image/x-icon", "wasm": "application/wasm",
         "ogg": "audio/ogg", "mp3": "audio/mpeg", "wav": "audio/wav", "woff": "font/woff", "woff2": "font/woff2"}


def extension(ruta):
    return os.path.splitext(ruta)[1][1:]


def hash_de(par):
    """Mismo hash que wrangler: blake3(base64 del contenido + extensión), 32 caracteres."""
    rel, full = par
    with open(full, "rb") as f:
        b = base64.b64encode(f.read())
    return rel, blake3(b + extension(rel).encode()).hexdigest()[:32]


def archivos(carpeta):
    out = {}
    for dp, _, fns in os.walk(carpeta):
        for fn in fns:
            full = os.path.join(dp, fn)
            rel = os.path.relpath(full, carpeta).replace(os.sep, "/")
            if not EXCLUIR.search(rel):
                out[rel] = full
    return out


def pedir(url, cuerpo=None, token=None, tipo="application/json", intentos=5):
    for n in range(intentos):
        req = urllib.request.Request(url, data=cuerpo, headers={"User-Agent": "mugen-deploy", **({"Authorization": "Bearer " + token} if token else {}), **({"Content-Type": tipo} if cuerpo is not None else {})})
        try:
            with urllib.request.urlopen(req, timeout=300) as r:
                d = json.load(r)
            if d.get("success"):
                return d.get("result")
            error = str(d.get("errors"))
        except urllib.error.HTTPError as e:
            error = f"HTTP {e.code}: {e.read().decode(errors='replace')[:300]}"
        except OSError as e:
            error = str(e)
        print(f"aviso: {url.split('/')[-1]}: {error} (intento {n + 1})", flush=True)
        time.sleep(2 ** n)
    sys.exit("error: Cloudflare no respondió bien")


def publicado():
    url = os.environ.get("SITIO", "https://mugen-online.pages.dev") + f"/{MANIFIESTO}?{int(time.time())}"
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "mugen-deploy"}), timeout=60) as r:
        return json.load(r)


def main():
    modo, carpeta = sys.argv[1], sys.argv[2]
    cuenta, clave, commit = os.environ["CLOUDFLARE_ACCOUNT_ID"], os.environ["CLOUDFLARE_API_TOKEN"], os.environ["COMMIT"]
    rama = os.environ.get("PAGES_BRANCH") or "main"
    locales = archivos(carpeta)
    if modo == "incremental":
        with open(sys.argv[3]) as f:
            viejo = json.load(f)["files"]
        with open(os.path.join(carpeta, "content.zip.parts.json")) as f:
            piezas = [p["name"] for p in json.load(f)["parts"]]
        # de lo publicado sirven el motor, los retratos y las piezas que el zip nuevo sigue usando
        hashes = {k: h for k, h in viejo.items() if GENERADO.search(k) and not k.startswith("content.zip.p-")}
        hashes.update({p: viejo[p] for p in piezas if p in viejo})
        sin = [p for p in piezas if p not in hashes and p not in locales]
        if sin:
            sys.exit(f"error: faltan {len(sin)} piezas (ej. {sin[0]})")
    elif modo == "rapido":
        with open(sys.argv[3]) as f:
            viejo = json.load(f)["files"]
        hashes = {k: h for k, h in viejo.items() if GENERADO.search(k)}
        if not any(k.startswith("content.zip.p-") for k in hashes):
            sys.exit("error: el manifiesto publicado no tiene el juego")
        sello = f"{commit[:7]}-{time.strftime('%Y%m%d%H%M', time.gmtime())}\n"
        ruta = os.path.join(carpeta, "version.txt")
        with open(ruta, "w") as f:
            f.write(sello)
        locales["version.txt"] = ruta
    else:
        hashes = {}
    with ProcessPoolExecutor() as pool:
        hashes.update(pool.map(hash_de, locales.items(), chunksize=4))
    with open(os.path.join(carpeta, MANIFIESTO), "w") as f:
        json.dump({"commit": commit, "files": hashes}, f)
    locales[MANIFIESTO] = os.path.join(carpeta, MANIFIESTO)
    hashes[MANIFIESTO] = hash_de((MANIFIESTO, locales[MANIFIESTO]))[1]
    print(f"==> {len(hashes)} archivos con hash", flush=True)

    base = f"{API}/accounts/{cuenta}/pages/projects/{PROYECTO}"
    jwt = lambda: pedir(base + "/upload-token", token=clave)["jwt"]
    por_hash = {h: k for k, h in hashes.items()}
    faltan = pedir(API + "/pages/assets/check-missing", json.dumps({"hashes": list(por_hash)}).encode(), jwt())
    perdidos = [por_hash[h] for h in faltan if por_hash[h] not in locales]
    if perdidos:  # Cloudflare ya no tiene una pieza vieja: hay que armar todo
        sys.exit(f"error: faltan en el servidor {len(perdidos)} archivos que no están acá (ej. {perdidos[0]})")
    tandas, actual, peso = [], [], 0
    for h in faltan:
        n = os.path.getsize(locales[por_hash[h]])
        if actual and (peso + n > 30_000_000 or len(actual) >= 500):
            tandas.append(actual)
            actual, peso = [], 0
        actual.append(h)
        peso += n
    if actual:
        tandas.append(actual)

    def subir(tanda):
        cuerpo = []
        for h in tanda:
            rel = por_hash[h]
            with open(locales[rel], "rb") as f:
                datos = base64.b64encode(f.read()).decode()
            cuerpo.append({"key": h, "value": datos, "metadata": {"contentType": TIPOS.get(extension(rel).lower(), "application/octet-stream")}, "base64": True})
        pedir(API + "/pages/assets/upload", json.dumps(cuerpo).encode(), jwt())

    print(f"==> subiendo {len(faltan)} archivos nuevos en {len(tandas)} tandas", flush=True)
    with ThreadPoolExecutor(6) as pool:
        list(pool.map(subir, tandas))
    pedir(API + "/pages/assets/upsert-hashes", json.dumps({"hashes": list(por_hash)}).encode(), jwt())

    limite = uuid.uuid4().hex
    partes = [("manifest", None, json.dumps({"/" + k: h for k, h in hashes.items()}).encode()),
              ("branch", None, rama.encode()), ("commit_dirty", None, b"true")]
    cabeceras = os.path.join(carpeta, "_headers")
    if os.path.exists(cabeceras):
        with open(cabeceras, "rb") as f:
            partes.append(("_headers", "_headers", f.read()))
    cuerpo = b""
    for nombre, archivo, datos in partes:
        fn = f'; filename="{archivo}"' if archivo else ""
        cuerpo += f'--{limite}\r\nContent-Disposition: form-data; name="{nombre}"{fn}\r\n\r\n'.encode() + datos + b"\r\n"
    cuerpo += f"--{limite}--\r\n".encode()
    r = pedir(base + "/deployments", cuerpo, clave, f"multipart/form-data; boundary={limite}")
    print("==> publicado:", r.get("url"))


if __name__ == "__main__":
    main()
