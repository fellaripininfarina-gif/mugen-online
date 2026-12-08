package main

// MUGEN-ONLINE: sistema de tiers.
//
// La única fuente de verdad es data/tiers.json (content/data/tiers.json en el repo):
// la tabla oficial de cada tier y el tier asignado a cada personaje. El lobby muestra
// los mismos valores porque build/roster.py los copia de ese archivo al generar
// roster.json; no hay otra copia de la tabla.
//
// Cómo encaja con la fórmula del motor (char.go, computeDamage):
//
//	daño = daño_base × (attackMul × attackBase/100) ÷ (defenceBase × customDefense × superDefenseMul × fallDefenseMul / 100)
//
// attackBase y defenceBase son los valores [Data] attack/defence del personaje. El tier
// reemplaza SOLO esos valores (y [Data] life), una vez, al cargar el personaje. Todo lo
// demás se multiplica encima, como en MUGEN: AttackMulSet/DefenceMulSet de las
// transformaciones (attackMul/customDefense), la defensa extra en el suelo
// (fall.defence_up), superpausas, etc. Así una transformación de +20 % de ataque da
// 150 × 1,2 = 180 en un tier S, sin aplicarse dos veces. El daño de cada técnica
// (HitDef damage) no se toca.

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"path/filepath"
	"strings"
	"sync"
)

type tierStats struct {
	Vida    int32 `json:"vida"`
	Ataque  int32 `json:"ataque"`
	Defensa int32 `json:"defensa"`
}

type tierConfig struct {
	Orden      []string             `json:"orden"`
	Tiers      map[string]tierStats `json:"tiers"`
	Personajes map[string]*string   `json:"personajes"`
	hash       string
	err        error
}

var (
	tiersOnce sync.Once
	tiersCfg  tierConfig
)

const tiersFile = "data/tiers.json"

func loadTiers() *tierConfig {
	tiersOnce.Do(func() {
		txt, err := LoadText(tiersFile)
		if err != nil {
			tiersCfg.err = err
			tiersCfg.hash = "sin-tiers"
			LogMessage("Tiers: no se pudo leer %s: %v (se usan los valores de cada personaje)", tiersFile, err)
			return
		}
		sum := sha256.Sum256([]byte(NormalizeNewlines(txt)))
		tiersCfg.hash = hex.EncodeToString(sum[:8])
		if err := json.Unmarshal([]byte(txt), &tiersCfg); err != nil {
			tiersCfg.err = err
			LogMessage("Tiers: %s inválido: %v (se usan los valores de cada personaje)", tiersFile, err)
			return
		}
		LogMessage("Tiers cargados (%d tiers, %d personajes, huella %s)", len(tiersCfg.Tiers), len(tiersCfg.Personajes), tiersCfg.hash)
	})
	return &tiersCfg
}

// tiersHash identifica la tabla y las asignaciones; los dos peers de una partida
// online deben tener exactamente la misma (ver netplay.go).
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

// tierFor devuelve el tier asignado al personaje ("" si está pendiente). En partidas
// locales (no online ni repetición) se admite forzar el tier de un jugador con
// -tier1..-tier4, para pruebas de daño entre tiers con el mismo personaje.
func tierFor(playerNo int, def string) string {
	cfg := loadTiers()
	if cfg.err != nil {
		return ""
	}
	if sys.netConnection == nil && sys.replayFile == nil {
		if v, ok := sys.cmdFlags["-tier"+string(rune('1'+playerNo))]; ok && v != "" {
			if _, ok := cfg.Tiers[strings.ToUpper(v)]; ok {
				return strings.ToUpper(v)
			}
		}
	}
	if t, ok := cfg.Personajes[charTierID(def)]; ok && t != nil {
		if _, ok := cfg.Tiers[strings.ToUpper(*t)]; ok {
			return strings.ToUpper(*t)
		}
		LogMessage("Tiers: %s tiene un tier desconocido %q (queda pendiente)", charTierID(def), *t)
	}
	return ""
}

// applyTierStats fija vida, ataque y defensa base del personaje según su tier.
// Se llama una vez por carga de personaje (también cuando se reutiliza el mismo),
// antes de que empiece la ronda; nunca durante la pelea.
func applyTierStats(c *Char) {
	gi := c.gi()
	// Guardar los valores originales del archivo MUGEN la primera vez, para poder
	// restaurarlos si el personaje se reutiliza con otro tier (o pendiente).
	if !gi.tierOrigSet {
		gi.tierOrig = tierStats{Vida: gi.data.life, Ataque: gi.data.attack, Defensa: gi.data.defence}
		gi.tierOrigSet = true
	}
	tier := tierFor(c.playerNo, gi.def)
	st := gi.tierOrig
	if tier != "" {
		st = loadTiers().Tiers[tier]
	}
	gi.tier = tier
	gi.data.life, gi.data.attack, gi.data.defence = st.Vida, st.Ataque, st.Defensa
	gi.attackBase, gi.defenceBase = st.Ataque, st.Defensa
	c.lifeMax = st.Vida
	if tier != "" {
		LogMessage("Tier %s para P%d (%s): vida %d, ataque %d, defensa %d", tier, c.playerNo+1, charTierID(gi.def), st.Vida, st.Ataque, st.Defensa)
	} else {
		LogMessage("Tier pendiente para P%d (%s): se usan sus valores originales (vida %d, ataque %d, defensa %d)", c.playerNo+1, charTierID(gi.def), st.Vida, st.Ataque, st.Defensa)
	}
}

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
