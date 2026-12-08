package main

// MUGEN-ONLINE: volumen por categoría (preferencia local de cada jugador; no se
// sincroniza en línea). Se aplica en el mezclador existente: SoundEffect.Stream
// multiplica por audioBusGain y Bgm.UpdateVolume por audioMusicGain, así que el
// cambio alcanza también a los sonidos que ya suenan, sin otro sistema de audio.

import (
	"math"
	"sync/atomic"
)

const (
	busSfx uint8 = iota
	busVoice
	busUI
	busAmbient
	busCount
)

// Ganancias 0..1 guardadas como bits de float32 (las lee el hilo de audio).
var (
	audioMaster atomic.Uint32
	audioMusic  atomic.Uint32
	audioBuses  [busCount]atomic.Uint32
)

func init() {
	one := math.Float32bits(1)
	audioMaster.Store(one)
	audioMusic.Store(one)
	for i := range audioBuses {
		audioBuses[i].Store(one)
	}
}

func pctGain(p float64) uint32 {
	if p != p || p < 0 {
		p = 0
	} else if p > 100 {
		p = 100
	}
	return math.Float32bits(float32(p / 100))
}

func audioBusGain(b uint8) float32 {
	if b >= busCount {
		b = busSfx
	}
	return math.Float32frombits(audioMaster.Load()) * math.Float32frombits(audioBuses[b].Load())
}

func audioMusicGain() float64 {
	return float64(math.Float32frombits(audioMaster.Load())) * float64(math.Float32frombits(audioMusic.Load()))
}

// setAudioLevels recibe porcentajes 0..100: maestro, música, efectos, voces,
// interfaz, ambiente.
func setAudioLevels(master, music, sfx, voice, ui, amb float64) {
	audioMaster.Store(pctGain(master))
	audioMusic.Store(pctGain(music))
	audioBuses[busSfx].Store(pctGain(sfx))
	audioBuses[busVoice].Store(pctGain(voice))
	audioBuses[busUI].Store(pctGain(ui))
	audioBuses[busAmbient].Store(pctGain(amb))
	sys.bgm.UpdateVolume()
}
