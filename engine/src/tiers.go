package main

// MUGEN-ONLINE: sistema de tiers y transformaciones.
//
// La única fuente de verdad es data/tiers.json (content/data/tiers.json en el repo):
// la tabla oficial de cada tier, el tier base de cada personaje y, si las tiene, sus
// formas superiores. El lobby muestra los mismos valores porque build/roster.py los
// copia de ese archivo al generar roster.json; no hay otra copia de la tabla.
//
// Fórmula del motor (char.go, computeDamage), igual que MUGEN:
//
//	daño = daño_base × (attackMul × attackBase/100) ÷ (defenceBase × customDefense × superDefenseMul × fallDefenseMul / 100)
//
// El tier fija attackBase, defenceBase y la vida máxima. Todo lo demás (AttackMulSet /
// DefenceMulSet de la propia técnica o transformación, fall.defence_up, superpausas)
// se multiplica encima, sin duplicarse.
//
// Transformaciones: cada personaje puede registrar formas superiores en orden. Cada
// forma es una condición MUGEN (la misma sintaxis que un trigger, p. ej. "var(20) >= 1")
// que el motor compila al cargar el personaje y evalúa una vez por tick, después de
// ejecutar sus estados. La forma actual es la más alta cuya condición se cumple; el
// tier es el tier base subido 1 por forma (o lo indicado en "sube"), con tope en S.
// Como el tier se DERIVA de la forma actual (no se suma por evento), activar varias
// veces la misma forma no acumula nada, y volver a la forma base devuelve el tier base.
// Al cambiar de tier, la vida máxima cambia la diferencia de la tabla y la vida actual
// cambia lo mismo: el daño acumulado se conserva.

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"sync"
)

type tierStats struct {
	Vida    int32 `json:"vida"`
	Ataque  int32 `json:"ataque"`
	Defensa int32 `json:"defensa"`
}

type tierFormDef struct {
	Nombre string `json:"nombre"`
	Activa string `json:"activa"` // condición MUGEN
	Sube   int    `json:"sube"`   // tiers que sube respecto de la forma anterior (por defecto 1)
	// Si la transformación original ya multiplica ataque/defensa (AttackMulSet/DefenceMulSet)
	// y se quiere que solo cuente el tier, se neutralizan esos multiplicadores mientras
	// la forma está activa. Por defecto se conservan (efecto propio, documentado).
	SinBonusPropio bool `json:"sinBonusPropio"`
}

type tierCharDef struct {
	Tier   string        `json:"tier"`
	Formas []tierFormDef `json:"formas"`
	// Revive: al morir vuelve una vez con esa parte de la vida máxima (0.5 = la mitad) y pone la
	// variable ReviveVar en 1, que es la que enciende su transformación.
	Revive    float64 `json:"revive"`
	ReviveVar int32   `json:"reviveVar"`
}

type tierConfig struct {
	Orden      []string                   `json:"orden"`
	Tiers      map[string]tierStats       `json:"tiers"`
	Personajes map[string]json.RawMessage `json:"personajes"`
	// Localía: sube "localia" tiers a quien pelea en un mapa de su misma serie.
	Localia int `json:"localia"`
	// Estadísticas extra de quien juega de local (se suman a las del tier).
	LocaliaBonus tierStats `json:"localiaBonus"`
	CuraForma    int       `json:"curaForma"`
	// CLÁSICO (-clasico 0|1|2): los dos juegan de local y el jugador indicado suma además esto.
	ClasicoBonus int32             `json:"clasicoBonus"`
	Series       map[string]string `json:"series"` // carpeta del personaje (minúsculas) → serie
	Mapas        map[string]string `json:"mapas"`  // nombre del .def del mapa (minúsculas, sin extensión) → serie
	chars        map[string]*tierCharDef
	hash         string
	err          error
}

// Estado de tiers de un jugador (vive en CharGlobalInfo).
type tierForm struct {
	def  tierFormDef
	cond BytecodeExp
}

type tierState struct {
	base    string // tier base ("" = pendiente)
	eff     string // tier base de esta ronda: el base subido por localía (igual a base sin localía)
	home    bool   // juega de local (mapa de su misma serie)
	cur     string // tier actual
	extra   int32  // ataque y defensa extra por ir adelante en un clásico
	level   int    // forma actual (0 = base)
	curada  int    // forma más alta por la que ya se curó en esta ronda
	forms   []tierForm
	revivio  int32 // ronda en la que ya revivió (0 = todavía no)
	topeSube int // cuánto pueden subir las formas (menos que todas si llega rebajado: cansado)
	orig    tierStats // valores del archivo MUGEN original
	origSet bool
}

var (
	tiersOnce    sync.Once
	tiersCfg     tierConfig
	tierHUDDirty bool
)

const tiersFile = "data/tiers.json"

// Parámetros de prueba (-tier1..4, -formas1..4). Entran en la huella que se compara
// en el online: los dos navegadores deben tener exactamente los mismos o no se conectan.
func tierTestOverrides() string {
	keys := make([]string, 0)
	for k := range sys.cmdFlags {
		if strings.HasPrefix(k, "-tier") || strings.HasPrefix(k, "-formas") {
			keys = append(keys, k)
		}
	}
	sort.Strings(keys)
	var b strings.Builder
	for _, k := range keys {
		fmt.Fprintf(&b, "%s=%s;", k, sys.cmdFlags[k])
	}
	return b.String()
}

func loadTiers() *tierConfig {
	tiersOnce.Do(func() {
		txt, err := LoadText(tiersFile)
		sum := sha256.Sum256([]byte(NormalizeNewlines(txt) + "|" + tierTestOverrides()))
		tiersCfg.hash = hex.EncodeToString(sum[:8])
		if err != nil {
			tiersCfg.err = err
			LogMessage("Tiers: no se pudo leer %s: %v (se usan los valores de cada personaje)", tiersFile, err)
			return
		}
		if err := json.Unmarshal([]byte(txt), &tiersCfg); err != nil {
			tiersCfg.err = err
			LogMessage("Tiers: %s inválido: %v (se usan los valores de cada personaje)", tiersFile, err)
			return
		}
		tiersCfg.chars = map[string]*tierCharDef{}
		for id, raw := range tiersCfg.Personajes {
			d := &tierCharDef{}
			var s *string
			if json.Unmarshal(raw, &s) == nil { // forma corta: "kfm": "3" o null
				if s != nil {
					d.Tier = *s
				}
			} else if err := json.Unmarshal(raw, d); err != nil {
				LogMessage("Tiers: entrada inválida para %s: %v", id, err)
				continue
			}
			d.Tier = strings.ToUpper(strings.TrimSpace(d.Tier))
			tiersCfg.chars[strings.ToLower(id)] = d
		}
		LogMessage("Tiers cargados (%d tiers, %d personajes, huella %s)", len(tiersCfg.Tiers), len(tiersCfg.chars), tiersCfg.hash)
	})
	return &tiersCfg
}

// tiersHash identifica tabla, asignaciones, formas y parámetros de prueba; los dos peers
// de una partida online deben tener exactamente la misma (ver netplay.go).
func tiersHash() string { return loadTiers().hash }

// charTierID es el nombre de la carpeta del personaje, en minúsculas ("chars/kfm/kfm.def" → "kfm").
func charTierID(def string) string {
	d := filepath.ToSlash(def)
	dir := filepath.Base(filepath.Dir(d))
	if dir == "." || dir == "/" || dir == "" {
		dir = strings.TrimSuffix(filepath.Base(d), filepath.Ext(d))
	}
	return strings.ToLower(strings.TrimSuffix(dir, ".zip"))
}

func tierIndex(t string) int {
	for i, o := range loadTiers().Orden {
		if o == t {
			return i
		}
	}
	return -1
}

// tierRaise sube n tiers (hacia el índice 0 = el más alto), con tope en S. El tier Z
// no se alcanza subiendo: solo lo tiene quien está catalogado así (y se queda en Z).
func tierRaise(t string, n int) string {
	i := tierIndex(t)
	if i < 0 {
		return t
	}
	tope := tierIndex("S")
	if tope < 0 {
		tope = 0
	}
	if i <= tope {
		return t
	}
	i -= n
	if i < tope {
		i = tope
	}
	return loadTiers().Orden[i]
}

// tierTope: cuántos tiers pueden subir las formas de quien pelea con `tier`. Si es menor que su tier de
// siempre, solo lo que ese tier tenía de margen hasta S; si no, sin límite.
func tierTope(d *tierCharDef, tier string) int {
	if d == nil || tierIndex(d.Tier) < 0 || tierIndex(tier) <= tierIndex(d.Tier) {
		return 100
	}
	return max(0, tierIndex(d.Tier)-tierIndex("S"))
}

// tierRevive: si a `c` le toca revivir en vez de caer. Una vez por ronda; en equipos por turnos, una vez
// por pelea (el que gana sigue en la ronda siguiente con la vida que le quedó).
func tierRevive(c *Char) bool {
	if c.helperIndex != 0 || c.teamside == -1 {
		return false
	}
	cfg := loadTiers()
	if cfg.err != nil {
		return false
	}
	d, ok := cfg.chars[charTierID(c.gi().def)]
	if !ok || d.Revive <= 0 {
		return false
	}
	ts := &c.gi().tierSt
	if ts.revivio == sys.round || (ts.revivio != 0 && sys.tmode[c.playerNo&1] == TM_Turns) {
		return false
	}
	ts.revivio = sys.round
	ts.curada = len(ts.forms) // revive con esa vida justa: la transformación no cura además
	c.life = Clamp(int32(float64(c.lifeMax)*d.Revive), 1, c.lifeMax)
	if d.ReviveVar > 0 {
		c.varSet(d.ReviveVar, 1)
	}
	LogMessage("Revive: P%d (%s) con %d de vida", c.playerNo+1, charTierID(c.gi().def), c.life)
	return true
}

// tierDefFor devuelve tier base y formas del jugador (tier "" = pendiente).
func tierDefFor(playerNo int, def string) (string, []tierFormDef) {
	cfg := loadTiers()
	if cfg.err != nil {
		return "", nil
	}
	tier := ""
	var forms []tierFormDef
	if d, ok := cfg.chars[charTierID(def)]; ok {
		forms = d.Formas
		if _, ok := cfg.Tiers[d.Tier]; ok {
			tier = d.Tier
		} else if d.Tier != "" {
			LogMessage("Tiers: %s tiene un tier desconocido %q (queda pendiente)", charTierID(def), d.Tier)
		}
	}
	// Parámetros de prueba (incluidos en la huella del online). En equipos por turnos `playerNo` es el
	// número de -p del integrante (ver tierSlot).
	n := strconv.Itoa(playerNo + 1)
	if v := strings.ToUpper(sys.cmdFlags["-tier"+n]); v != "" {
		if _, ok := cfg.Tiers[v]; ok {
			tier = v
		}
	}
	if v := sys.cmdFlags["-formas"+n]; v != "" {
		forms = nil
		for i, cond := range strings.Split(v, "|") {
			if strings.TrimSpace(cond) != "" {
				forms = append(forms, tierFormDef{Nombre: fmt.Sprintf("Forma %d", i+1), Activa: cond})
			}
		}
	}
	return tier, forms
}

// tierSlot: en la pelea por turnos cada lado usa un solo lugar para todo su equipo, así que los
// parámetros de cada integrante van por su número de -p (1, 3, 5… y 2, 4, 6…).
func tierSlot(c *Char) int {
	if sys.tmode[c.playerNo&1] == TM_Turns {
		return c.playerNo&1 + 2*cambiosIntegrante(c.playerNo&1, c.memberNo)
	}
	return c.playerNo
}

// tierClasicoTurnos: -clasicos "1-2:1,5-4:0" = pares de -p que son un clásico y quién suma el extra
// (0 = nadie). Devuelve si la pelea actual es uno.
func tierClasicoTurnos() (string, bool) {
	v := sys.cmdFlags["-clasicos"]
	if v == "" || len(sys.chars[0]) == 0 || len(sys.chars[1]) == 0 {
		return "", false
	}
	par := fmt.Sprintf("%d-%d:", tierSlot(sys.chars[0][0])+1, tierSlot(sys.chars[1][0])+1)
	for _, x := range strings.Split(v, ",") {
		if strings.HasPrefix(x, par) {
			return strings.TrimPrefix(x, par), true
		}
	}
	return "", false
}

// Registro de cada pelea (round) para el modo Torneo: quiénes eran (número de integrante), quién ganó
// y con cuánta vida (de 0 a 1) quedó cada uno.
type tierDuel struct {
	M1, M2 int
	G1, G2 bool
	V1, V2 float64
	O1, O2 int // qué integrante era (orden de sus -p): cambia del puesto si hubo cambios
}

var tierDuels []tierDuel

func tierDuelLog(gana [2]bool) {
	if len(tierDuels) >= 64 || len(sys.chars[0]) == 0 || len(sys.chars[1]) == 0 {
		return
	}
	a, b := sys.chars[0][0], sys.chars[1][0]
	vida := func(c *Char) float64 { return float64(Max(0, c.life)) / float64(Max(1, c.lifeMax)) }
	tierDuels = append(tierDuels, tierDuel{a.memberNo, b.memberNo, gana[0], gana[1], vida(a), vida(b),
		cambiosIntegrante(0, a.memberNo), cambiosIntegrante(1, b.memberNo)})
}

// applyTierStats fija vida, ataque y defensa base según el tier base y compila las
// condiciones de sus formas. Se llama una vez por carga de personaje, nunca en la pelea.
func applyTierStats(c *Char) {
	gi := c.gi()
	ts := &gi.tierSt
	if !ts.origSet {
		ts.orig = tierStats{Vida: gi.data.life, Ataque: gi.data.attack, Defensa: gi.data.defence}
		ts.origSet = true
	}
	tier, forms := tierDefFor(tierSlot(c), gi.def)
	ts.base, ts.eff, ts.home, ts.cur, ts.level, ts.forms = tier, tier, false, tier, 0, nil
	// Cansado o rebajado (-tier más bajo que el suyo): las formas solo suben lo que subirían estando
	// entero. Uno que ya es S no recupera el S transformándose.
	ts.topeSube = tierTope(loadTiers().chars[charTierID(gi.def)], tier)
	st := ts.orig
	if tier != "" {
		st = loadTiers().Tiers[tier]
		for i, f := range forms {
			cc := newCharCompiler()
			cc.playerNo = c.playerNo
			in := f.Activa
			be, err := cc.fullExpression(&in, VT_Bool)
			if err != nil {
				LogMessage("Tiers: condición inválida en la forma %d de %s (%q): %v (se ignoran esa forma y las siguientes)", i+1, charTierID(gi.def), f.Activa, err)
				break
			}
			if f.Sube <= 0 {
				f.Sube = 1
			}
			ts.forms = append(ts.forms, tierForm{def: f, cond: be})
		}
	}
	gi.data.life, gi.data.attack, gi.data.defence = st.Vida, st.Ataque, st.Defensa
	gi.attackBase, gi.defenceBase = st.Ataque, st.Defensa
	c.lifeMax = st.Vida
	if tier != "" {
		LogMessage("Tier %s para P%d (%s): vida %d, ataque %d, defensa %d, %d formas superiores", tier, c.playerNo+1, charTierID(gi.def), st.Vida, st.Ataque, st.Defensa, len(ts.forms))
	} else {
		LogMessage("Tier pendiente para P%d (%s): se usan sus valores originales (vida %d, ataque %d, defensa %d)", c.playerNo+1, charTierID(gi.def), st.Vida, st.Ataque, st.Defensa)
	}
	tierHUDDirty = true
}

// tierRoundReset: al empezar cada ronda todos vuelven a su forma base (la vida máxima
// la recalcula el motor desde el tier base); si la condición de una forma sigue
// cumpliéndose, el primer tick de la ronda la vuelve a aplicar.
func tierRoundReset() {
	cfg := loadTiers()
	for i := 0; i < MaxSimul*2; i++ {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c := sys.chars[i][0]
		ts := &c.gi().tierSt
		if ts.base == "" {
			continue
		}
		// Localía: en un mapa de su misma serie sube cfg.Localia tiers (tope S). Se decide acá,
		// al empezar la ronda, con el mapa ya cargado; es igual en los dos navegadores porque
		// el mapa y tiers.json (con series y mapas) son iguales y entran en la huella.
		clasico, esClasico := sys.cmdFlags["-clasico"]
		if v, hay := tierClasicoTurnos(); hay {
			clasico, esClasico = v, true
		}
		// el que sigue en pie en la pelea por turnos conserva su daño y no se vuelve a curar
		sigue := sys.tmode[i&1] == TM_Turns && c.roundsExisted() > 0
		home := esClasico || tierIsHome(c)
		// -local 1|2 (Liga Regional): solo ese lado es local, sin importar el mapa.
		if local, hay := sys.cmdFlags["-local"]; hay {
			home = local == fmt.Sprint(i+1)
		}
		ts.extra = 0
		if clasico == fmt.Sprint(i+1) {
			ts.extra = cfg.ClasicoBonus
		}
		ts.home = home
		ts.eff = ts.base
		if home {
			ts.eff = tierRaise(ts.base, cfg.Localia)
		}
		st := tierStatsFor(ts.eff, home)
		st.Ataque, st.Defensa = st.Ataque+ts.extra, st.Defensa+ts.extra
		ts.cur, ts.level = ts.eff, 0
		if !sigue {
			ts.curada = 0
		}
		gi := c.gi()
		gi.data.life, gi.data.attack, gi.data.defence = st.Vida, st.Ataque, st.Defensa
		gi.attackBase, gi.defenceBase = st.Ataque, st.Defensa
		if sigue && c.life > 0 {
			c.life = Max(1, Min(st.Vida, st.Vida-(c.lifeMax-c.life)))
		}
		c.lifeMax = st.Vida
		if home {
			LogMessage("Localía: P%d (%s) juega de local en %s: tier %s→%s (vida %d, ataque %d, defensa %d)",
				c.playerNo+1, charTierID(gi.def), tierStageID(), ts.base, ts.eff, st.Vida, st.Ataque, st.Defensa)
		}
	}
	tierHUDDirty = true
}

// tierStatsFor son las estadísticas de un tier; el local suma además localiaBonus.
func tierStatsFor(tier string, home bool) tierStats {
	cfg := loadTiers()
	st := cfg.Tiers[tier]
	if home {
		st.Vida += cfg.LocaliaBonus.Vida
		st.Ataque += cfg.LocaliaBonus.Ataque
		st.Defensa += cfg.LocaliaBonus.Defensa
	}
	return st
}

// tierStageID es el nombre del .def del mapa actual, en minúsculas y sin extensión.
func tierStageID() string {
	if sys.stage == nil {
		return ""
	}
	d := filepath.ToSlash(sys.stage.def)
	b := filepath.Base(d)
	return strings.ToLower(strings.TrimSuffix(b, filepath.Ext(b)))
}

func tierNormSeries(s string) string { return strings.ToLower(strings.TrimSpace(s)) }

// tierIsHome: la serie del personaje coincide con la del mapa. Sin serie (personaje o mapa
// que no figura en tiers.json) no hay localía.
func tierIsHome(c *Char) bool {
	cfg := loadTiers()
	if cfg.err != nil || cfg.Localia <= 0 {
		return false
	}
	ms := tierNormSeries(cfg.Mapas[tierStageID()])
	if ms == "" {
		return false
	}
	return tierNormSeries(cfg.Series[charTierID(c.gi().def)]) == ms
}

// tierFormsTick se ejecuta una vez por tick, después de los estados de los personajes.
// Solo trabaja para personajes con formas registradas (evaluar 1–3 expresiones).
func tierFormsTick() {
	diagTick()
	rescateTick()
	for i := 0; i < MaxSimul*2; i++ {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c := sys.chars[i][0]
		ts := &c.gi().tierSt
		// Sin formas registradas no hay nada que evaluar; un personaje derrotado no cambia de forma.
		if ts.base == "" || len(ts.forms) == 0 || c.scf(SCF_ko) || c.life <= 0 {
			continue
		}
		level := 0
		for k := len(ts.forms) - 1; k >= 0; k-- {
			if ts.forms[k].cond.evalB(c) {
				level = k + 1
				break
			}
		}
		if level > 0 && ts.forms[level-1].def.SinBonusPropio {
			c.attackMul = [4]float32{1, 1, 1, 1}
			c.customDefense = 1
		}
		if level == ts.level {
			continue
		}
		up := 0
		for k := 0; k < level; k++ {
			up += ts.forms[k].def.Sube
		}
		up = min(up, ts.topeSube)
		newTier := tierRaise(ts.eff, up)
		oldSt, newSt := tierStatsFor(ts.cur, ts.home), tierStatsFor(newTier, ts.home)
		oldMax, oldLife := c.lifeMax, c.life
		newSt.Ataque, newSt.Defensa = newSt.Ataque+ts.extra, newSt.Defensa+ts.extra
		delta := newSt.Vida - oldSt.Vida
		c.lifeMax = Max(1, c.lifeMax+delta)
		// Conservar el daño acumulado: la vida actual cambia lo mismo que la máxima.
		c.life = Min(c.life+delta, c.lifeMax)
		if c.life < 0 {
			c.life = 0 // reglas normales de derrota del motor
		}
		// Curación al transformarse: sube de forma → recupera curaForma % de la vida máxima nueva.
		// Una sola vez por forma y por ronda (hay formas que se apagan y se vuelven a activar).
		if cura := loadTiers().CuraForma; level > ts.curada && cura > 0 && c.life > 0 {
			ts.curada = level
			c.life = Min(c.lifeMax, c.life+c.lifeMax*int32(cura)/100)
		}
		c.gi().attackBase, c.gi().defenceBase = newSt.Ataque, newSt.Defensa
		nombre := "forma base"
		if level > 0 {
			nombre = ts.forms[level-1].def.Nombre
		}
		LogMessage("Forma: P%d %s (nivel %d→%d) tier %s→%s vida %d/%d→%d/%d ataque %d defensa %d",
			c.playerNo+1, nombre, ts.level, level, ts.cur, newTier, oldLife, oldMax, c.life, c.lifeMax, newSt.Ataque, newSt.Defensa)
		if len(tierFormLog) < 256 {
			tierFormLog = append(tierFormLog, tierFormEvent{P: c.playerNo + 1, Desde: ts.level, Hasta: level, TierDesde: ts.cur, TierHasta: newTier,
				VidaAntes: oldLife, MaxAntes: oldMax, VidaDespues: c.life, MaxDespues: c.lifeMax, Ataque: newSt.Ataque, Defensa: newSt.Defensa})
		}
		ts.level, ts.cur = level, newTier
		tierHUDDirty = true
	}
	if tierHUDDirty {
		tierHUDDirty = false
		tierHUDNotify()
	}
}

// Registro de cambios de forma (para las pruebas; se lee con ?perf=1).
type tierFormEvent struct {
	P, Desde, Hasta                              int
	TierDesde, TierHasta                         string
	VidaAntes, MaxAntes, VidaDespues, MaxDespues int32
	Ataque, Defensa                              int32
}

var tierFormLog []tierFormEvent

// ---- Medición de daño (para las pruebas de tiers; unos pocos sumadores, sin costo apreciable) ----

type tierDmgStat struct {
	hits, base, final    int64 // todos los golpes recibidos
	cleanHits, cleanBase int64 // golpes sin otros modificadores (sin transformación,
	cleanFinal           int64 // sin defensa extra en el suelo, sin tope por vida restante)
}

var tierDmg [MaxPlayerNo]tierDmgStat

func tierDamageLog(attacker, getter *Char, base, final int32, atkMul float32) {
	if base <= 0 || getter.playerNo < 0 || getter.playerNo >= len(tierDmg) {
		return
	}
	d := &tierDmg[getter.playerNo]
	d.hits++
	d.base += int64(base)
	d.final += int64(final)
	if atkMul == 1 && getter.customDefense == 1 && getter.superDefenseMul == 1 &&
		getter.fallDefenseMul == 1 && final < getter.life {
		d.cleanHits++
		d.cleanBase += int64(base)
		d.cleanFinal += int64(final)
	}
}

// ---- Diagnóstico de dibujo (se lee con ?perf=1 en __mugenPerfGo.diag): registra, sin costo
// apreciable, cada vez que cambia lo que decide si un personaje se ve (animación, estado,
// invisibilidad, transparencia, ventana de recorte, ángulo y proyección).
type diagEvent struct {
	T, P, St, Anim        int32
	Inv, NilAnim, Ang     bool
	Trans                 int32
	A0, A1                int32
	W0, W1, W2, W3        float32
	Proj                  int32
	Pri                   int32
	Sg, Sn                int32
	PX, PY                float32
	Scx, Scy              float32
	FG, FN                int32 // sprite que pide el fotograma actual de la animación
	SprNil, Dead          bool  // sin sprite / sprite sin textura ni forma de obtenerla
	SW, SH                int32
	NoDraw, BackupNil, HP bool  // lo que decidiría el dibujo: sin sprite visible (tras el respaldo), sin respaldo, en pausa de golpe
	DG, DN                int32 // sprite que se dibujaría
}

var (
	diagLog  []diagEvent
	diagLast [MaxPlayerNo]diagEvent
)

func diagTick() {
	if len(diagLog) >= 1200 { // se conservan los últimos 600 eventos
		diagLog = append([]diagEvent(nil), diagLog[len(diagLog)-600:]...)
	}
	for i := 0; i < MaxSimul*2; i++ {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c := sys.chars[i][0]
		e := diagEvent{T: int32(sys.tickCount), P: int32(i + 1), St: c.ss.no, Anim: c.animNo, Inv: c.asf(ASF_invisible), NilAnim: c.anim == nil,
			Ang: c.csf(CSF_angledraw), Trans: int32(c.trans), A0: c.alpha[0], A1: c.alpha[1],
			W0: c.window[0], W1: c.window[1], W2: c.window[2], W3: c.window[3], Proj: int32(c.projection), Pri: c.sprPriority,
			PX: c.pos[0], PY: c.pos[1], Scx: c.size.xscale, Scy: c.size.yscale}
		if c.anim != nil {
			if int(c.anim.curelem) >= 0 && int(c.anim.curelem) < len(c.anim.frames) {
				if f := c.anim.curFrame(); f != nil {
					e.FG, e.FN = int32(f.Group), int32(f.Number)
				}
			}
			sp := c.anim.spr
			e.SprNil = sp == nil
			if sp != nil {
				e.Sg, e.Sn = int32(sp.Group), int32(sp.Number)
				e.SW, e.SH = int32(sp.Size[0]), int32(sp.Size[1])
				e.Dead = sp.Tex == nil && !sp.hasLazy() && sp.coldepth <= 8
			}
		}
		if c.anim != nil {
			an := c.anim
			if c.animNo >= 0 && c.anim.spr == nil && c.animBackup != nil {
				an = c.animBackup
			}
			e.BackupNil = c.animBackup == nil
			e.HP = c.hitPause()
			e.NoDraw = an.spr == nil || (an.spr.Tex == nil && !an.spr.hasLazy() && an.spr.coldepth <= 8)
			if an.spr != nil {
				e.DG, e.DN = int32(an.spr.Group), int32(an.spr.Number)
			}
		} else {
			e.NoDraw = true
		}
		l := diagLast[i]
		if e.St == l.St && e.Anim == l.Anim && e.Inv == l.Inv && e.NilAnim == l.NilAnim && e.Ang == l.Ang && e.Trans == l.Trans &&
			e.A0 == l.A0 && e.W0 == l.W0 && e.W1 == l.W1 && e.W2 == l.W2 && e.W3 == l.W3 && e.Proj == l.Proj && e.Pri == l.Pri && e.Scx == l.Scx && e.Scy == l.Scy && e.FG == l.FG && e.FN == l.FN && e.SprNil == l.SprNil && e.Dead == l.Dead && e.NoDraw == l.NoDraw && e.HP == l.HP && e.DG == l.DG && e.DN == l.DN {
			continue
		}
		diagLast[i] = e
		diagLog = append(diagLog, e)
	}
}

func diagTail() []diagEvent {
	if len(diagLog) > 600 {
		return diagLog[len(diagLog)-600:]
	}
	return diagLog
}

// MUGEN-ONLINE: red de seguridad. Algunos golpes dejan a un peleador fuera de la pantalla (o
// invisible) para siempre y el combate no puede seguir. Si pasa varios segundos así, vuelve
// parado al centro.
const (
	rescateFuera     = 5 * 60  // ticks fuera de la pantalla
	rescateInvisible = 10 * 60 // ticks sin dibujarse (algunas técnicas lo hacen un rato a propósito)
)

// Golpes que no entran: si pasan muchos segundos sin que nadie pierda vida, los dos vuelven parados.
const rescateSinDano = 20 * 60

var (
	rescateT     [MaxSimul * 2]struct{ fuera, invisible int }
	rescateVidas [MaxSimul * 2]int32
	sinDanoT     int
)

func rescateEstancado(ancho float32) {
	cambio := false
	for i := range rescateVidas {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		if v := sys.chars[i][0].life; v != rescateVidas[i] {
			rescateVidas[i], cambio = v, true
		}
	}
	if cambio {
		sinDanoT = 0
		return
	}
	if sinDanoT++; sinDanoT < rescateSinDano {
		return
	}
	sinDanoT = 0
	LogMessage("Rescate: 20 segundos sin daño, los peleadores vuelven a sus lugares")
	for i := range rescateVidas {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c := sys.chars[i][0]
		if c.life <= 0 || c.scf(SCF_standby) || c.scf(SCF_disabled) {
			continue
		}
		lado := float32(-80)
		if i%2 == 1 {
			lado = 80
		}
		c.setBindTime(0)
		c.selfState(0, -1, -1, 1, "")
		c.vel = [3]float32{}
		c.setPosX((sys.cam.ScreenPos[0]+ancho/2+lado)/c.localscl, true)
		c.setPosY(0, true)
	}
}

func rescateTick() {
	// fuera del combate (presentación, KO, festejo) no se cuenta nada
	if sys.roundState() != 2 || sys.cam.Scale <= 0 {
		rescateT = [MaxSimul * 2]struct{ fuera, invisible int }{}
		sinDanoT = 0
		return
	}
	ancho := float32(sys.gameWidth) / sys.cam.Scale
	alto := float32(sys.gameHeight) / sys.cam.Scale
	rescateEstancado(ancho)
	for i := 0; i < MaxSimul*2; i++ {
		if len(sys.chars[i]) == 0 || sys.chars[i][0] == nil {
			continue
		}
		c, t := sys.chars[i][0], &rescateT[i]
		if c.life <= 0 || c.scf(SCF_standby) || c.scf(SCF_disabled) {
			t.fuera, t.invisible = 0, 0
			continue
		}
		x, y := c.screenPosX(), c.screenPosY()
		if x < -60 || x > ancho+60 || y < -alto || y > 2*alto {
			t.fuera++
		} else {
			t.fuera = 0
		}
		if c.asf(ASF_invisible) || c.anim == nil {
			t.invisible++
		} else {
			t.invisible = 0
		}
		if t.fuera < rescateFuera && t.invisible < rescateInvisible {
			continue
		}
		t.fuera, t.invisible = 0, 0
		LogMessage("Rescate: P%d estaba fuera de la pantalla (estado %d, x %.0f y %.0f): vuelve al centro", c.playerNo+1, c.ss.no, x, y)
		c.setBindTime(0)
		c.selfState(0, -1, -1, 1, "")
		c.vel = [3]float32{}
		c.setPosX((sys.cam.ScreenPos[0]+ancho/2)/c.localscl, true)
		c.setPosY(0, true)
	}
}

// MUGEN-ONLINE: algunas técnicas congelan el reloj (TimerFreeze, pausas larguísimas) o no dejan
// terminar el round (RoundNotOver), y el combate queda colgado. Con límite de tiempo puesto
// (los torneos), ningún round dura para siempre.
func roundWatchdog(s *System) {
	if s.maxRoundTime <= 0 {
		return
	}
	switch {
	case s.intro > s.fightScreen.round.ctrl_time: // presentación que no termina (un personaje esperando al otro)
		s.introTicks++
		if s.introTicks > 45*60 {
			if s.introTicks == 45*60+1 {
				LogMessage("Rescate: presentación colgada, se saltea")
			}
			s.introSkipCall = true // lo mismo que saltearla con un botón
		}
	case s.intro == 0: // peleando: el límite más un minuto de técnicas y pausas
		s.fightTicks++
		if s.fightTicks > s.maxRoundTime+60*60 {
			if s.curRoundTime > 0 {
				LogMessage("Rescate: round colgado, se da por terminado el tiempo")
			}
			s.curRoundTime = 0
			s.supertime, s.pausetime = 0, 0
		}
	case s.intro < 0: // ya hay resultado: un minuto como mucho para festejos
		s.overTicks++
		if s.overTicks > 60*60 {
			LogMessage("Rescate: final de round colgado, se pasa al siguiente")
			s.winskipped = true
			s.supertime, s.pausetime = 0, 0
			s.intro = Min(s.intro, -(s.fightScreen.round.over_waittime + s.fightScreen.round.overTime() + 1))
		}
	}
}
