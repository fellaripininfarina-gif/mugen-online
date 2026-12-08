// MUGEN-ONLINE: archivos partidos. Cloudflare Pages no acepta archivos de más de
// 25 MiB, así que build/wasm.sh corta content.zip e ikemen.wasm en piezas
// (<nombre>.000, .001, …) y escribe <nombre>.parts.json. __mugenFetch(url, init)
// se comporta como fetch() sobre el archivo entero: respeta "Range: bytes=a-b" y
// "bytes=-n" (responde 206 con Content-Range) y sin Range devuelve el archivo
// completo como stream. Si no hay manifiesto, es un fetch() normal.
(function () {
	"use strict";
	const manifests = new Map();

	async function load(names) {
		await Promise.all(names.map(async (name) => {
			try {
				const r = await fetch(name + ".parts.json", { cache: "no-cache" });
				if (!r.ok) return;
				const m = await r.json();
				let off = 0;
				m.parts = m.parts.map((p) => { const q = { name: p.name, size: p.size, start: off }; off += p.size; return q; });
				m.total = off;
				manifests.set(name, m);
			} catch (e) { /* sin manifiesto: archivo entero */ }
		}));
	}

	// Pedidos simultáneos limitados: Chrome encola los pedidos al mismo archivo detrás
	// de su caché HTTP (cache lock, ~20 s cada uno), así que además se piden con
	// cache: "no-store"; la persistencia la hace fs-shim/main.js con la Cache API.
	const MAX_ACTIVOS = 6;
	let activos = 0;
	const cola = [];
	async function turno(fn) {
		if (activos >= MAX_ACTIVOS) await new Promise((r) => cola.push(r));
		activos++;
		try { return await fn(); } finally { activos--; const n = cola.shift(); if (n) n(); }
	}

	async function fetchPart(p, a, b, init) {
		// a..b relativos a la pieza (inclusive)
		const whole = a === 0 && b === p.size - 1;
		const headers = whole ? {} : { Range: "bytes=" + a + "-" + b };
		for (let intento = 0; ; intento++) {
			try {
				return await turno(async () => {
					const ctl = new AbortController();
					const t = setTimeout(() => ctl.abort(), 120000); // un pedido colgado no traba la carga
					try {
						const resp = await fetch(p.name, { headers, cache: "no-store", signal: ctl.signal });
						if (!resp.ok) throw new Error("fetch " + p.name + ": HTTP " + resp.status);
						const buf = new Uint8Array(await resp.arrayBuffer());
						if (whole || resp.status === 206) return buf;
						return buf.subarray(a, b + 1); // el host ignoró Range
					} finally { clearTimeout(t); }
				});
			} catch (e) {
				if (intento >= 2) throw e;
			}
		}
	}

	async function rangeOf(m, start, end, init) {
		const out = new Uint8Array(end - start + 1);
		const jobs = [];
		for (const p of m.parts) {
			const s = Math.max(start, p.start), e = Math.min(end, p.start + p.size - 1);
			if (s > e) continue;
			jobs.push(fetchPart(p, s - p.start, e - p.start, init).then((buf) => out.set(buf, s - start)));
		}
		await Promise.all(jobs);
		return out;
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
		if (rm) {
			let start, end;
			if (rm[1] === "") { start = Math.max(0, m.total - Number(rm[2])); end = m.total - 1; }
			else { start = Number(rm[1]); end = rm[2] === "" ? m.total - 1 : Math.min(Number(rm[2]), m.total - 1); }
			const body = await rangeOf(m, start, end, init);
			return new Response(body, { status: 206, headers: {
				"Content-Type": type, "Content-Length": String(body.length), "ETag": etag,
				"Content-Range": "bytes " + start + "-" + end + "/" + m.total,
			} });
		}
		let i = 0;
		const stream = new ReadableStream({
			async pull(ctrl) {
				if (i >= m.parts.length) { ctrl.close(); return; }
				const p = m.parts[i++];
				const r = await fetch(p.name, { cache: "no-store" });
				if (!r.ok) { ctrl.error(new Error("fetch " + p.name + ": HTTP " + r.status)); return; }
				const reader = r.body.getReader();
				for (;;) { const { done, value } = await reader.read(); if (done) break; ctrl.enqueue(value); }
			},
		});
		return new Response(stream, { status: 200, headers: { "Content-Type": type, "Content-Length": String(m.total), "ETag": etag } });
	}

	globalThis.__mugenSplit = { load, manifests };
	globalThis.__mugenFetch = mugenFetch;
})();
