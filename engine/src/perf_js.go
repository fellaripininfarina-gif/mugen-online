//go:build js

package main

// MUGEN-ONLINE: medición de rendimiento en el navegador. Cada segundo publica
// window.__mugenPerfGo con: fotogramas dibujados, pasos de lógica (60 = velocidad
// correcta), tiempo de trabajo por fotograma (lógica + dibujo), espera a
// requestAnimationFrame, tiempo dormido por el limitador, fotogramas salteados,
// memoria del runtime de Go y pausas del recolector.

import (
	"encoding/json"
	"fmt"
	"runtime"
	"sort"
	"strconv"
	"strings"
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

func perfNetWait() { perf.netWaits++ }

// Tiempo por segmento del fotograma: 0 lógica (action), 1 dibujo (draw), 2 envío de
// comandos WebGL (glFlush). Se guarda el desglose del fotograma más lento de cada segundo.
var perfSegs, perfMaxSegs [3]int64
var perfSegSum [3]int64

func perfNow() time.Time { return time.Now() }
func perfSeg(k int, t time.Time) {
	d := time.Since(t).Nanoseconds()
	perfSegs[k] += d
	perfSegSum[k] += d
}

// Perfil de asignaciones de memoria (?perf=1): __mugenAllocs() devuelve los lugares
// del motor que más memoria pidieron desde la llamada anterior (los datos del runtime
// se actualizan en cada ciclo del recolector, así que conviene medir 30 s o más).
var allocBase map[string]int64

func allocSnapshot() map[string]int64 {
	n, _ := runtime.MemProfile(nil, true)
	recs := make([]runtime.MemProfileRecord, n+64)
	n, _ = runtime.MemProfile(recs, true)
	m := make(map[string]int64, n)
	for _, r := range recs[:n] {
		fr := runtime.CallersFrames(r.Stack())
		var parts []string
		for {
			f, more := fr.Next()
			if f.Function != "" && !strings.HasPrefix(f.Function, "runtime.") && !strings.HasPrefix(f.Function, "syscall/js.") {
				fn := f.Function
				if i := strings.LastIndex(fn, "/"); i >= 0 {
					fn = fn[i+1:]
				}
				parts = append(parts, fn+":"+strconv.Itoa(f.Line))
				if len(parts) == 3 {
					break
				}
			}
			if !more {
				break
			}
		}
		m[strings.Join(parts, " < ")] += r.AllocBytes
	}
	return m
}

func init() {
	// Muestreo de asignaciones más fino sólo en modo diagnóstico (?perf=1).
	if js.Global().Get("location").Get("search").String() != "" && strings.Contains(js.Global().Get("location").Get("search").String(), "perf") {
		runtime.MemProfileRate = 64 * 1024
	}
	js.Global().Set("__mugenAllocs", js.FuncOf(func(this js.Value, args []js.Value) interface{} {
		cur := allocSnapshot()
		type kv struct {
			k string
			v int64
		}
		var l []kv
		var tot int64
		for k, v := range cur {
			d := v - allocBase[k]
			if d > 0 {
				l = append(l, kv{k, d})
				tot += d
			}
		}
		allocBase = cur
		sort.Slice(l, func(i, j int) bool { return l[i].v > l[j].v })
		out := []interface{}{fmt.Sprintf("total %.1f MB", float64(tot)/1048576)}
		for i := 0; i < len(l) && i < 30; i++ {
			out = append(out, fmt.Sprintf("%.1f MB %s", float64(l[i].v)/1048576, l[i].k))
		}
		return out
	}))
}
func perfNetDelay(d int32, a int32) { perf.netDelay, perf.netAhead = d, a }

func perfWork(t0 time.Time) {
	if !perf.lastReturn.IsZero() {
		w := t0.Sub(perf.lastReturn).Nanoseconds()
		perf.workNs += w
		if w > perf.maxWorkNs {
			perf.maxWorkNs = w
			perfMaxSegs = perfSegs
		}
	}
	perf.draws++
	perfSegs = [3]int64{}
}

func perfWaited(t0 time.Time) {
	now := time.Now()
	perf.waitNs += now.Sub(t0).Nanoseconds()
	perf.lastReturn = now
}

func perfSleep(d time.Duration) { perf.sleepNs += d.Nanoseconds() }
func perfSkip()                 { perf.skips++ }
func perfTick() {
	perf.ticks++
	syncSnap()
}

// MUGEN-ONLINE: huella del estado de la pelea cada 20 pasos (vida y posición de cada
// jugador). En el online todos los navegadores deben tener la misma huella para el
// mismo matchTime; las pruebas E2E las comparan sin depender de capturas.
var snapLast int32 = -1
var snaps = map[int32]string{}

func syncSnap() {
	t := sys.matchTime
	if t <= 0 || t%20 != 0 || t == snapLast {
		return
	}
	snapLast = t
	b := make([]byte, 0, 96)
	for i := 0; i < MaxSimul*2; i++ {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c := sys.chars[i][0]
		b = append(b, fmt.Sprintf("%d:%d,%d,%d;", i+1, c.life, int32(c.pos[0]), int32(c.pos[1]))...)
	}
	snaps[t] = string(b)
	delete(snaps, t-20*40) // solo las últimas 40
}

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
	o.Set("logicaMs", float64(perfSegSum[0])/float64(d)/1e6)
	o.Set("dibujoMs", float64(perfSegSum[1])/float64(d)/1e6)
	o.Set("glMs", float64(perfSegSum[2])/float64(d)/1e6)
	o.Set("maxFrameDesglose", fmt.Sprintf("lógica %.1f, dibujo %.1f, WebGL %.1f ms", float64(perfMaxSegs[0])/1e6, float64(perfMaxSegs[1])/1e6, float64(perfMaxSegs[2])/1e6))
	perfSegSum = [3]int64{}
	o.Set("spritesIdlePerSec", float64(lazyStats.warmN)/sec)
	o.Set("spritesIdleMs", float64(lazyStats.warmNs)/1e6/sec)
	o.Set("spritesUsoPerSec", float64(lazyStats.demandN)/sec)
	o.Set("spritesUsoMaxMs", float64(lazyStats.maxDemandNs)/1e6)
	o.Set("spritesPendientes", len(lazyPending)+len(lazyBig))
	o.Set("spritesGrandes", len(lazyBig))
	lazyStats.warmN, lazyStats.demandN, lazyStats.warmNs, lazyStats.demandNs, lazyStats.maxDemandNs = 0, 0, 0, 0, 0
	o.Set("netWaitsPerSec", float64(perf.netWaits)/sec)
	o.Set("netDelay", float64(perf.netDelay)/8) // fotogramas de retardo de entrada
	o.Set("netAhead", perf.netAhead)
	o.Set("maxRoundTime", sys.maxRoundTime) // MUGEN-ONLINE: -1 = sin límite de tiempo
	o.Set("curRoundTime", sys.curRoundTime)
	o.Set("matchTime", sys.matchTime)
	// MUGEN-ONLINE: nota (0 = E … 6 = Z) de cada round ganado, para las estadísticas del ranking
	for i := 0; i < 2; i++ {
		grades := []any{}
		if wi := sys.fightScreen.winIcons[i]; wi != nil {
			for _, g := range wi.grades {
				grades = append(grades, g)
			}
		}
		o.Set("grades"+string(rune('1'+i)), grades)
	}
	o.Set("powerShare", sys.cfg.Options.Team.PowerShare)
	o.Set("simulLoseOnKO", sys.cfg.Options.Simul.LoseOnKO)
	o.Set("tiersHash", tiersHash())
	if b, err := json.Marshal(snaps); err == nil {
		o.Set("estado", string(b))
	}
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
		e.Set("m", c.memberNo)
		e.Set("id", charTierID(c.gi().def))
		e.Set("tier", c.gi().tierSt.cur)
		e.Set("tierBase", c.gi().tierSt.base)
		e.Set("tierEfectivo", c.gi().tierSt.eff)
		e.Set("local", c.gi().tierSt.home)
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
	if b, err := json.Marshal(diagTail()); err == nil {
		o.Set("diag", string(b))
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
		e.Set("m", c.memberNo) // qué integrante del equipo está peleando (5 contra 5)
		e.Set("tier", ts.cur)
		e.Set("base", ts.base)
		e.Set("local", ts.home)
		e.Set("forma", ts.level)
		e.Set("vida", c.lifeMax)
		e.Set("ataque", c.gi().attackBase)
		e.Set("defensa", c.gi().defenceBase)
		arr.Call("push", e)
	}
	fn.Invoke(arr)
}

// MUGEN-ONLINE: resultado de la partida para el modo Torneo (web/lobby/lobby.js lo lee al
// terminar el motor). winner: 0 = equipo 1, 1 = equipo 2, -1 = se abandonó sin ganador.
func matchResultNotify() {
	winner := -1
	for t := 0; t < 2; t++ {
		if sys.wins[t] > 0 && sys.wins[t] >= sys.matchWins[t] {
			winner = t
		}
	}
	if winner < 0 && sys.wins[0] != sys.wins[1] && sys.esc {
		winner = -1 // abandono: no cuenta como victoria de nadie
	}
	o := js.Global().Get("Object").New()
	o.Set("winner", winner)
	o.Set("wins1", sys.wins[0])
	o.Set("wins2", sys.wins[1])
	o.Set("matchTime", sys.matchTime)
	for i := 0; i < 2; i++ {
		if len(sys.chars[i]) > 0 && sys.chars[i][0] != nil {
			o.Set("life"+string(rune('1'+i)), sys.chars[i][0].life)
		}
	}
	duels := js.Global().Get("Array").New()
	for _, d := range tierDuels {
		e := js.Global().Get("Object").New()
		e.Set("m1", d.M1)
		e.Set("m2", d.M2)
		e.Set("g1", d.G1)
		e.Set("g2", d.G2)
		e.Set("v1", d.V1)
		e.Set("v2", d.V2)
		e.Set("o1", d.O1)
		e.Set("o2", d.O2)
		duels.Call("push", e)
	}
	o.Set("duels", duels)
	o.Set("cambios", strings.Join(cambiosLog, ";"))
	js.Global().Set("__mugenMatchResult", o)
}

// MUGEN-ONLINE: velocidad elegida con el botón de la pelea (web/velocidad.js). 1 = normal.
func webSpeedMul() float32 {
	v := js.Global().Get("__mugenVel")
	if v.Type() != js.TypeNumber {
		return 1
	}
	return Clamp(float32(v.Float()), 1, 8)
}
