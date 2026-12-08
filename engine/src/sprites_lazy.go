package main

// MUGEN-ONLINE: sprites diferidos.
//
// Cargar un personaje grande (Gojo: ~2700 sprites) decodificaba cada PNG y lo subía
// a la GPU durante la carga: decenas de segundos y cientos de MB de memoria. En la
// web, readV2 guarda los datos comprimidos (setLazy) y el sprite se decodifica la
// primera vez que se dibuja (getTex). Además se decodifican los pendientes en el
// tiempo libre entre fotogramas (warmLazySprites, llamado desde requestIdleCallback
// en system_js.go): nunca dentro del tiempo del fotograma, y sólo los que, según lo
// que vienen tardando, entran en el hueco que queda hasta el próximo refresco. Así
// en una máquina lenta (sin tiempo libre) no se pierden fotogramas: esos sprites se
// preparan cuando aparecen por primera vez.
//
// Los sprites son solo imagen: tamaño y desplazamiento se leen del encabezado como
// antes, así que la lógica del juego (y el netcode) no cambia.

import (
	"bytes"
	"image"
	"image/png"
	"runtime"
	"time"
)

// Solo en la web: ahí todo corre en un único hilo, así que decodificar y crear la
// textura desde el bucle de dibujo es seguro.
var lazySpritesEnabled = runtime.GOOS == "js"

var (
	lazyPending []*Sprite
	lazyBig     []*Sprite // no entraron en el hueco de un fotograma: esperan uno más largo
	// Costo medido por píxel (ns), PNG y RLE/LZ5 por separado (media móvil).
	lazyNsPerPx = [2]float64{25, 6}
	// Estadísticas para el panel de rendimiento (?perf=1).
	lazyStats struct {
		warmN, demandN   int
		warmNs, demandNs int64
		maxDemandNs      int64
	}
)

func lazyKind(s *Sprite) int {
	if s.lazyFmt == 10 {
		return 0
	}
	return 1
}

func lazyEstimate(s *Sprite) time.Duration {
	return time.Duration(lazyNsPerPx[lazyKind(s)] * float64(s.Size[0]) * float64(s.Size[1]))
}

// lazyDecodeTimed decodifica y actualiza la estimación de costo.
func lazyDecodeTimed(s *Sprite) time.Duration {
	k, px := lazyKind(s), float64(s.Size[0])*float64(s.Size[1])
	t := time.Now()
	s.decodeLazy()
	d := time.Since(t)
	if px >= 256 {
		lazyNsPerPx[k] = 0.8*lazyNsPerPx[k] + 0.2*float64(d.Nanoseconds())/px
	}
	return d
}

// Más que esto (estimado) no entra en el hueco libre típico de un fotograma a 60 Hz:
// se decodifica por partes.
const lazyBigCost = 6 * time.Millisecond

// lazyWaiting dice si quedan sprites por preparar en segundo plano.
func lazyWaiting() bool { return len(lazyPending) > 0 || len(lazyBig) > 0 || lazyInc.s != nil }

// Sprite grande (PNG) que se está decodificando por partes, unas filas por hueco libre.
var lazyInc struct {
	d png8Dec
	s *Sprite
}

func (s *Sprite) hasLazy() bool {
	if s == nil || s.Tex != nil {
		return false
	}
	// un enlace cuenta aunque el original ya esté decodificado: getTex lo copia
	return s.lazyData != nil || (s.lazyLink != nil && (s.lazyLink.Tex != nil || s.lazyLink.hasLazy()))
}

func (s *Sprite) setLazy(data []byte, format int) {
	s.lazyData = data
	s.lazyFmt = format
	lazyPending = append(lazyPending, s)
}

// getTex devuelve la textura, decodificando el sprite si todavía estaba diferido.
func (s *Sprite) getTex() Texture {
	if s == nil {
		return nil
	}
	if s.Tex == nil {
		if s.lazyLink != nil {
			s.Tex = s.lazyLink.getTex()
			if s.Tex != nil {
				s.lazyLink = nil
			}
		} else if s.lazyData != nil {
			d := lazyDecodeTimed(s).Nanoseconds()
			lazyStats.demandN++
			lazyStats.demandNs += d
			if d > lazyStats.maxDemandNs {
				lazyStats.maxDemandNs = d
			}
		}
	}
	return s.Tex
}

func (s *Sprite) decodeLazy() {
	data, format := s.lazyData, s.lazyFmt
	s.lazyData = nil
	var px []byte
	switch format {
	case 2:
		px = s.Rle8Decode(data)
	case 3:
		px = s.Rle5Decode(data)
	case 4:
		px = s.Lz5Decode(data)
	case 10:
		// decodificador propio, sin basura (png8_fast.go); image/png si no aplica
		if pix, w, h, ok := decodePNG8(data); ok && w == int(s.Size[0]) && h == int(s.Size[1]) {
			px = pix
			break
		}
		img, err := png.Decode(bytes.NewReader(data))
		if err != nil {
			LogMessage("WARNING: sprite %v,%v: %v", s.Group, s.Number, err)
			return
		}
		pi, ok := img.(*image.Paletted)
		if !ok {
			LogMessage("WARNING: sprite %v,%v: PNG sin paleta", s.Group, s.Number)
			return
		}
		px = pi.Pix
	}
	if len(px) == 0 || int64(len(px)) != int64(s.Size[0])*int64(s.Size[1]) {
		return
	}
	s.Tex = gfx.newTexture(int32(s.Size[0]), int32(s.Size[1]), 8, false)
	s.Tex.SetData(px)
}

// warmLazySprites prepara sprites pendientes sin pasarse del presupuesto: antes de
// cada uno estima cuánto va a tardar y, si no entra en lo que queda, se detiene. Los
// que no entran ni en un presupuesto completo (sprites enormes de súper ataques) van a
// lazyBig y, si son PNG, se decodifican por partes: unas filas en cada hueco libre.
func warmLazySprites(budget time.Duration) {
	if budget <= 0 || !lazyWaiting() {
		return
	}
	deadline := time.Now().Add(budget)
	pop := func(l *[]*Sprite) *Sprite {
		q := *l
		s := q[len(q)-1]
		q[len(q)-1] = nil
		*l = q[:len(q)-1]
		return s
	}
	for len(lazyPending) > 0 {
		s := lazyPending[len(lazyPending)-1]
		if s.Tex != nil || s.lazyData == nil {
			pop(&lazyPending)
			continue
		}
		est := lazyEstimate(s)
		if est > lazyBigCost {
			lazyBig = append(lazyBig, pop(&lazyPending))
			continue
		}
		if time.Now().Add(est).After(deadline) {
			return
		}
		pop(&lazyPending)
		lazyStats.warmNs += lazyDecodeTimed(s).Nanoseconds()
		lazyStats.warmN++
	}
	lazyPending = nil
	// Sprites grandes, por partes.
	for {
		now := time.Now()
		left := deadline.Sub(now)
		if left <= 0 {
			return
		}
		if lazyInc.s == nil {
			if len(lazyBig) == 0 {
				lazyBig = nil
				return
			}
			s := pop(&lazyBig)
			// no PNG o ya preparado: queda para cuando se use (getTex)
			if s.Tex != nil || s.lazyData == nil || s.lazyFmt != 10 {
				continue
			}
			if !lazyInc.d.start(s.lazyData) || lazyInc.d.w != int(s.Size[0]) || lazyInc.d.h != int(s.Size[1]) {
				continue
			}
			lazyInc.s = s
		}
		s := lazyInc.s
		if s.Tex != nil || s.lazyData == nil { // se decodificó entero al usarse
			lazyInc.s = nil
			continue
		}
		perRow := time.Duration(lazyNsPerPx[0] * float64(lazyInc.d.w))
		n := 1
		if perRow > 0 {
			n = int(left / perRow)
		}
		if n < 1 {
			n = 1
		}
		done, ok := lazyInc.d.rows(n)
		lazyStats.warmNs += time.Since(now).Nanoseconds()
		if !ok {
			lazyInc.s = nil // getTex lo intentará con image/png
			continue
		}
		if done {
			s.lazyData = nil
			s.Tex = gfx.newTexture(int32(s.Size[0]), int32(s.Size[1]), 8, false)
			s.Tex.SetData(lazyInc.d.out)
			lazyInc.s = nil
			lazyStats.warmN++
		}
	}
}
