package main

// MUGEN-ONLINE: momento del recolector de memoria en la web.
//
// En WebAssembly Go corre en un solo hilo y el recolector marca toda la memoria viva de
// una vez cuando el hilo queda libre: no puede devolverle el control al navegador a
// tiempo para el próximo fotograma, así que cada pasada congelaba 2-3 fotogramas
// (~50 ms en una PC rápida, bastante más en una lenta), cada ~15 s en plena pelea.
// Para que no pase en medio del combate:
//   - al empezar cada round (pantalla de transición) se hace una pasada completa;
//   - durante la pelea se le da más margen: la próxima pasada llega después de
//     ~384 MB de basura nueva (más de lo que suele durar un round), calculado sobre la
//     memoria viva real (GOGC entre 100 y 300). Sin tope fijo de memoria: con un tope,
//     si la memoria viva queda cerca, el recolector corre sin parar y todo se frena;
//   - al terminar la partida se vuelve al valor normal (menús y cargas).
// Fuera de la web no cambia nada.

import (
	"runtime"
	"runtime/debug"
)

// En PC con poca memoria (la web avisa con window.__mugenMemBaja, ver gc_lowmem_js.go) el margen es mucho menor:
// se pagan más pasadas del recolector (algún tirón) a cambio de no quedarse sin memoria y cerrarse el juego.
var gcFightHeadroom uint64 = 384 << 20
var gcMinPct = 100

func gcRoundStart() {
	if runtime.GOOS != "js" {
		return
	}
	runtime.GC()
	var ms runtime.MemStats
	runtime.ReadMemStats(&ms)
	pct := 100
	if ms.HeapAlloc > 0 {
		pct = int(gcFightHeadroom * 100 / ms.HeapAlloc)
	}
	if pct < gcMinPct {
		pct = gcMinPct
	}
	if pct > 300 {
		pct = 300
	}
	debug.SetGCPercent(pct)
}

func gcMatchEnd() {
	if runtime.GOOS != "js" {
		return
	}
	debug.SetGCPercent(100)
}
