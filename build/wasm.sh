#!/usr/bin/env bash
# Build the Ikemen GO browser shell:
#   1. compile the engine to web/ikemen.wasm (GOOS=js GOARCH=wasm)
#   2. copy wasm_exec.js from GOROOT
#   3. package web/content.zip from the engine content dirs (data/ external/ font/)
#
# Pass --shell-only to skip the engine compile and only refresh steps 2-3
# (useful after content-only changes).
#
# Serve the result with any static server, e.g.:
#   node web/dev-server.mjs 8080         # correct .wasm MIME
#   python3 web/serve.py 8080            # ditto
#   (cd web && python3 -m http.server)   # also fine; main.js falls back to
#                                        # non-streaming instantiation if the
#                                        # .wasm MIME type is wrong.
# No cross-origin isolation headers are needed (no SharedArrayBuffer use).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SHELL_ONLY=0
for arg in "$@"; do
	case "$arg" in
		--shell-only) SHELL_ONLY=1 ;;
		*) echo "usage: $0 [--shell-only]" >&2; exit 2 ;;
	esac
done

mkdir -p "$ROOT/web"

# 1. engine -> wasm
if [[ "$SHELL_ONLY" -eq 1 ]]; then
	echo "==> skipping engine build (--shell-only)"
else
	echo "==> building engine to web/ikemen.wasm"
	(cd "$ROOT/engine" && GOEXPERIMENT=arenas GOOS=js GOARCH=wasm go build -trimpath -o "$ROOT/web/ikemen.wasm" ./src)
fi

# 2. wasm_exec.js from GOROOT (lib/wasm on modern Go, misc/wasm on older layouts)
GOROOT_DIR="$(go env GOROOT)"
copied=0
for candidate in "$GOROOT_DIR/lib/wasm/wasm_exec.js" "$GOROOT_DIR/misc/wasm/wasm_exec.js"; do
	if [[ -f "$candidate" ]]; then
		cp "$candidate" "$ROOT/web/wasm_exec.js"
		echo "==> copied $candidate"
		copied=1
		break
	fi
done
if [[ "$copied" -eq 0 ]]; then
	echo "error: wasm_exec.js not found under $GOROOT_DIR" >&2
	exit 1
fi

# 3. content.zip from engine content dirs overlaid with content/
#    (content/ wins on path conflicts: zip updates entries added twice)
# MUGEN-ONLINE: archivos de personajes mayores al límite de GitHub (100 MB) se
# guardan partidos como <archivo>.part-NN junto a <archivo>.sha256; acá se
# reensamblan y se verifica el hash antes de empaquetar.
if [[ -d "$ROOT/content/chars" ]]; then
	while IFS= read -r first; do
		base="${first%.part-00}"
		cat "$base".part-* > "$base"
		if [[ -f "$base.sha256" ]]; then
			echo "$(cat "$base.sha256")  $base" | sha256sum -c --quiet - || { echo "error: hash distinto en $base" >&2; exit 1; }
		fi
		echo "==> reensamblado $(basename "$base") ($(du -h "$base" | cut -f1))"
	done < <(find "$ROOT/content/chars" -name '*.part-00')
fi

echo "==> packaging web/content.zip"
rm -f "$ROOT/web/content.zip"
# exclusions: Vulkan-only shader binaries (no Vulkan on WebGL2), Windows .ico
# files and icon sources (config only references the IkemenCylia_*.png icons)
# (build/make_zip.py arma el zip al final: determinista, ver más abajo)
ZIP_ROOTS=("$ROOT/engine:data,external,font")
if [[ -d "$ROOT/content" ]]; then
	# MUGEN-ONLINE: copia de trabajo (enlaces duros) donde build/optimize_char.py
	# achica cada personaje para la descarga web; content/ no se modifica.
	STAGE="$ROOT/build/.stage"
	rm -rf "$STAGE"; mkdir -p "$STAGE"
	cp -al "$ROOT/content/." "$STAGE/"
	if [[ "${MUGEN_NO_OPTIMIZE:-0}" != "1" ]]; then
		command -v ffmpeg >/dev/null || echo "aviso: sin ffmpeg los sonidos quedan en WAV"
		# Caché: un personaje ya optimizado no se vuelve a procesar mientras no cambien
		# sus archivos (blobs de git) ni optimize_char.py. CI la guarda con actions/cache.
		OPTCACHE="${MUGEN_OPTCACHE:-$ROOT/build/.optcache}"
		mkdir -p "$OPTCACHE"
		# Valor fijo (hash que tenía optimize_char.py antes de agregar la marca .optimizado). Cambiarlo SOLO si cambia
		# la forma de comprimir: invalida la caché y obliga a reprocesar todos los personajes (~90 min).
		OPT_HASH="61e0059899855e8d"
		for cdir in "$STAGE"/chars/*/; do
			if compgen -G "$cdir*.def" >/dev/null; then
				name="$(basename "$cdir")"
				# subido ya comprimido (build/optimize_char.py deja la marca .optimizado): no se procesa de nuevo
				if [[ -f "$cdir.optimizado" ]]; then echo "==> $name: ya optimizado en el repositorio"; continue; fi
				key="$( { echo "$OPT_HASH"; git -C "$ROOT" ls-files -s "content/chars/$name" 2>/dev/null || find "$ROOT/content/chars/$name" -type f -exec sha256sum {} +; } | sha256sum | cut -c1-16)"
				hit="$OPTCACHE/$name/$key"
				if [[ -f "$hit/.ok" ]]; then
					rm -rf "${cdir%/}"; mkdir -p "${cdir%/}"
					cp -a "$hit/." "${cdir%/}/"; rm -f "${cdir%/}/.ok"
					mv "${cdir%/}/_informe.txt" "$STAGE/chars/$name.optimizacion.txt" 2>/dev/null || true
					echo "==> $name: optimizado desde la caché ($key)"
				else
					echo "==> optimizando $name"
					python3 "$ROOT/build/optimize_char.py" "${cdir%/}"
					rm -rf "$OPTCACHE/$name"; mkdir -p "$hit"
					(cd "${cdir%/}" && find . -type f ! -name '*.part-[0-9][0-9]' ! -name '*.sha256' -exec cp --parents {} "$hit/" \;)
					cp "$STAGE/chars/$name.optimizacion.txt" "$hit/_informe.txt" 2>/dev/null || true
					touch "$hit/.ok"
				fi
			fi
		done
		# quitar de la caché personajes que ya no existen
		for c in "$OPTCACHE"/*/; do [[ -d "$c" && ! -d "$STAGE/chars/$(basename "$c")" ]] && rm -rf "$c"; done
	fi
	overlay_dirs=()
	for d in "$STAGE"/*/; do
		[[ -d "$d" ]] && overlay_dirs+=("$(basename "$d")")
	done
	if [[ ${#overlay_dirs[@]} -gt 0 ]]; then
		ZIP_ROOTS+=("$STAGE:$(IFS=,; echo "${overlay_dirs[*]}")")
	fi
fi
python3 "$ROOT/build/make_zip.py" "$ROOT/web/content.zip" "${ZIP_ROOTS[@]}"
echo "==> done: $(du -h "$ROOT/web/content.zip" | cut -f1) content.zip"

# 4. build stamp: lets the running page tell which deploy it is and offer
#    "check for updates" (web/loader.js compares this against a fresh fetch)
STAMP="$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo local)-$(date -u +%Y%m%d%H%M)"
printf '%s\n' "$STAMP" > "$ROOT/web/version.txt"
echo "==> stamped web/version.txt: $STAMP"

# 5. roster.json para el lobby (selección de personaje sincronizada)
python3 "$ROOT/build/roster.py"

# 6. MUGEN-ONLINE: content.zip e ikemen.wasm se sirven en piezas chicas de 4 MiB
#    con nombre por contenido (<nombre>.<hash>), listadas en <nombre>.parts.json.
#    web/split-fetch.js baja piezas enteras (sin Range: algunos nodos de Cloudflare
#    lo ignoran o tardan con archivos grandes) y las guarda en la caché del
#    navegador; una pieza que no cambió entre publicaciones no se vuelve a bajar.
python3 - "$ROOT/web" <<'PY'
import hashlib, json, pathlib, sys, zipfile

def cortes(f, total, part):
    """Posiciones donde empieza cada pieza. En el zip se corta donde cambia de personaje (o de carpeta),
    así agregar uno no corre los bytes de los demás y sus piezas no se vuelven a subir ni a bajar."""
    marcas = {0, total}
    if f.suffix == ".zip":
        with zipfile.ZipFile(f) as z:
            antes = None
            for e in sorted(z.infolist(), key=lambda e: e.header_offset):
                t = e.filename.split("/")
                pesado = t[0] in ("stages", "sound") and e.filename.endswith((".sff", ".ogg"))
                if e.is_dir(): grupo = "carpetas"
                elif t[0] == "chars" and len(t) > 2: grupo = t[1]
                else: grupo = e.filename if pesado else t[0]
                if grupo != antes: marcas.add(e.header_offset)
                antes = grupo
            marcas.add(z.start_dir)
    m = sorted(marcas)
    return [(i, min(i + part, b)) for a, b in zip(m, m[1:]) for i in range(a, b, part)]

web = pathlib.Path(sys.argv[1]); PART = 4 * 1024 * 1024
for name, typ in (("content.zip", "application/zip"), ("ikemen.wasm", "application/wasm")):
    f = web / name
    if not f.exists():
        continue
    for old in list(web.glob(name + ".[0-9][0-9][0-9]")) + list(web.glob(name + ".p-*")):
        old.unlink()
    total, parts, entero = f.stat().st_size, [], hashlib.sha256()
    with f.open("rb") as src:  # los cortes cubren el archivo entero, en orden
        for a, b in cortes(f, total, PART):
            chunk = src.read(b - a)
            entero.update(chunk)
            h = hashlib.sha256(chunk).hexdigest()
            pn = f"{name}.p-{h[:20]}"
            (web / pn).write_bytes(chunk); parts.append({"name": pn, "size": len(chunk), "sha256": h})
    (web / (name + ".parts.json")).write_text(json.dumps({"type": typ, "sha256": entero.hexdigest(), "parts": parts}))
    f.unlink()
    print(f"==> {name}: {total / 1e6:.1f} MB en {len(parts)} piezas")
big = [p.name for p in web.rglob("*") if p.is_file() and p.stat().st_size > 25 * 1024 * 1024]
if big:
    sys.exit(f"error: archivos de más de 25 MiB en web/: {big}")
PY
