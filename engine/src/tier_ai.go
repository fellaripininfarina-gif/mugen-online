package main

// MUGEN-ONLINE: inteligencia artificial por tier (modo Torneo y pruebas).
//
// El motor trae una IA que solo aprieta botones al azar y deja que cada personaje decida con
// su propio script. Esta capa agrega un "cerebro" que juega con la información que un humano
// también ve (distancia, si el rival está atacando, en el aire, agachado o recibiendo un golpe,
// su propia vida y energía) y produce teclas reales: no lee entradas futuras, no ignora
// enfriamientos ni energía (los estados del personaje siguen decidiendo si una técnica sale) y
// no cambia las estadísticas del tier.
//
// Cada tier combina varios parámetros (aiProfile): tiempo de reacción (el cerebro ve al rival
// con unos fotogramas de retraso), frecuencia de bloqueo, esquiva, largo de los combos, precisión
// al elegir el ataque según la distancia, uso de especiales, gestión de energía, distancia de
// combate, contraataque, agresividad, errores tácticos, uso de transformaciones y castigo de
// ataques fallidos. La tabla vive solo en este archivo (aiProfiles).
//
// El perfil se elige con el tier ACTUAL del personaje (gi.tierSt.cur): al transformarse sube de
// perfil y al volver a su forma base recupera el anterior. Un personaje sin tier usa el perfil 3.
//
// Se activa con -tierai 1 (solo partidas locales; el online no usa IA). Para pruebas,
// -aiprofN <tier> fuerza el perfil del jugador N sin tocar sus estadísticas.

import (
	"strconv"
	"strings"
)

type aiProfile struct {
	level      int32   // nivel 1..8 que ve el script del personaje (AILevel)
	react      int32   // fotogramas de retraso con que percibe al rival
	jitter     int32   // variación aleatoria del retraso
	block      float32 // probabilidad de bloquear un ataque percibido
	dodge      float32 // probabilidad de esquivar (retroceder/saltar) en lugar de bloquear
	combo      int32   // ataques encadenados al conectar
	gap        int32   // fotogramas entre golpes del combo
	precision  float32 // probabilidad de elegir bien el ataque según la distancia
	special    float32 // probabilidad de intentar una técnica especial al atacar
	powerMin   int32   // energía mínima para gastar especiales (gestión de energía)
	superBoost bool    // con 1000+ de energía prioriza especiales
	dist       float32 // distancia de combate deseada
	counter    float32 // probabilidad de contraatacar al terminar de bloquear
	aggr       float32 // agresividad (avanzar y atacar)
	err        float32 // probabilidad de error táctico por decisión
	punish     float32 // probabilidad de castigar un ataque fallido del rival
	think      int32   // fotogramas entre decisiones
}

var aiProfiles = map[string]aiProfile{
	"S": {level: 8, react: 10, jitter: 3, block: 0.80, dodge: 0.30, combo: 6, gap: 5, precision: 0.92, special: 0.30, powerMin: 400, superBoost: true, dist: 52, counter: 0.70, aggr: 0.75, err: 0.04, punish: 0.75, think: 3},
	"1": {level: 7, react: 13, jitter: 4, block: 0.70, dodge: 0.25, combo: 5, gap: 6, precision: 0.88, special: 0.26, powerMin: 350, superBoost: true, dist: 54, counter: 0.60, aggr: 0.70, err: 0.08, punish: 0.60, think: 3},
	"2": {level: 6, react: 16, jitter: 5, block: 0.60, dodge: 0.22, combo: 4, gap: 7, precision: 0.82, special: 0.22, powerMin: 300, superBoost: true, dist: 56, counter: 0.50, aggr: 0.65, err: 0.12, punish: 0.48, think: 4},
	"3": {level: 5, react: 20, jitter: 6, block: 0.50, dodge: 0.16, combo: 3, gap: 9, precision: 0.75, special: 0.18, powerMin: 200, dist: 58, counter: 0.40, aggr: 0.58, err: 0.18, punish: 0.36, think: 4},
	"4": {level: 4, react: 26, jitter: 8, block: 0.38, dodge: 0.10, combo: 2, gap: 12, precision: 0.66, special: 0.14, powerMin: 100, dist: 60, counter: 0.28, aggr: 0.52, err: 0.25, punish: 0.24, think: 5},
	"5": {level: 3, react: 32, jitter: 10, block: 0.28, dodge: 0.06, combo: 1, gap: 16, precision: 0.58, special: 0.10, powerMin: 0, dist: 62, counter: 0.18, aggr: 0.46, err: 0.32, punish: 0.14, think: 6},
}

// aiProfileOf devuelve el perfil de un tier ("" o desconocido = tier 3).
func aiProfileOf(t string) aiProfile {
	if p, ok := aiProfiles[t]; ok {
		return p
	}
	return aiProfiles["3"]
}

// Contadores para las pruebas (solo lectura desde perf_js.go).
type aiStat struct {
	decisions, attacks, specials, blocks, dodges, punishes, counters, combos int32
}

var aiStats [MaxSimul * 2]aiStat

var tierAIState int8

func tierAIOn() bool {
	if tierAIState == 0 {
		tierAIState = 2
		if sys.cmdFlags["-tierai"] == "1" {
			tierAIState = 1
		}
	}
	return tierAIState == 1
}

type aiObs struct {
	threat, air, crouch, down, hit, whiff bool
	dist                                  float32 // con signo: >0 el rival está a la derecha
	atime                                 int32
}

type tierBrain struct {
	inited                    bool
	tier                      string // perfil que se usó en el último fotograma
	prof                      string // perfil forzado por prueba
	tick, rdel                int32
	obs                       [64]aiObs
	think                     int32
	holdT                     int32
	holdDir                   int8 // 1 = hacia el rival, -1 = alejarse
	holdUp, holdDown          bool
	blockT                    int32
	blockDown                 bool
	pressT                    int32
	pressBtn                  int
	pressDown                 bool
	comboLeft, comboT         int32
	comboLvl                  int
	cheatCmd, cheatT          int32
	lastThreat, wasGuard, pun bool
}

func aiRoll() float32 { return float32(Rand(0, 9999)) / 10000 }

func (ai *AiInput) setBtn(i int) {
	switch i {
	case 4:
		ai.at = 1
	case 5:
		ai.bt = 1
	case 6:
		ai.ct = 1
	case 7:
		ai.xt = 1
	case 8:
		ai.yt = 1
	case 9:
		ai.zt = 1
	}
}

// aiSpecialLike: comando de varios pasos o botones con algún botón, sin teclas sostenidas
// y que no sea recuperación, burla ni movimiento.
func aiSpecialLike(cm *Command) bool {
	if len(cm.steps) == 0 {
		return false
	}
	n := strings.ToLower(cm.name)
	for _, bad := range []string{"recovery", "taunt", "dash", "run", "hold", "start", "jump", "fwd", "back"} {
		if strings.Contains(n, bad) {
			return false
		}
	}
	btn, multi := false, len(cm.steps) > 1
	for _, st := range cm.steps {
		if len(st.keys) > 1 {
			multi = true
		}
		for _, k := range st.keys {
			if k.slash {
				return false
			}
			if k.IsButtonPress() {
				btn = true
			}
		}
	}
	return btn && multi
}

func aiPickSpecial(c *Char) int32 {
	if len(c.cmd) <= c.playerNo || c.playerNo < 0 {
		return -1
	}
	cl := &c.cmd[c.playerNo]
	var cand [64]int32
	k := 0
	for i := range cl.Commands {
		if len(cl.Commands[i]) == 0 || k >= len(cand) {
			continue
		}
		if aiSpecialLike(&cl.Commands[i][0]) {
			cand[k] = int32(i)
			k++
		}
	}
	if k == 0 {
		return -1
	}
	return cand[Rand(0, int32(k-1))]
}

// aiAttack decide el ataque: especial (con energía suficiente) o golpe normal elegido por
// distancia, y deja programado el combo.
func (ai *AiInput) aiAttack(c *Char, pr *aiProfile, ad float32) {
	b := &ai.tb
	st := &aiStats[c.playerNo]
	st.attacks++
	sp := pr.special
	ts := &c.gi().tierSt
	if len(ts.forms) > ts.level && c.power >= 500 {
		sp *= 1.8 // hay una transformación disponible: más intentos con energía alta
	}
	if pr.superBoost && c.power >= 1000 {
		sp *= 1.5
	}
	if c.power >= pr.powerMin && aiRoll() < sp {
		if i := aiPickSpecial(c); i >= 0 {
			b.cheatCmd, b.cheatT = i, 6
			b.think += 20
			st.specials++
			return
		}
	}
	cls := 0
	if ad >= 56 {
		cls = 2
	} else if ad >= 38 {
		cls = 1
	}
	if aiRoll() > pr.precision {
		cls = int(Rand(0, 2)) // error de precisión: golpe inadecuado para la distancia
	}
	base := 4
	if aiRoll() < 0.5 {
		base = 7
	}
	b.pressBtn, b.pressT = base+cls, 2
	b.pressDown = aiRoll() < 0.15
	b.comboLeft, b.comboLvl, b.comboT = pr.combo-1, cls, pr.gap
}

// UpdateTier reemplaza a Update para los personajes con IA por tier.
func (ai *AiInput) UpdateTier(c *Char) {
	b := &ai.tb
	ai.ov = true
	ai.oU, ai.oD, ai.oL, ai.oR = false, false, false, false
	ai.at, ai.bt, ai.ct, ai.xt, ai.yt, ai.zt = 0, 0, 0, 0, 0, 0
	ai.st, ai.dt, ai.wt, ai.mt, ai.dirt = 0, 0, 0, 0, 0
	if !b.inited {
		b.inited = true
		b.cheatCmd = -1
		b.think = 1
		// Solo pruebas: -simvel N corre la lógica N veces más rápido (sin esperar al dibujo), para medir
		// muchas peleas en una máquina lenta. No cambia el comportamiento de la IA (todo va en fotogramas).
		if v, err := strconv.ParseFloat(sys.cmdFlags["-simvel"], 32); err == nil && v >= 1 && v <= 32 {
			sys.debugAccel = float32(v)
		}
		if c.playerNo >= 0 && c.playerNo < 8 {
			b.prof = strings.ToUpper(sys.cmdFlags["-aiprof"+string(rune('1'+c.playerNo))])
		}
	}
	if b.cheatT > 0 {
		b.cheatT--
	} else {
		b.cheatCmd = -1
	}
	e := c.p2()
	if sys.intro != 0 || sys.roundState() != 2 || e == nil || c.playerNo < 0 || c.playerNo >= len(aiStats) {
		b.holdT, b.blockT, b.pressT, b.comboLeft, b.cheatT = 0, 0, 0, 0, 0
		return
	}
	tier := c.gi().tierSt.cur
	if b.prof != "" {
		tier = b.prof
	}
	b.tier = tier
	pr := aiProfileOf(tier)
	st := &aiStats[c.playerNo]
	sys.aiLevel[c.playerNo] = float32(pr.level) // el script del personaje ve el nivel del perfil actual

	// --- Percepción: lo que el rival hace ahora, que el cerebro verá con retraso ---
	b.tick++
	dist := c.distX(e, c)
	o := aiObs{
		threat: e.ss.moveType == MT_A, air: e.ss.stateType == ST_A, crouch: e.ss.stateType == ST_C,
		down: e.ss.stateType == ST_L, hit: e.ss.moveType == MT_H, dist: dist, atime: e.ss.time,
	}
	if !o.threat && len(sys.chars) > e.playerNo {
		for k, h := range sys.chars[e.playerNo] { // proyectiles y ayudantes que atacan
			if k > 0 && h != nil && h.ss.moveType == MT_A && Abs((h.pos[0]*h.localscl-c.pos[0]*c.localscl)/c.localscl) < 140 {
				o.threat = true
				break
			}
		}
	}
	o.whiff = e.ss.moveType == MT_A && e.moveContact() == 0 && e.ss.time > 12
	b.obs[b.tick&63] = o
	if b.tick%30 == 1 {
		b.rdel = pr.react + Rand(0, pr.jitter)
	}
	seen := b.obs[(b.tick-b.rdel)&63]
	ad := Abs(seen.dist)
	toward := int8(1)
	if dist < 0 {
		toward = -1
	}
	setDir := func(d int8) { // d: 1 = hacia el rival, -1 = alejarse
		if d*toward > 0 {
			ai.oR = true
		} else if d != 0 {
			ai.oL = true
		}
	}

	// Golpeado o derribado: no hay decisiones que tomar
	if c.ss.moveType == MT_H || c.ss.stateType == ST_L {
		b.holdT, b.blockT, b.pressT, b.comboLeft = 0, 0, 0, 0
		b.lastThreat = seen.threat
		b.wasGuard = false
		return
	}

	guarding := c.inGuardState()

	// --- Defensa: bloquear o esquivar un ataque recién percibido ---
	if seen.threat && !b.lastThreat && Abs(seen.dist) < 130 {
		r := aiRoll()
		if r < pr.block {
			b.blockT = 14
			b.blockDown = seen.crouch
			if aiRoll() < pr.err {
				b.blockDown = !b.blockDown // error táctico: protección equivocada
			}
			b.comboLeft, b.pressT = 0, 0
			st.blocks++
		} else if r < pr.block+pr.dodge {
			b.holdDir, b.holdT, b.holdUp, b.holdDown = -1, 14, aiRoll() < 0.4, false
			b.comboLeft, b.pressT = 0, 0
			st.dodges++
		}
	}
	if seen.threat && b.blockT > 0 && b.blockT < 6 {
		b.blockT = 6
	}
	b.lastThreat = seen.threat

	// Contraataque al terminar de bloquear
	if b.wasGuard && !guarding && !seen.threat && aiRoll() < pr.counter {
		st.counters++
		ai.aiAttack(c, &pr, ad)
	}
	b.wasGuard = guarding

	// Castigo de un ataque fallido (el rival sigue en su animación sin haber conectado)
	if seen.whiff && !b.pun && b.blockT == 0 && ad <= pr.dist+30 {
		b.pun = true
		if aiRoll() < pr.punish {
			st.punishes++
			ai.aiAttack(c, &pr, ad)
		}
	} else if !seen.whiff {
		b.pun = false
	}

	// --- Salidas ---
	if b.blockT > 0 {
		b.blockT--
		setDir(-1)
		ai.oD = b.blockDown
		return
	}
	if b.pressT > 0 {
		b.pressT--
		ai.setBtn(b.pressBtn)
		ai.oD = b.pressDown
	}
	// Combo: siguiente golpe, más fuerte, mientras el anterior conecta
	if b.comboLeft > 0 {
		h := c.moveHit()
		if h > 0 && h < 40 {
			if b.comboT > 0 {
				b.comboT--
			} else {
				if b.comboLvl < 2 {
					b.comboLvl++
				}
				base := 4
				if aiRoll() < 0.5 {
					base = 7
				}
				b.pressBtn, b.pressT, b.pressDown = base+b.comboLvl, 2, false
				b.comboLeft--
				b.comboT = pr.gap
				if b.comboLeft == 0 {
					st.combos++
				}
			}
		} else if c.ss.moveType != MT_A {
			b.comboLeft = 0
		}
	}
	// Ataque en el aire
	if c.ss.stateType == ST_A && ad < 70 && b.pressT == 0 && aiRoll() < 0.05 {
		b.pressBtn, b.pressT = 7+int(Rand(0, 2)), 2
	}

	// --- Decisión táctica ---
	if b.holdT == 0 && b.pressT == 0 && b.comboLeft == 0 && b.cheatT == 0 {
		b.think--
		if b.think <= 0 {
			b.think = pr.think + Rand(0, 2)
			st.decisions++
			ai.decide(c, &pr, ad, seen)
		}
	}
	if b.holdT > 0 {
		b.holdT--
		setDir(b.holdDir)
		ai.oU = ai.oU || b.holdUp
		ai.oD = ai.oD || b.holdDown
	}
}

func (ai *AiInput) decide(c *Char, pr *aiProfile, ad float32, seen aiObs) {
	b := &ai.tb
	if aiRoll() < pr.err { // error táctico
		switch Rand(0, 3) {
		case 0:
			b.holdDir, b.holdT, b.holdUp, b.holdDown = 0, Rand(8, 25), false, false
		case 1:
			b.holdDir, b.holdT, b.holdUp, b.holdDown = 1, 10, true, false // salto hacia adelante
		case 2:
			b.holdDir, b.holdT, b.holdUp, b.holdDown = 0, Rand(8, 20), false, true
		default:
			ai.aiAttack(c, pr, ad) // ataca sin importar la distancia
		}
		return
	}
	switch {
	case ad > pr.dist+14:
		if aiRoll() < pr.aggr {
			b.holdDir, b.holdT, b.holdUp, b.holdDown = 1, Rand(6, 20), ad > 120 && aiRoll() < 0.15, false
		} else {
			b.holdDir, b.holdT, b.holdUp, b.holdDown = 0, Rand(6, 14), false, false
		}
	case ad < pr.dist-18:
		if aiRoll() < 0.5 {
			b.holdDir, b.holdT, b.holdUp, b.holdDown = -1, Rand(5, 12), false, false
		} else if aiRoll() < pr.aggr {
			ai.aiAttack(c, pr, ad)
		}
	default:
		if aiRoll() < pr.aggr {
			ai.aiAttack(c, pr, ad)
		} else {
			b.holdDir, b.holdT, b.holdUp, b.holdDown = -1, Rand(4, 10), false, false
		}
	}
}
