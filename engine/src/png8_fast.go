package main

// MUGEN-ONLINE: decodificador rápido de PNG de 8 bits con paleta (formato 10 de SFF v2)
// para los sprites diferidos. Devuelve sólo los índices de color (la paleta se aplica
// en el shader, igual que con image/png), reutilizando todos sus buffers entre
// llamadas: el inflador de deflate, las filas y la salida. image/png creaba en cada
// sprite un lector zlib con su diccionario de 32 KB, un bufio y la imagen, y esa
// basura disparaba el recolector de memoria de Go en plena pelea. Tampoco verifica
// CRC ni Adler-32 (los datos vienen del zip ya verificado por sha256 al descargarse).
// Si el PNG no es de 8 bits con paleta y sin entrelazado, devuelve ok=false y quien
// llama usa image/png como antes.

import (
	"bytes"
	"compress/flate"
	"encoding/binary"
	"io"
)

var png8 struct {
	fr   io.ReadCloser
	br   bytes.Reader
	idat []byte
	row  []byte
	out  []byte
}

// decodePNG8 devuelve los índices (w*h bytes). El slice es válido hasta la próxima llamada.
func decodePNG8(data []byte) (pix []byte, w, h int, ok bool) {
	if len(data) < 33 || string(data[:8]) != "\x89PNG\r\n\x1a\n" {
		return nil, 0, 0, false
	}
	p := 8
	var idat []byte
	nIdat := 0
	png8.idat = png8.idat[:0]
	for p+12 <= len(data) {
		n := int(binary.BigEndian.Uint32(data[p:]))
		typ := string(data[p+4 : p+8])
		if n < 0 || p+12+n > len(data) {
			return nil, 0, 0, false
		}
		c := data[p+8 : p+8+n]
		switch typ {
		case "IHDR":
			if n < 13 {
				return nil, 0, 0, false
			}
			w, h = int(binary.BigEndian.Uint32(c)), int(binary.BigEndian.Uint32(c[4:]))
			if c[8] != 8 || c[9] != 3 || c[10] != 0 || c[11] != 0 || c[12] != 0 {
				return nil, 0, 0, false
			}
		case "IDAT":
			if nIdat == 0 {
				idat = c
			} else {
				if nIdat == 1 {
					png8.idat = append(png8.idat, idat...)
				}
				png8.idat = append(png8.idat, c...)
				idat = png8.idat
			}
			nIdat++
		case "IEND":
			p = len(data)
			continue
		}
		p += 12 + n
	}
	if w <= 0 || h <= 0 || w > 16384 || h > 16384 || len(idat) < 2 {
		return nil, 0, 0, false
	}
	// encabezado zlib: método deflate, sin diccionario
	if idat[0]&0x0f != 8 || idat[1]&0x20 != 0 || (uint(idat[0])<<8|uint(idat[1]))%31 != 0 {
		return nil, 0, 0, false
	}
	png8.br.Reset(idat[2:])
	if png8.fr == nil {
		png8.fr = flate.NewReader(&png8.br)
	} else if err := png8.fr.(flate.Resetter).Reset(&png8.br, nil); err != nil {
		return nil, 0, 0, false
	}
	stride := w + 1
	if cap(png8.row) < 2*stride {
		png8.row = make([]byte, 2*stride)
	}
	if cap(png8.out) < w*h {
		png8.out = make([]byte, w*h)
	}
	out := png8.out[:w*h]
	cur, prev := png8.row[:stride], png8.row[stride:2*stride]
	for i := range prev {
		prev[i] = 0
	}
	for y := 0; y < h; y++ {
		if _, err := io.ReadFull(png8.fr, cur); err != nil {
			return nil, 0, 0, false
		}
		f, r, u := cur[0], cur[1:], prev[1:]
		switch f {
		case 0:
		case 1:
			for i := 1; i < w; i++ {
				r[i] += r[i-1]
			}
		case 2:
			for i := 0; i < w; i++ {
				r[i] += u[i]
			}
		case 3:
			r[0] += u[0] >> 1
			for i := 1; i < w; i++ {
				r[i] += byte((int(r[i-1]) + int(u[i])) >> 1)
			}
		case 4:
			r[0] += u[0] // paeth(0, up, 0) = up
			for i := 1; i < w; i++ {
				a, b, c := int(r[i-1]), int(u[i]), int(u[i-1])
				pa, pb, pc := b-c, a-c, a+b-2*c
				if pa < 0 {
					pa = -pa
				}
				if pb < 0 {
					pb = -pb
				}
				if pc < 0 {
					pc = -pc
				}
				if pa <= pb && pa <= pc {
					r[i] += byte(a)
				} else if pb <= pc {
					r[i] += byte(b)
				} else {
					r[i] += byte(c)
				}
			}
		default:
			return nil, 0, 0, false
		}
		copy(out[y*w:], r)
		cur, prev = prev, cur
	}
	return out, w, h, true
}
