// main.js -- boot sequence: mount content.zip into the in-memory fs (lazily
// via its central directory when the host supports Range requests, else in
// full), prefetch the boot-critical prefixes, chdir, then instantiate and
// run ikemen.wasm.
"use strict";

// MUGEN-ONLINE: temporizador en un Worker para marcar el ritmo cuando la pestaña está
// oculta durante una pelea online (ver SwapBuffers en engine/src/system_js.go).
window.__mugenHiddenTick = (() => {
	let worker = null, cb = null;
	return (fn, ms) => {
		if (!worker) {
			try {
				worker = new Worker(URL.createObjectURL(new Blob(["let t;onmessage=(e)=>{clearTimeout(t);t=setTimeout(()=>postMessage(0),e.data)}"], { type: "text/javascript" })));
				worker.onmessage = () => { const c = cb; cb = null; if (c) c(); };
			} catch (e) { setTimeout(fn, ms); return; }
		}
		cb = fn;
		worker.postMessage(ms);
	};
})();

// Captures every stdout/stderr line emitted through fs-shim (see emitLine),
// used by test automation and for surfacing panics.
window.__ikemenBootLog = [];

(() => {
	const overlay = document.getElementById("overlay");
	const bar = document.getElementById("progress-bar");
	const status = document.getElementById("status");
	const errorBox = document.getElementById("error");

	function setStatus(text) { status.textContent = text; }
	function setProgress(frac) { bar.style.width = Math.round(frac * 100) + "%"; }
	function showError(text) {
		overlay.classList.remove("hidden");
		errorBox.style.display = "block";
		errorBox.textContent = text;
		setStatus("Failed to start");
	}

	function fmtMB(n) { return (n / (1024 * 1024)).toFixed(1) + " MB"; }

	// MUGEN-ONLINE: preparación reutilizable. El lobby llama a __mugenPreload mientras
	// los jugadores están en la sala, así que al arrancar la pelea el índice, los datos
	// base, el motor compilado y los personajes elegidos ya suelen estar listos.
	let progressSink = null; // boot() muestra el progreso de lo que falte
	// Avance real de la precarga (0..1 por etapa) para la barra de carga del lobby.
	const PS = { index: 0, core: 0, wasm: 0, paths: 0 };
	const pathProg = new Map();
	const report = (label, key) => (done, total) => {
		if (key && total > 0) PS[key] = Math.max(PS[key], Math.min(0.99, done / total));
		if (progressSink) progressSink(label, done, total);
	};
	let pIndex = null, pCore = null, pWasm = null, lazyMode = false;
	const pChars = new Map();
	function ensureIndex() {
		if (!pIndex) pIndex = (async () => {
			const fin = () => { PS.index = 1; };
			if (globalThis.__mugenSplit) await globalThis.__mugenSplit.load(["content.zip", "ikemen.wasm"]);
			if (new URLSearchParams(location.search).get("eager") === "1") {
				await mountZip("content.zip", "/ikemen", report("Downloading content…"));
				console.log("fs: eager mode forced (?eager=1)");
				fin();
				return;
			}
			const res = await mountZipIndex("content.zip", "/ikemen", { onProgress: report("Downloading content…", "index") });
			lazyMode = !!res.lazy;
			console.log(res.lazy ? "fs: lazy index mounted, " + res.files + " files" : "fs: host lacks Range support, downloaded full bundle");
			fin();
		})();
		return pIndex;
	}
	// data/ y font/ (motif, lifebar, fuentes), external/ (scripts lua del arranque),
	// video/ (logo). chars/, stages/ y sound/ quedan a demanda o se precargan aparte.
	function ensureCore() {
		if (!pCore) pCore = ensureIndex().then(() => lazyMode ? prefetchLazy("/ikemen", ["data/", "font/", "external/", "video/"], report("Downloading core data…", "core")) : null).then((v) => { PS.core = 1; return v; });
		return pCore;
	}
	// Archivos de un personaje (y del escenario), en paralelo y guardados en caché.
	function ensurePaths(prefixes) {
		return ensureIndex().then(() => Promise.all(prefixes.filter(Boolean).map((p) => {
			const k = p.toLowerCase();
			if (!pChars.has(k)) pChars.set(k, (lazyMode ? prefetchLazy("/ikemen", [k], (d, t) => { pathProg.set(k, [d, t]); report("Downloading fighters…")(d, t); }) : Promise.resolve()).then((v) => { pathProg.set(k, [1, 1]); return v; }).catch((e) => { pChars.delete(k); pathProg.delete(k); throw e; }));
			return pChars.get(k);
		})));
	}
	// Motor: sus piezas quedan guardadas en la caché del navegador (split-fetch.js);
	// se compila una sola vez, mientras se descarga el resto.
	async function wasmBytesResponse() {
		await ensureIndex();
		if (globalThis.caches) caches.delete("mugen-motor-v1").catch(() => {}); // caché de una versión anterior
		const m = globalThis.__mugenSplit && globalThis.__mugenSplit.manifests.get("ikemen.wasm");
		const resp = await (globalThis.__mugenFetch || fetch)("ikemen.wasm", m ? { headers: { Range: "bytes=0-" } } : undefined);
		if (!resp.ok) throw new Error("ikemen.wasm: HTTP " + resp.status);
		return new Response(await resp.arrayBuffer(), { headers: { "Content-Type": "application/wasm" } });
	}
	function ensureWasm() {
		if (!pWasm) pWasm = (async () => {
			const resp = await wasmBytesResponse();
			try { return await WebAssembly.compileStreaming(resp.clone()); }
			catch (e) { return await WebAssembly.compile(await resp.arrayBuffer()); }
		})().then((m) => { PS.wasm = 1; return m; });
		pWasm.catch(() => { pWasm = null; });
		return pWasm;
	}
	// Personajes + escenario (.def/.sff) + su música (sound/<mismo nombre>.ogg)
	const charPrefixes = (chars, stage) => (chars || []).filter(Boolean).map((c) => "chars/" + String(c).replace(/^chars\//i, "").replace(/\/.*$/, "") + "/")
		.concat(stage ? [String(stage).replace(/\.def$/i, ""), "sound/" + String(stage).replace(/\.def$/i, "").replace(/^.*\//, "")] : []);
	let wanted = [];
	window.__mugenPreload = (opts) => {
		opts = opts || {};
		const swallow = (p) => p.then(() => true, (e) => { console.warn("precarga:", e); return false; });
		const jobs = [swallow(ensureCore()), swallow(ensureWasm())];
		if ((opts.chars && opts.chars.length) || opts.stage) {
			wanted = charPrefixes(opts.chars, opts.stage).filter(Boolean).map((p) => p.toLowerCase());
			jobs.push(swallow(ensurePaths(wanted)));
		}
		return Promise.all(jobs).then((r) => r.every(Boolean));
	};
	// Adelanta la descarga (solo a la caché) de todos los que quedan en el torneo, así al entrar
	// a cada pelea no hay que esperar la red. Las listas nuevas se hacen después de la anterior.
	let colaAdelanto = Promise.resolve();
	window.__mugenPrecache = (chars, stages) => {
		if (navigator.connection && navigator.connection.saveData) return colaAdelanto;
		const prefijos = charPrefixes(chars).concat(...(stages || []).map((s) => charPrefixes([], s)));
		colaAdelanto = colaAdelanto.then(() => ensureIndex()).then(() => (lazyMode ? precacheLazy("/ikemen", prefijos) : 0))
			.then((n) => { if (n) console.log("adelanto: " + fmtMB(n) + " guardados para las próximas peleas"); })
			.catch((e) => console.warn("adelanto:", e));
		return colaAdelanto;
	};
	// Estado para la barra de carga: porcentaje total y etapa actual (pesos según el tamaño típico).
	window.__mugenPreloadStatus = () => {
		let d = 0, t = 0;
		for (const k of wanted) { const v = pathProg.get(k); if (v) { d += v[0]; t += v[1]; } }
		const paths = wanted.length && wanted.every((k) => pathProg.has(k) && pathProg.get(k)[0] >= pathProg.get(k)[1]) ? 1 : (t > 0 ? Math.min(0.99, d / t) : 0);
		const ws = { index: 0.05, core: 0.2, wasm: 0.4, paths: 0.35 };
		const v = { index: PS.index, core: PS.core, wasm: PS.wasm, paths };
		let pct = 0;
		for (const k in ws) pct += ws[k] * v[k];
		const step = v.index < 1 ? "Preparando los archivos del juego" : v.wasm < 1 ? "Descargando el motor de juego" : v.core < 1 ? "Descargando datos base" : paths < 1 ? "Descargando el mapa y los personajes" : "Todo descargado";
		return { pct: Math.min(1, pct), step, done: pct >= 0.999 };
	};

	async function boot(argv) {
		progressSink = (label, done, total) => {
			if (total > 0) { setProgress(done / total); setStatus(label + " " + fmtMB(done) + " / " + fmtMB(total)); }
			else setStatus(label + " " + fmtMB(done));
		};
		// Personajes y escenario de la pelea, tomados de los argumentos del motor.
		const a = argv || [], chars = [];
		let stage = null;
		for (let i = 0; i < a.length - 1; i++) {
			if (/^-p[1-8]$/.test(a[i])) chars.push(a[i + 1]);
			if (a[i] === "-s") stage = a[i + 1];
		}
		setStatus("Fetching content index…");
		const wasmP = ensureWasm(); // compila mientras se descargan los datos
		await ensureIndex();
		setStatus("Downloading core data…");
		await Promise.all([ensureCore(), ensurePaths(charPrefixes(chars, stage))]);
		const st = globalThis.__fsLazyStats;
		const sp = (globalThis.__mugenSplit && globalThis.__mugenSplit.stats) || {};
		if (st) console.log("fs: boot prefetch done, " + st.hydrated + "/" + st.files + " files hydrated (" + fmtMB(st.hydratedBytes) + " of " + fmtMB(st.bytes) + "), piezas descargadas: " + (sp.piezas || 0) + " (" + fmtMB(sp.bytesRed || 0) + "), desde la caché del navegador: " + (sp.desdeCache || 0) + " (" + fmtMB(sp.bytesCache || 0) + ")");
		const mode = lazyMode ? "lazy" : "eager";
		setProgress(1);

		// User-supplied game overlay (loader.js): mounts a zip stored in
		// IndexedDB over /ikemen. Catches its own errors; never blocks boot.
		if (window.__ikemenLoader) {
			await window.__ikemenLoader.applyStoredOverlay(setStatus, setProgress);
		}

		globalThis.process.chdir("/ikemen");

		setStatus("Loading engine… (" + (mode === "lazy" ? "streaming content on demand" : "full bundle downloaded") + ")");
		// PC con poca memoria (3-4 GB o menos, o Windows 7/8): el motor usa menos margen de memoria (engine/src/gc_lowmem_js.go).
		window.__mugenMemBaja = (navigator.deviceMemory && navigator.deviceMemory <= 4) || /Windows NT 6\.[0-3]/.test(navigator.userAgent) || /[?&]memoriabaja=1/.test(location.search);
		const go = new Go();
		go.argv = ["ikemen"].concat(argv || [], globalThis.__mugenTeclas ? globalThis.__mugenTeclas.argv() : []); // + teclas del jugador (teclas.js) // MUGEN-ONLINE: argumentos desde el lobby
		const result = { instance: await WebAssembly.instantiate(await wasmP, go.importObject) };
		progressSink = null;

		// El motor carga personajes y mapa de forma sincrónica (varios segundos) y no puede
		// avisar su avance: se deja la barra visible, en movimiento, hasta que dibuja el primer
		// cuadro de la pelea (__ikemenFPS). Si por algo no llegara, se retira a los 45 s.
		setStatus("Cargando los personajes y el mapa…");
		bar.classList.add("espera");
		const t0 = Date.now();
		const esperaIv = setInterval(() => {
			if (typeof window.__ikemenFPS === "number" || Date.now() - t0 > 45000) {
				clearInterval(esperaIv);
				overlay.classList.add("hidden");
				bar.classList.remove("espera");
				window.__mugenEnPelea = true; // pausa.js: Esc abre los controles
				showControlsHint();
			}
		}, 100);
		// que se pinte la barra antes de que el motor ocupe la página
		await new Promise((r) => { requestAnimationFrame(() => setTimeout(r, 30)); setTimeout(r, 150); });
		let exitCode = 0;
		go.exit = (code) => { exitCode = code; };
		try { await go.run(result.instance); } // resolves on normal exit, throws on panic/trap
		finally { clearInterval(esperaIv); bar.classList.remove("espera"); window.__mugenEnPelea = false; if (window.__mugenPausaCerrar) window.__mugenPausaCerrar(); }
		const msg = "Engine exited with code " + exitCode;
		window.__ikemenBootLog.push(msg);
		// MUGEN-ONLINE: el lobby decide qué hacer al terminar (volver a la sala)
		// Si el motor se cerró por un error (por ejemplo, se quedó sin memoria en una PC chica), se guarda el motivo
		// para mostrarlo al volver al menú en vez de volver sin explicación.
		if (exitCode !== 0) { try { sessionStorage.setItem("mugen-motor-error", JSON.stringify({ code: exitCode, log: window.__ikemenBootLog.slice(-6).join(" | ").slice(0, 400) })); } catch { /* */ } }
		if (window.__mugenOnEngineExit) { window.__mugenOnEngineExit(exitCode); return; }
		if (exitCode !== 0) showError(msg + "\n\nLast output:\n" + window.__ikemenBootLog.slice(-20).join("\n"));
		else setStatus(msg);
	}

	// Autoplay policy: resume WebAudio on the first user gesture. The Go side
	// (audio_js.go) registers window.__ikemenResumeAudio once audio is up.
	const resumeAudio = () => { if (window.__ikemenResumeAudio) window.__ikemenResumeAudio(); };
	window.addEventListener("pointerdown", resumeAudio);
	window.addEventListener("keydown", resumeAudio);

	// Build stamp (written by build/wasm.sh at package time): shown in the
	// footer; loader.js "Check for updates" compares it against a fresh fetch.
	fetch("version.txt").then((r) => (r.ok ? r.text() : null)).then((t) => {
		if (!t) return;
		window.__ikemenBuild = t.trim();
		const credit = document.getElementById("credit");
		if (credit) credit.append(" · build " + window.__ikemenBuild);
	}).catch(() => { /* stamp is optional (absent on bare static hosts) */ });

	// MUGEN-ONLINE: el motor ya no arranca solo; el lobby (lobby/lobby.js) llama a
	// window.__mugenStartEngine(argv) cuando el jugador elige jugar. Sólo una vez por
	// página: el runtime de Go no se puede reiniciar sin recargar.
	let started = false;
	window.__mugenStartEngine = (argv) => {
		if (started) return false;
		started = true;
		// nada de la página por encima del canvas mientras se juega (el compositor lo paga)
		const lr = document.getElementById("lobby-root");
		if (lr) { lr.innerHTML = ""; lr.classList.add("gone"); lr.style.display = "none"; }
		overlay.classList.remove("hidden");
		if (window.__mugenAudio) window.__mugenAudio.enFight();
		boot(argv).catch((err) => {
			const detail = (err && err.stack) ? err.stack : String(err);
			window.__ikemenBootLog.push("BOOT-ERROR: " + detail);
			console.error(err);
			showError(detail + "\n\nLast output:\n" + window.__ikemenBootLog.slice(-20).join("\n"));
		});
		return true;
	};
	// MUGEN-ONLINE: el modo local (JUGAR) ya no existe para los jugadores. Solo para
	// diagnóstico y pruebas automáticas: ?perf=1&partida=GojoShinjuku,GojoShinjuku[,…]
	// arranca una pelea IA contra IA (2 nombres = 1vs1, 4 = 2vs2 simul).
	const qs = new URLSearchParams(location.search);
	if (qs.has("partida") && qs.has("perf")) {
		const c = qs.get("partida").split(",").filter(Boolean);
		const ai = qs.get("ai") || "4";
		const argv = ["-p1", c[0] || "GojoShinjuku", "-p2", c[1] || "GojoShinjuku", "-p2.ai", ai];
		if (c.length >= 4) argv.push("-p3", c[2], "-p4", c[3], "-p3.ai", ai, "-p4.ai", ai, "-tmode1", "1", "-tmode2", "1");
		if (qs.get("s")) argv.push("-s", qs.get("s"));
		if (qs.get("coophist")) argv.push("-coophist", "1"); // pruebas: poder propio y el equipo sigue si cae uno
		if (qs.get("ai1")) argv.push("-p1.ai", qs.get("ai1"));
		// Pruebas locales: &tiers=S,5[,..] fuerza el tier de cada jugador. El motor solo lo
		// acepta en partidas locales; en el online manda siempre data/tiers.json.
		(qs.get("tiers") || "").split(",").forEach((t, i) => { if (t && i < 4) argv.push("-tier" + (i + 1), t); });
		for (let i = 1; i <= 4; i++) if (qs.get("formas" + i)) argv.push("-formas" + i, qs.get("formas" + i));
		for (let i = 1; i <= 4; i++) if (qs.get("vida" + i)) argv.push("-p" + i + ".life", qs.get("vida" + i));
		window.__mugenStartEngine(argv);
	}
})();

// Transient controls hint shown once the engine takes over; any keypress or
// 10 seconds dismisses it. Suppressed on touch devices (they get the overlay
// gamepad instead).
function showControlsHint() {
	if (window.matchMedia && window.matchMedia("(pointer: coarse)").matches) return;
	const el = document.createElement("div");
	el.textContent = "Enter = confirm/start · Arrows = move · Z X C / A S D = attack · Esc = controles · F8 = load game";
	el.style.cssText = "position:fixed;left:50%;bottom:2.2rem;transform:translateX(-50%);" +
		"background:rgba(10,10,14,.85);color:#ddd;padding:.55em 1.1em;border-radius:2em;" +
		"font:14px/1.4 system-ui,sans-serif;z-index:40;pointer-events:none;transition:opacity .6s;white-space:nowrap";
	document.body.appendChild(el);
	const bye = () => {
		el.style.opacity = "0";
		setTimeout(() => el.remove(), 700);
		window.removeEventListener("keydown", bye);
	};
	window.addEventListener("keydown", bye);
	setTimeout(bye, 10000);
}
