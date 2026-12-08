package main

// MUGEN-ONLINE: sprites diferidos.
//
// Cargar un personaje grande (Gojo: ~2700 sprites) decodificaba cada PNG y lo subía
// a la GPU durante la carga: decenas de segundos y cientos de MB de memoria. En la
// web, readV2 guarda los datos comprimidos (setLazy) y el sprite se decodifica la
// primera vez que se dibuja (getTex). Además, al final de cada cuadro se decodifican
// unos pocos pendientes con un presupuesto de tiempo chico (warmLazySprites), así
// casi ninguno llega sin preparar a su primer uso y la pelea no se frena.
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

// Presupuesto por cuadro para preparar sprites pendientes en segundo plano.
const lazyWarmBudget = 2 * time.Millisecond

var lazyPending []*Sprite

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
			s.decodeLazy()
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

// warmLazySprites prepara sprites pendientes hasta agotar el presupuesto del cuadro.
func warmLazySprites() {
	if len(lazyPending) == 0 {
		return
	}
	start := time.Now()
	n := 0
	for len(lazyPending) > 0 {
		s := lazyPending[len(lazyPending)-1]
		lazyPending[len(lazyPending)-1] = nil
		lazyPending = lazyPending[:len(lazyPending)-1]
		if s.Tex == nil && s.lazyData != nil {
			s.decodeLazy()
			n++
			if n%2 == 0 && time.Since(start) >= lazyWarmBudget {
				break
			}
		}
	}
	if len(lazyPending) == 0 {
		lazyPending = nil
	}
}
