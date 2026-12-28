// MUGEN-ONLINE: archivos en piezas. build/wasm.sh corta content.zip e ikemen.wasm
// en piezas de 4 MiB con nombre por contenido (<nombre>.p-<hash>) y escribe
// <nombre>.parts.json. __mugenFetch(url, init) se comporta como fetch() sobre el
// archivo entero: respeta "Range: bytes=a-b" y "bytes=-n" (responde 206 con
// Content-Range) y sin Range devuelve el archivo completo. Si no hay manifiesto,
// es un fetch() normal.
//
// Cada pieza se baja ENTERA (sin Range: algunos nodos de Cloudflare lo ignoran o
// se traban con pedidos parciales) y se guarda en la caché del navegador (Cache
// API) con su hash: la segunda vez no se descarga, y una pieza que no cambió entre
// publicaciones tampoco. Se verifica el sha256 de cada pieza.
(function () {
	"use strict";
	const manifests = new Map();
	const CACHE = "mugen-piezas-v1";
	const stats = { piezas: 0, desdeCache: 0, bytesRed: 0, bytesCache: 0 };

	async function load(names) {
		await Promise.all(names.map(async (name) => {
			try {
				const r = await fetch(name + ".parts.json", { cache: "no-cache" });
				if (!r.ok) return;
				const m = await r.json();
				let off = 0;
				m.parts = m.parts.map((p) => { const q = { name: p.name, size: p.size, sha256: p.sha256 || null, start: off }; off += p.size; return q; });
				m.total = off;
				manifests.set(name, m);
			} catch (e) { /* sin manifiesto: archivo entero */ }
		}));
		setTimeout(prune, 60000);
	}

	let cacheP = null;
	function cache() {
		if (!cacheP) cacheP = globalThis.caches ? caches.open(CACHE).catch(() => null) : Promise.resolve(null);
		return cacheP;
	}
	const ckey = (p) => "/__mugen/pieza/" + p.name;

	async function sha256hex(buf) {
		const d = new Uint8Array(await crypto.subtle.digest("SHA-256", buf));
		let s = "";
		for (const b of d) s += b.toString(16).padStart(2, "0");
		return s;
	}

	// Pedidos simultáneos limitados (no saturar la conexión del jugador).
	const MAX_ACTIVOS = 6;
	let activos = 0;
	const cola = [];
	async function turno(fn) {
		if (activos >= MAX_ACTIVOS) await new Promise((r) => cola.push(r));
		activos++;
		try { return await fn(); } finally { activos--; const n = cola.shift(); if (n) n(); }
	}

	// Dos servidores con los mismos archivos: Cloudflare Pages (sin límite de
	// transferencia) primero y Firebase Hosting (rápido pero con cuota diaria) si
	// Cloudflare no empieza a responder en ESPERA_MS. En algunas zonas el nodo de
	// Cloudflare deja pedidos colgados; así no traban la carga.
	const ESPERA_MS = 4000;
	const ESPEJOS = /^(localhost|127\.0\.0\.1|\[::1\])$/.test(location.hostname) ? [""]
		: ["https://mugen-online.pages.dev/", "https://mugen-online.web.app/"];
	stats.porServidor = {};

	function pedir(base, p, ctl) {
		const url = base ? base + p.name : p.name;
		const mismo = !base || url.startsWith(location.origin + "/");
		return fetch(url, { cache: "no-store", signal: ctl.signal, mode: mismo ? "same-origin" : "cors", credentials: "omit" })
			.then((resp) => { if (!resp.ok) throw new Error("fetch " + url + ": HTTP " + resp.status); return { resp, base }; });
	}

	async function verificar(p, buf) {
		if (buf.length !== p.size) throw new Error("pieza " + p.name + ": tamaño " + buf.length + " ≠ " + p.size);
		if (p.sha256 && globalThis.crypto && crypto.subtle && (await sha256hex(buf)) !== p.sha256) throw new Error("pieza " + p.name + ": hash distinto");
		return buf;
	}

	async function download(p) {
		for (let intento = 0; ; intento++) {
			try {
				// en un reintento, primero el otro servidor
				const esp = intento % 2 ? ESPEJOS.slice().reverse() : ESPEJOS;
				return await turno(async () => {
					// pedido "con cobertura": el segundo servidor arranca solo si el primero tarda
					const ctls = esp.map(() => new AbortController());
					const total = setTimeout(() => ctls.forEach((c) => c.abort()), 60000);
					try {
						const intentos = [];
						const ganador = await new Promise((resolve, reject) => {
							let fallos = 0, lanzados = 0, timer = null;
							const lanzar = (i) => {
								lanzados++;
								intentos[i] = pedir(esp[i], p, ctls[i]).then(resolve, () => {
									fallos++;
									if (i + 1 < esp.length && lanzados === i + 1) { clearTimeout(timer); lanzar(i + 1); }
									else if (fallos >= lanzados && lanzados === esp.length) reject(new Error("pieza " + p.name + ": ningún servidor respondió"));
								});
							};
							lanzar(0);
							if (esp.length > 1) timer = setTimeout(() => { if (lanzados === 1) lanzar(1); }, ESPERA_MS);
						});
						esp.forEach((b, i) => { if (b !== ganador.base) ctls[i].abort(); });
						const buf = await verificar(p, new Uint8Array(await ganador.resp.arrayBuffer()));
						const k = ganador.base ? new URL(ganador.base).hostname : location.hostname;
						stats.porServidor[k] = (stats.porServidor[k] || 0) + 1;
						return buf;
					} finally { clearTimeout(total); }
				});
			} catch (e) {
				if (intento >= 3) throw e;
				await new Promise((r) => setTimeout(r, 500 * (intento + 1)));
			}
		}
	}

	// Una descarga por pieza; las piezas quedan en memoria un rato por si otro
	// archivo cercano las necesita enseguida.
	const vivas = new Map();
	function getPart(p) {
		let e = vivas.get(p.name);
		if (!e) {
			e = { promise: (async () => {
				const c = await cache();
				if (c) {
					try {
						const hit = await c.match(ckey(p));
						if (hit) {
							const b = new Uint8Array(await hit.arrayBuffer());
							if (b.length === p.size) { stats.desdeCache++; stats.bytesCache += b.length; return b; }
						}
					} catch (err) { /* se descarga */ }
				}
				const buf = await download(p);
				stats.piezas++; stats.bytesRed += buf.length;
				if (c) c.put(ckey(p), new Response(buf, { headers: { "Content-Type": "application/octet-stream" } })).catch(() => {});
				return buf;
			})() };
			vivas.set(p.name, e);
			e.promise.catch(() => vivas.delete(p.name));
		}
		clearTimeout(e.timer);
		e.timer = setTimeout(() => vivas.delete(p.name), 20000);
		return e.promise;
	}

	async function rangeOf(m, start, end) {
		const out = new Uint8Array(end - start + 1);
		const jobs = [];
		for (const p of m.parts) {
			const s = Math.max(start, p.start), e = Math.min(end, p.start + p.size - 1);
			if (s > e) continue;
			jobs.push(getPart(p).then((buf) => out.set(buf.subarray(s - p.start, e - p.start + 1), s - start)));
		}
		await Promise.all(jobs);
		return out;
	}

	// Deja en la caché del navegador las piezas de un tramo, sin guardarlas en memoria:
	// se usa para adelantar la descarga de los peleadores del torneo.
	async function guardar(name, start, end) {
		const m = manifests.get(String(name)), c = await cache();
		if (!m || !c) return 0;
		let bytes = 0;
		for (const p of m.parts) {
			if (p.start > end || p.start + p.size - 1 < start || vivas.has(p.name)) continue;
			if (await c.match(ckey(p))) continue;
			const buf = await download(p);
			await c.put(ckey(p), new Response(buf, { headers: { "Content-Type": "application/octet-stream" } }));
			bytes += buf.length;
		}
		return bytes;
	}

	// Borra de la caché piezas que ya no pertenecen a ningún archivo actual.
	async function prune() {
		try {
			const c = await cache();
			if (!c || manifests.size < 2) return;
			const valid = new Set();
			for (const m of manifests.values()) for (const p of m.parts) valid.add(ckey(p));
			for (const req of await c.keys()) if (!valid.has(new URL(req.url).pathname)) await c.delete(req);
		} catch (e) { /* no crítico */ }
	}

	function headerOf(init, name) {
		const h = init && init.headers;
		if (!h) return null;
		if (typeof h.get === "function") return h.get(name);
		for (const k of Object.keys(h)) if (k.toLowerCase() === name.toLowerCase()) return h[k];
		return null;
	}

	async function mugenFetch(url, init) {
		const m = manifests.get(String(url));
		if (!m) return fetch(url, init);
		const type = m.type || "application/octet-stream";
		const etag = '"' + (m.sha256 || "").slice(0, 16) + '"';
		const range = headerOf(init, "Range");
		const rm = range && /bytes=(\d*)-(\d*)/.exec(range);
		let start = 0, end = m.total - 1;
		if (rm) {
			if (rm[1] === "") start = Math.max(0, m.total - Number(rm[2]));
			else { start = Number(rm[1]); end = rm[2] === "" ? m.total - 1 : Math.min(Number(rm[2]), m.total - 1); }
		}
		const body = await rangeOf(m, start, end);
		if (!rm) return new Response(body, { status: 200, headers: { "Content-Type": type, "Content-Length": String(m.total), "ETag": etag } });
		return new Response(body, { status: 206, headers: {
			"Content-Type": type, "Content-Length": String(body.length), "ETag": etag,
			"Content-Range": "bytes " + start + "-" + end + "/" + m.total,
		} });
	}

	globalThis.__mugenSplit = { load, manifests, stats, guardar };
	globalThis.__mugenFetch = mugenFetch;
})();
