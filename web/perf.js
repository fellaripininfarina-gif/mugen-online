// MUGEN-ONLINE: panel de diagnóstico de rendimiento (sólo con ?perf=1 en la URL).
// Cuenta llamadas WebGL, subidas de texturas, intervalos de requestAnimationFrame,
// tareas largas del hilo principal y memoria; junta los datos que publica el motor
// (window.__mugenPerfGo) y los muestra en pantalla y en window.__mugenPerf.
(() => {
	"use strict";
	if (!new URLSearchParams(location.search).has("perf")) return;
	window.__mugenPerfOn = true;
	const C = { gl: 0, draws: 0, texUploads: 0, texBytes: 0, bufUploads: 0, longTasks: 0, longTaskMs: 0, rafN: 0, rafMax: 0, rafSum: 0 };
	const P = window.WebGL2RenderingContext && WebGL2RenderingContext.prototype;
	if (P) {
		for (const k of Object.getOwnPropertyNames(P)) {
			const d = Object.getOwnPropertyDescriptor(P, k);
			if (!d || typeof d.value !== "function" || k === "constructor") continue;
			const f = d.value;
			const isDraw = /^draw/.test(k), isTex = /^tex(Sub)?Image/.test(k), isBuf = /^buffer(Sub)?Data$/.test(k);
			P[k] = function (...a) {
				C.gl++;
				if (isDraw) C.draws++;
				else if (isTex) { C.texUploads++; const last = a[a.length - 1]; if (last && last.byteLength) C.texBytes += last.byteLength; }
				else if (isBuf) C.bufUploads++;
				return f.apply(this, a);
			};
		}
	}
	try {
		new PerformanceObserver((l) => { for (const e of l.getEntries()) { C.longTasks++; C.longTaskMs += e.duration; } }).observe({ type: "longtask", buffered: false });
	} catch { /* no soportado */ }
	let lastRaf = 0;
	const raf = (t) => { if (lastRaf) { const d = t - lastRaf; C.rafN++; C.rafSum += d; if (d > C.rafMax) C.rafMax = d; } lastRaf = t; requestAnimationFrame(raf); };
	requestAnimationFrame(raf);

	const box = document.createElement("pre");
	box.id = "mugen-perf";
	box.style.cssText = "position:fixed;left:6px;top:6px;z-index:99;margin:0;padding:6px 8px;background:rgba(0,0,0,.72);color:#9f9;font:11px/1.35 ui-monospace,monospace;pointer-events:none;white-space:pre";
	document.addEventListener("DOMContentLoaded", () => document.body.appendChild(box));
	window.__mugenPerfHistory = [];
	// Perfil de CPU en el navegador real (requiere el encabezado Document-Policy:
	// js-profiling, ver web/_headers): __mugenPerfil(segundos) devuelve las funciones con
	// más tiempo propio (motor WebAssembly y JavaScript).
	window.__mugenPerfil = async (seg = 10) => {
		if (typeof Profiler === "undefined") return "Perfil no disponible (falta Document-Policy: js-profiling)";
		const pr = new Profiler({ sampleInterval: 1, maxBufferSize: 200000 });
		await new Promise((r) => setTimeout(r, seg * 1000));
		const tr = await pr.stop();
		const cuenta = new Map();
		for (const s of tr.samples) {
			const k = s.stackId == null ? "(ocioso)" : (() => { const f = tr.frames[tr.stacks[s.stackId].frameId]; return f.name || ("(anónima) " + (tr.resources[f.resourceId] || "").split("/").pop() + ":" + f.line); })();
			cuenta.set(k, (cuenta.get(k) || 0) + 1);
		}
		const tot = tr.samples.length;
		return { muestras: tot, top: [...cuenta].sort((a, b) => b[1] - a[1]).slice(0, 50).map(([k, c]) => `${(100 * c / tot).toFixed(1)}% ${k}`) };
	};
	let lastT = performance.now();
	setInterval(() => {
		const now = performance.now(), sec = (now - lastT) / 1000; lastT = now;
		const g = window.__mugenPerfGo || {};
		const frames = Math.max(1, g.fps ? Math.round(g.fps * sec) : C.rafN);
		const mem = performance.memory ? performance.memory.usedJSHeapSize / 1048576 : null;
		const net = window.__mugenNetState && window.__mugenNetState.np ? window.__mugenNetState.np.stats : null;
		const s = {
			t: Math.round(now / 1000),
			fps: +(g.fps || 0).toFixed(1), ticksPerSec: +(g.ticksPerSec || 0).toFixed(1), skipsPerSec: +(g.skipsPerSec || 0).toFixed(1),
			workMs: +(g.workMs || 0).toFixed(2), maxFrameMs: +(g.maxFrameMs || 0).toFixed(1), rafWaitMs: +(g.rafWaitMs || 0).toFixed(2), sleepMs: +(g.sleepMs || 0).toFixed(2),
			browserRafHz: +(C.rafN / sec).toFixed(1), rafAvgMs: +(C.rafSum / Math.max(1, C.rafN)).toFixed(2), rafMaxMs: +C.rafMax.toFixed(1),
			glCallsPerFrame: Math.round(C.gl / frames), drawsPerFrame: +(C.draws / frames).toFixed(1),
			texUploadsPerSec: +(C.texUploads / sec).toFixed(1), texKBPerSec: Math.round(C.texBytes / 1024 / sec), bufUploadsPerFrame: +(C.bufUploads / frames).toFixed(1),
			longTasksPerSec: +(C.longTasks / sec).toFixed(1), longTaskMs: Math.round(C.longTaskMs),
			goHeapMB: +(g.goHeapMB || 0).toFixed(1), gcPerSec: +(g.gcPerSec || 0).toFixed(2), gcPauseMs: +(g.gcPauseMs || 0).toFixed(2),
			jsHeapMB: mem != null ? +mem.toFixed(1) : null, rttMs: net ? net.rtt : null,
			logicaMs: +(g.logicaMs || 0).toFixed(2), dibujoMs: +(g.dibujoMs || 0).toFixed(2), glMs: +(g.glMs || 0).toFixed(2), maxDesglose: g.maxFrameDesglose || "",
			spritesPendientes: g.spritesPendientes ?? null, spritesUsoMaxMs: g.spritesUsoMaxMs ?? null,
			mt: g.matchTime ?? null, rt: g.curRoundTime ?? null,
			netWaitsPerSec: g.netWaitsPerSec ?? null, netDelayFrames: g.netDelay ?? null, netAhead: g.netAhead ?? null,
		};
		for (const k in C) C[k] = 0;
		window.__mugenPerf = s;
		window.__mugenPerfHistory.push(s);
		if (window.__mugenPerfHistory.length > 600) window.__mugenPerfHistory.shift();
		box.textContent = `FPS ${s.fps}  lógica ${s.ticksPerSec}/s (60 = velocidad real)  salteados ${s.skipsPerSec}/s
trabajo ${s.workMs} ms/fotograma (máx ${s.maxFrameMs})  espera rAF ${s.rafWaitMs} ms  dormido ${s.sleepMs} ms
rAF navegador ${s.browserRafHz} Hz (máx ${s.rafMaxMs} ms)  WebGL ${s.glCallsPerFrame} llamadas, ${s.drawsPerFrame} draws/fotograma
texturas ${s.texUploadsPerSec}/s (${s.texKBPerSec} KB/s)  tareas largas ${s.longTasksPerSec}/s
lógica ${s.logicaMs} ms  dibujo ${s.dibujoMs} ms  WebGL ${s.glMs} ms  (peor: ${s.maxDesglose})
Go ${s.goHeapMB} MB, GC ${s.gcPerSec}/s (${s.gcPauseMs} ms)  JS ${s.jsHeapMB ?? "?"} MB${s.rttMs != null ? `  RTT ${s.rttMs} ms` : ""}${s.netWaitsPerSec ? `\nonline: esperas ${s.netWaitsPerSec}/s  retardo ${s.netDelayFrames} fot.  adelanto rival ${s.netAhead}` : ""}`;
	}, 1000);
})();
