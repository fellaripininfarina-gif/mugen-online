package main

// MUGEN-ONLINE: momento del recolector de memoria en la web.
//
// En WebAssembly Go corre en un solo hilo y el recolector marca toda la memoria viva de
// una vez cuando el hilo queda libre: no puede devolverle el control al navegador a
// tiempo para el próximo fotograma, así que cada pasada congelaba 2-3 fotogramas
// (~50 ms en una PC rápida, bastante más en una lenta), cada ~15 s en plena pelea.
// Para que no pase en medio del combate:
//   - al empezar cada round (pantalla de transición) se hace una pasada completa;
//   - durante la pelea se le da más margen (GOGC 300: con ~125 MB vivos la próxima
//     pasada llega después de ~370 MB de basura nueva, más de lo que suele durar un
//     round), con un tope de memoria total (800 MiB, lo que ya usaba antes como pico);
//   - al terminar la partida se vuelve al valor normal (menús y cargas).
// Fuera de la web no cambia nada.

import (
	"runtime"
	"runtime/debug"
)

const (
	gcFightPercent = 300
	gcMemLimit     = 800 << 20 // 800 MiB: si se acerca, el recolector pasa igual (no más que antes)
)

func gcRoundStart() {
	if runtime.GOOS != "js" {
		return
	}
	runtime.GC()
	debug.SetMemoryLimit(gcMemLimit)
	debug.SetGCPercent(gcFightPercent)
}

func gcMatchEnd() {
	if runtime.GOOS != "js" {
		return
	}
	debug.SetGCPercent(100)
}
