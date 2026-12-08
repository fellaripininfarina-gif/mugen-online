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

// png8Dec decodifica un PNG8 fila por fila; puede detenerse y seguir después
// (decodificación por partes de los sprites grandes en el tiempo libre).
type png8Dec struct {
	fr        io.ReadCloser
	br        bytes.Reader
	idatBuf   []byte
	row       []byte
	out       []byte
	w, h, y   int
	cur, prev []byte
}

// png8 es el decodificador compartido para decodificar de una sola vez.
var png8 png8Dec

// start analiza los chunks y prepara el inflado. out se reutiliza si alcanza.
func (d *png8Dec) start(data []byte) bool {
	if len(data) < 33 || string(data[:8]) != "\x89PNG\r\n\x1a\n" {
		return false
	}
	p := 8
	var idat []byte
	nIdat := 0
	w, h := 0, 0
	d.idatBuf = d.idatBuf[:0]
	for p+12 <= len(data) {
		n := int(binary.BigEndian.Uint32(data[p:]))
		typ := string(data[p+4 : p+8])
		if n < 0 || p+12+n > len(data) {
			return false
		}
		c := data[p+8 : p+8+n]
		switch typ {
		case "IHDR":
			if n < 13 {
				return false
			}
			w, h = int(binary.BigEndian.Uint32(c)), int(binary.BigEndian.Uint32(c[4:]))
			if c[8] != 8 || c[9] != 3 || c[10] != 0 || c[11] != 0 || c[12] != 0 {
				return false
			}
		case "IDAT":
			if nIdat == 0 {
				idat = c
			} else {
				if nIdat == 1 {
					d.idatBuf = append(d.idatBuf, idat...)
				}
				d.idatBuf = append(d.idatBuf, c...)
				idat = d.idatBuf
			}
			nIdat++
		case "IEND":
			p = len(data)
			continue
		}
		p += 12 + n
	}
	if w <= 0 || h <= 0 || w > 16384 || h > 16384 || len(idat) < 2 {
		return false
	}
	// encabezado zlib: método deflate, sin diccionario
	if idat[0]&0x0f != 8 || idat[1]&0x20 != 0 || (uint(idat[0])<<8|uint(idat[1]))%31 != 0 {
		return false
	}
	d.br.Reset(idat[2:])
	if d.fr == nil {
		d.fr = flate.NewReader(&d.br)
	} else if err := d.fr.(flate.Resetter).Reset(&d.br, nil); err != nil {
		return false
	}
	stride := w + 1
	if cap(d.row) < 2*stride {
		d.row = make([]byte, 2*stride)
	}
	if cap(d.out) < w*h {
		d.out = make([]byte, w*h)
	}
	d.out = d.out[:w*h]
	d.cur, d.prev = d.row[:stride], d.row[stride:2*stride]
	for i := range d.prev {
		d.prev[i] = 0
	}
	d.w, d.h, d.y = w, h, 0
	return true
}

// rows decodifica hasta n filas más. Devuelve done=true al terminar la imagen.
func (d *png8Dec) rows(n int) (done, ok bool) {
	w := d.w
	for ; n > 0 && d.y < d.h; n-- {
		cur, prev := d.cur, d.prev
		if _, err := io.ReadFull(d.fr, cur); err != nil {
			return false, false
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
			return false, false
		}
		copy(d.out[d.y*w:], r)
		d.cur, d.prev = prev, cur
		d.y++
	}
	return d.y >= d.h, true
}

// decodePNG8 devuelve los índices (w*h bytes). El slice es válido hasta la próxima llamada.
func decodePNG8(data []byte) (pix []byte, w, h int, ok bool) {
	if !png8.start(data) {
		return nil, 0, 0, false
	}
	if done, ok := png8.rows(png8.h); !done || !ok {
		return nil, 0, 0, false
	}
	return png8.out, png8.w, png8.h, true
}
