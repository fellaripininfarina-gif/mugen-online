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

	async function boot(argv) {
		const dlProgress = (loaded, total) => {
			if (total > 0) {
				setProgress(loaded / total);
				setStatus("Downloading content… " + fmtMB(loaded) + " / " + fmtMB(total));
			} else {
				setStatus("Downloading content… " + fmtMB(loaded));
			}
		};
		// Lazy mode (default): mount only content.zip's central directory and
		// stream file bodies on demand, so chars/stages/sound download when
		// first played. ?eager=1 forces the old full download (debug/escape
		// hatch); hosts without HTTP Range support fall back to it anyway.
		// MUGEN-ONLINE: content.zip e ikemen.wasm pueden venir partidos (split-fetch.js)
		if (globalThis.__mugenSplit) await globalThis.__mugenSplit.load(["content.zip", "ikemen.wasm"]);
		let mode = "eager";
		if (new URLSearchParams(location.search).get("eager") === "1") {
			setStatus("Downloading content…");
			await mountZip("content.zip", "/ikemen", dlProgress);
			console.log("fs: eager mode forced (?eager=1)");
		} else {
			setStatus("Fetching content index…");
			const res = await mountZipIndex("content.zip", "/ikemen", { onProgress: dlProgress });
			if (res.lazy) {
				mode = "lazy";
				console.log("fs: lazy index mounted, " + res.files + " files");
				// Boot-critical prefixes, prefetched in parallel so boot is
				// not a waterfall of tiny Range requests: data/ and font/
				// (motif, lifebar, fonts), external/ (the engine runs
				// external/script/*.lua at startup), video/ (logo.def plays
				// video/ik_logo.webm as the boot storyboard, see
				// content/data/ikemen1/system.def). chars/, stages/ and
				// sound/ (the 5.7 MB soundfont) stay lazy.
				setStatus("Downloading core data…");
				await prefetchLazy("/ikemen", ["data/", "font/", "external/", "video/"], (done, total) => {
					if (total > 0) {
						setProgress(done / total);
						setStatus("Downloading core data… " + fmtMB(done) + " / " + fmtMB(total));
					}
				});
				const st = globalThis.__fsLazyStats;
				console.log("fs: boot prefetch done, " + st.hydrated + "/" + st.files + " files hydrated (" + fmtMB(st.hydratedBytes) + " of " + fmtMB(st.bytes) + ")");
			} else {
				console.log("fs: host lacks Range support, downloaded full bundle");
			}
		}
		setProgress(1);

		// User-supplied game overlay (loader.js): mounts a zip stored in
		// IndexedDB over /ikemen. Catches its own errors; never blocks boot.
		if (window.__ikemenLoader) {
			await window.__ikemenLoader.applyStoredOverlay(setStatus, setProgress);
		}

		globalThis.process.chdir("/ikemen");

		setStatus("Loading engine… (" + (mode === "lazy" ? "streaming content on demand" : "full bundle downloaded") + ")");
		const go = new Go();
		go.argv = ["ikemen"].concat(argv || [], globalThis.__mugenTeclas ? globalThis.__mugenTeclas.argv() : []); // + teclas del jugador (teclas.js) // MUGEN-ONLINE: argumentos desde el lobby
		let result;
		try {
			result = await WebAssembly.instantiateStreaming((globalThis.__mugenFetch || fetch)("ikemen.wasm"), go.importObject);
		} catch (e) {
			// Fallback for servers without application/wasm MIME.
			const resp = await (globalThis.__mugenFetch || fetch)("ikemen.wasm");
			if (!resp.ok) throw new Error("ikemen.wasm: HTTP " + resp.status);
			result = await WebAssembly.instantiate(await resp.arrayBuffer(), go.importObject);
		}

		overlay.classList.add("hidden");
		showControlsHint();
		let exitCode = 0;
		go.exit = (code) => { exitCode = code; };
		await go.run(result.instance); // resolves on normal exit, throws on panic/trap
		const msg = "Engine exited with code " + exitCode;
		window.__ikemenBootLog.push(msg);
		// MUGEN-ONLINE: el lobby decide qué hacer al terminar (volver a la sala)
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
		boot(argv).catch((err) => {
			const detail = (err && err.stack) ? err.stack : String(err);
			window.__ikemenBootLog.push("BOOT-ERROR: " + detail);
			console.error(err);
			showError(detail + "\n\nLast output:\n" + window.__ikemenBootLog.slice(-20).join("\n"));
		});
		return true;
	};
	// MUGEN-ONLINE: ?directo arranca el motor en su menú; ?partida=GojoShinjuku,GojoShinjuku[,…] arranca
	// una pelea local contra la IA (2 nombres = 1vs1, 4 = 2vs2 simul). Útil para diagnóstico.
	const qs = new URLSearchParams(location.search);
	if (qs.has("partida")) {
		const c = qs.get("partida").split(",").filter(Boolean);
		const ai = qs.get("ai") || "4";
		const argv = ["-p1", c[0] || "GojoShinjuku", "-p2", c[1] || "GojoShinjuku", "-p2.ai", ai];
		if (c.length >= 4) argv.push("-p3", c[2], "-p4", c[3], "-p3.ai", ai, "-p4.ai", ai, "-tmode1", "1", "-tmode2", "1");
		if (qs.get("s")) argv.push("-s", qs.get("s"));
		if (qs.get("ai1")) argv.push("-p1.ai", qs.get("ai1"));
		// Pruebas locales: &tiers=S,5[,..] fuerza el tier de cada jugador. El motor solo lo
		// acepta en partidas locales; en el online manda siempre data/tiers.json.
		(qs.get("tiers") || "").split(",").forEach((t, i) => { if (t && i < 4) argv.push("-tier" + (i + 1), t); });
		for (let i = 1; i <= 4; i++) if (qs.get("formas" + i)) argv.push("-formas" + i, qs.get("formas" + i));
		for (let i = 1; i <= 4; i++) if (qs.get("vida" + i)) argv.push("-p" + i + ".life", qs.get("vida" + i));
		window.__mugenStartEngine(argv);
	} else if (qs.has("directo")) window.__mugenStartEngine([]);
})();

// Transient controls hint shown once the engine takes over; any keypress or
// 10 seconds dismisses it. Suppressed on touch devices (they get the overlay
// gamepad instead).
function showControlsHint() {
	if (window.matchMedia && window.matchMedia("(pointer: coarse)").matches) return;
	const el = document.createElement("div");
	el.textContent = "Enter = confirm/start · Arrows = move · Z X C / A S D = attack · Esc = back · F8 = load game";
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
