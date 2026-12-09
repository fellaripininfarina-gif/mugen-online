#!/usr/bin/env python3
"""Borra versiones viejas de Firebase Hosting para no pasarse de la cuota de almacenamiento (Spark).

Conserva la versión que está en vivo y las KEEP más recientes; borra el resto.
Usa la cuenta de servicio del deploy (variable de entorno FIREBASE_SERVICE_ACCOUNT, JSON).
No imprime credenciales. Uso: limpiar_hosting.py <siteId> [KEEP]
"""
import json, os, sys, urllib.request, urllib.error

import google.auth.transport.requests
from google.oauth2 import service_account

site = sys.argv[1]
keep_n = int(sys.argv[2]) if len(sys.argv) > 2 else 2
info = json.loads(os.environ["FIREBASE_SERVICE_ACCOUNT"])
creds = service_account.Credentials.from_service_account_info(info, scopes=["https://www.googleapis.com/auth/cloud-platform"])
creds.refresh(google.auth.transport.requests.Request())
API = "https://firebasehosting.googleapis.com/v1beta1/"


def call(method, path, **q):
    url = API + path + (("?" + "&".join(f"{k}={v}" for k, v in q.items())) if q else "")
    req = urllib.request.Request(url, method=method, headers={"Authorization": "Bearer " + creds.token})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return json.loads(r.read() or b"{}")
    except urllib.error.HTTPError as e:
        return {"_error": e.code, "_body": e.read().decode()[:300]}


def paged(path, key):
    out, tok = [], None
    while True:
        r = call("GET", path, pageSize=100, **({"pageToken": tok} if tok else {}))
        if "_error" in r:
            print("ERROR listando", path, r["_error"], r["_body"]); return out
        out += r.get(key, [])
        tok = r.get("nextPageToken")
        if not tok:
            return out


rel = paged(f"sites/{site}/releases", "releases")
rel.sort(key=lambda r: r.get("releaseTime", ""), reverse=True)
keep = []
live = call("GET", f"sites/{site}/channels/live")
if live.get("release", {}).get("version", {}).get("name"):
    keep.append(live["release"]["version"]["name"])
for r in rel:
    n = r.get("version", {}).get("name")
    if n and n not in keep and len(keep) < keep_n + 1:
        keep.append(n)
vers = paged(f"sites/{site}/versions", "versions")
print(f"versiones: {len(vers)}, se conservan {len(keep)}")
borradas = 0
for v in vers:
    n = v["name"]
    if n in keep or v.get("status") == "DELETED":
        continue
    r = call("DELETE", n)
    if "_error" in r:
        print("no se pudo borrar", n.split("/")[-1], r["_error"], r["_body"])
    else:
        borradas += 1
print(f"borradas: {borradas}")
