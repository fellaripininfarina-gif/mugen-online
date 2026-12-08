//go:build js

package main

// MUGEN-ONLINE: medición de rendimiento en el navegador. Cada segundo publica
// window.__mugenPerfGo con: fotogramas dibujados, pasos de lógica (60 = velocidad
// correcta), tiempo de trabajo por fotograma (lógica + dibujo), espera a
// requestAnimationFrame, tiempo dormido por el limitador, fotogramas salteados,
// memoria del runtime de Go y pausas del recolector.

import (
	"encoding/json"
	"runtime"
	"syscall/js"
	"time"
)

var perf struct {
	lastReturn          time.Time
	draws, ticks, skips int
	workNs, waitNs      int64
	maxWorkNs           int64
	sleepNs             int64
	last                uint64
	lastGC              uint32
	lastPauseNs         uint64
	netWaits            int
	netDelay, netAhead  int32
}

func perfNetWait()                  { perf.netWaits++ }
func perfNetDelay(d int32, a int32) { perf.netDelay, perf.netAhead = d, a }

func perfWork(t0 time.Time) {
	if !perf.lastReturn.IsZero() {
		w := t0.Sub(perf.lastReturn).Nanoseconds()
		perf.workNs += w
		if w > perf.maxWorkNs {
			perf.maxWorkNs = w
		}
	}
	perf.draws++
}

func perfWaited(t0 time.Time) {
	now := time.Now()
	perf.waitNs += now.Sub(t0).Nanoseconds()
	perf.lastReturn = now
}

func perfSleep(d time.Duration) { perf.sleepNs += d.Nanoseconds() }
func perfSkip()                 { perf.skips++ }
func perfTick()                 { perf.ticks++ }

// La espera dormida ocurre después de SwapBuffers y antes del próximo trabajo:
// se descuenta del trabajo medido en el siguiente fotograma.
func perfReport(now uint64) {
	if perf.last == 0 {
		perf.last = now
		return
	}
	el := now - perf.last
	if el < 1e9 {
		return
	}
	if !js.Global().Get("__mugenPerfOn").Truthy() { // sólo con ?perf=1
		perf.draws, perf.ticks, perf.skips = 0, 0, 0
		perf.workNs, perf.waitNs, perf.sleepNs, perf.maxWorkNs = 0, 0, 0, 0
		perf.last = now
		return
	}
	var ms runtime.MemStats
	runtime.ReadMemStats(&ms)
	d := perf.draws
	if d == 0 {
		d = 1
	}
	sec := float64(el) / 1e9
	o := js.Global().Get("Object").New()
	o.Set("fps", float64(perf.draws)/sec)
	o.Set("ticksPerSec", float64(perf.ticks)/sec)
	o.Set("skipsPerSec", float64(perf.skips)/sec)
	o.Set("workMs", float64(perf.workNs-perf.sleepNs)/float64(d)/1e6)
	o.Set("maxFrameMs", float64(perf.maxWorkNs)/1e6)
	o.Set("rafWaitMs", float64(perf.waitNs)/float64(d)/1e6)
	o.Set("sleepMs", float64(perf.sleepNs)/float64(d)/1e6)
	o.Set("goHeapMB", float64(ms.HeapAlloc)/1048576)
	o.Set("goSysMB", float64(ms.Sys)/1048576)
	o.Set("gcPerSec", float64(ms.NumGC-perf.lastGC)/sec)
	o.Set("gcPauseMs", float64(ms.PauseTotalNs-perf.lastPauseNs)/1e6)
	o.Set("spritesIdlePerSec", float64(lazyStats.warmN)/sec)
	o.Set("spritesIdleMs", float64(lazyStats.warmNs)/1e6/sec)
	o.Set("spritesUsoPerSec", float64(lazyStats.demandN)/sec)
	o.Set("spritesUsoMaxMs", float64(lazyStats.maxDemandNs)/1e6)
	o.Set("spritesPendientes", len(lazyPending)+len(lazyBig))
	lazyStats.warmN, lazyStats.demandN, lazyStats.warmNs, lazyStats.demandNs, lazyStats.maxDemandNs = 0, 0, 0, 0, 0
	o.Set("netWaitsPerSec", float64(perf.netWaits)/sec)
	o.Set("netDelay", float64(perf.netDelay)/8) // fotogramas de retardo de entrada
	o.Set("netAhead", perf.netAhead)
	o.Set("maxRoundTime", sys.maxRoundTime) // MUGEN-ONLINE: -1 = sin límite de tiempo
	o.Set("curRoundTime", sys.curRoundTime)
	o.Set("matchTime", sys.matchTime)
	o.Set("tiersHash", tiersHash())
	// MUGEN-ONLINE: estadísticas aplicadas y daño recibido por jugador (solo lectura).
	pl := js.Global().Get("Array").New()
	for i := 0; i < MaxSimul*2; i++ {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c := sys.chars[i][0]
		d := tierDmg[i]
		e := js.Global().Get("Object").New()
		e.Set("p", i+1)
		e.Set("id", charTierID(c.gi().def))
		e.Set("tier", c.gi().tierSt.cur)
		e.Set("tierBase", c.gi().tierSt.base)
		e.Set("formLevel", c.gi().tierSt.level)
		e.Set("life", c.life)
		e.Set("lifeMax", c.lifeMax)
		e.Set("attack", c.attackTrigger())
		e.Set("defence", c.defenceTrigger())
		e.Set("attackBase", c.gi().attackBase)
		e.Set("defenceBase", c.gi().defenceBase)
		e.Set("hits", d.hits)
		e.Set("dmgBase", d.base)
		e.Set("dmgFinal", d.final)
		e.Set("cleanHits", d.cleanHits)
		e.Set("cleanBase", d.cleanBase)
		e.Set("cleanFinal", d.cleanFinal)
		pl.Call("push", e)
	}
	o.Set("players", pl)
	if b, err := json.Marshal(tierFormLog); err == nil {
		o.Set("formas", string(b))
	}
	perf.netWaits = 0
	js.Global().Set("__mugenPerfGo", o)
	perf.lastGC, perf.lastPauseNs = ms.NumGC, ms.PauseTotalNs
	perf.draws, perf.ticks, perf.skips = 0, 0, 0
	perf.workNs, perf.waitNs, perf.sleepNs, perf.maxWorkNs = 0, 0, 0, 0
	perf.last = now
}

// MUGEN-ONLINE: avisa a la página (web/tierhud.js) cuando cambia el tier de alguien.
// Solo se llama al empezar la pelea/ronda y en cada cambio de forma, no por fotograma.
func tierHUDNotify() {
	fn := js.Global().Get("__mugenTierHUD")
	if !fn.Truthy() {
		return
	}
	arr := js.Global().Get("Array").New()
	for i := 0; i < MaxSimul*2; i++ {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c := sys.chars[i][0]
		ts := c.gi().tierSt
		e := js.Global().Get("Object").New()
		e.Set("p", i+1)
		e.Set("tier", ts.cur)
		e.Set("base", ts.base)
		e.Set("forma", ts.level)
		e.Set("vida", c.lifeMax)
		e.Set("ataque", c.gi().attackBase)
		e.Set("defensa", c.gi().defenceBase)
		arr.Call("push", e)
	}
	fn.Invoke(arr)
}
