#!/usr/bin/env python3
"""Comprueba que el armado incremental (build/armado.py) da el mismo content.zip, byte por byte, que uno completo.
Arma un repositorio chico con personajes de verdad, publica "todo", cambia y agrega personajes y compara.
Uso: python3 tests/armado_test.py   (desde un clon con los archivos de content/)"""
import hashlib, json, os, pathlib, shutil, subprocess, sys, tempfile, zipfile

ORIGEN = pathlib.Path(__file__).resolve().parent.parent
PERSONAJES = ["Hantengu", "HiveKnight", "SoulWarrior"]
NUEVO = "TheXKnight"


def sh(cwd, *a):
    subprocess.run(a, cwd=cwd, check=True, stdout=subprocess.DEVNULL)


def completo(repo):
    web, escena = repo / "web", repo / "build/.stage"
    shutil.rmtree(web, ignore_errors=True)
    shutil.rmtree(escena, ignore_errors=True)
    web.mkdir()
    shutil.copytree(repo / "content", escena)
    for primero in list(escena.rglob("*.part-00")):
        base = str(primero)[:-8]
        with open(base, "wb") as out:
            for p in sorted(primero.parent.glob("*.part-[0-9][0-9]")):
                if str(p).startswith(base):
                    out.write(p.read_bytes())
    capas = ",".join(sorted(d.name for d in escena.iterdir() if d.is_dir()))
    sh(repo, sys.executable, "build/make_zip.py", "web/content.zip", f"{repo}/engine:data,external,font", f"{escena}:{capas}")
    zip_bytes = (web / "content.zip").read_bytes()
    sh(repo, sys.executable, "build/armado.py", "cortar", "web")
    return zip_bytes


def unir(web):
    m = json.loads((web / "content.zip.parts.json").read_text())
    return m["parts"]


def main():
    base = pathlib.Path(tempfile.mkdtemp())
    repo = base / "repo"
    repo.mkdir()
    for r in ["build/make_zip.py", "build/armado.py", "build/optimize_char.py", "build/wasm.sh", "engine/go.mod", "engine/go.sum"]:
        (repo / r).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(ORIGEN / r, repo / r)
    for r in ["engine/data", "engine/external", "engine/font", "content/data"] + [f"content/chars/{p}" for p in PERSONAJES]:
        shutil.copytree(ORIGEN / r, repo / r)
    (repo / "engine/src").mkdir()
    (repo / "engine/src/m.go").write_text("x")
    sh(repo, "git", "init", "-q")
    sh(repo, "git", "add", "-Af", ".")
    sh(repo, "git", "-c", "user.name=t", "-c", "user.email=t@t", "commit", "-qm", "a")
    completo(repo)
    publicado = base / "publicado"
    shutil.copytree(repo / "web", publicado)

    shutil.copytree(ORIGEN / f"content/chars/{NUEVO}", repo / f"content/chars/{NUEVO}")  # personaje nuevo
    with open(repo / "content/chars/HiveKnight/CAMBIOS.md", "a") as f:  # uno modificado
        f.write("\ncambio\n")
    with open(repo / "content/data/select.def", "a") as f:
        f.write("\n; cambio\n")
    sh(repo, "git", "add", "-Af", "content")
    sh(repo, "git", "-c", "user.name=t", "-c", "user.email=t@t", "commit", "-qm", "b")
    shutil.rmtree(repo / "web")
    (repo / "web").mkdir()
    sh(repo, sys.executable, "build/armado.py", "incremental", "web", str(publicado / "armado.json"))
    hechas = sorted(p.name for p in (repo / "web").glob("content.zip.p-*"))
    partes = unir(repo / "web")
    armado = b""
    for p in partes:
        f = repo / "web" / p["name"]
        armado += (f if f.exists() else publicado / p["name"]).read_bytes()
    estado_inc = json.loads((repo / "web/armado.json").read_text())
    nuevos = (repo / "personajes-nuevos.txt").read_text().split()

    entero = completo(repo)
    estado_full = json.loads((repo / "web/armado.json").read_text())
    print("personajes rearmados:", nuevos, "| piezas nuevas:", len(hechas), "de", len(partes))
    print("zip completo:", len(entero), "incremental:", len(armado))
    assert armado == entero, "los zip no son iguales"
    assert unir(repo / "web") == partes, "las piezas no son iguales"
    assert estado_full == estado_inc, "el estado guardado no es igual"
    assert zipfile.ZipFile(__import__("io").BytesIO(armado)).testzip() is None
    assert sorted(nuevos) == sorted(["HiveKnight", NUEVO])
    print("OK")
    shutil.rmtree(base)


if __name__ == "__main__":
    main()
