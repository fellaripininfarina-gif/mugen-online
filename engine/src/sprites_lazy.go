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

// lazyWaiting dice si quedan sprites por preparar en segundo plano.
func lazyWaiting() bool { return len(lazyPending) > 0 || len(lazyBig) > 0 }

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
// cada uno estima cuánto va a tardar; si no entra en lo que queda, se detiene, y si no
// entra ni en un presupuesto completo lo deja para un hueco más largo (lazyBig).
func warmLazySprites(budget time.Duration) {
	if budget <= 0 || !lazyWaiting() {
		return
	}
	start := time.Now()
	deadline := start.Add(budget)
	pop := func(l *[]*Sprite) *Sprite {
		q := *l
		s := q[len(q)-1]
		q[len(q)-1] = nil
		*l = q[:len(q)-1]
		return s
	}
	for _, big := range []bool{true, false} {
		l := &lazyPending
		if big {
			l = &lazyBig
		}
		for len(*l) > 0 {
			s := (*l)[len(*l)-1]
			if s.Tex != nil || s.lazyData == nil {
				pop(l)
				continue
			}
			est := lazyEstimate(s)
			if !big && est > budget {
				lazyBig = append(lazyBig, pop(l))
				continue
			}
			if time.Now().Add(est).After(deadline) {
				break
			}
			pop(l)
			lazyStats.warmNs += lazyDecodeTimed(s).Nanoseconds()
			lazyStats.warmN++
		}
	}
	if len(lazyPending) == 0 {
		lazyPending = nil
	}
	if len(lazyBig) == 0 {
		lazyBig = nil
	}
}
