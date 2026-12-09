package main

// MUGEN-ONLINE: netplay de 3 o 4 navegadores (2vs2 online) en estrella.
//
// El anfitrión tiene un canal con cada invitado; cada invitado, uno solo con el
// anfitrión. Es el mismo lockstep del netcode original de Ikemen (netplay.go),
// generalizado de "1 rival" a "N rivales":
//
//   - Fase previa (configuración, semilla, tiempo, carga): el anfitrión habla con
//     todos a la vez mediante hubConn (escribe a todos; lee lo mismo de todos).
//   - Pelea: cada invitado manda sus entradas al anfitrión; el anfitrión las
//     reenvía, marcadas con el jugador, a los demás invitados y manda las suyas a
//     todos. Cada cliente avanza un cuadro solo cuando tiene las entradas de los
//     cuatro, así que las cuatro simulaciones son idénticas.
//
// Formato en pelea: invitado→anfitrión [i16 bits][6×i8 ejes] (sin marcar, -1 = fin);
// anfitrión→invitado [u8 jugador][i16 bits][6×i8 ejes] (-1 = fin, solo el del anfitrión).

import (
	"bytes"
	"io"
	"log"
	"net"
	"sync"
	"time"
)

type netPeer struct {
	slot int
	conn net.Conn
	wmu  sync.Mutex
}

func (p *netPeer) write(b []byte) error {
	p.wmu.Lock()
	defer p.wmu.Unlock()
	_, err := p.conn.Write(b)
	return err
}

// hubConn: el anfitrión ve a todos sus invitados como una sola conexión durante
// la fase previa. Write va a todos; Read devuelve los bytes cuando llegaron de
// todos (en esta fase todos mandan exactamente lo mismo).
type hubConn struct {
	peers   []*netPeer
	pending [][]byte
}

func newHubConn(peers []*netPeer) *hubConn {
	return &hubConn{peers: peers, pending: make([][]byte, len(peers))}
}

func (h *hubConn) Write(p []byte) (int, error) {
	for _, pe := range h.peers {
		if err := pe.write(p); err != nil {
			return 0, err
		}
	}
	return len(p), nil
}

func (h *hubConn) Read(p []byte) (int, error) {
	if len(p) == 0 {
		return 0, nil
	}
	for i, pe := range h.peers {
		for len(h.pending[i]) < len(p) {
			tmp := make([]byte, len(p)-len(h.pending[i]))
			n, err := pe.conn.Read(tmp)
			h.pending[i] = append(h.pending[i], tmp[:n]...)
			if err != nil {
				if n > 0 {
					continue
				}
				return 0, err // incluye el plazo vencido de tryReadU8: lo parcial queda guardado
			}
		}
	}
	first := h.pending[0][:len(p)]
	for i := 1; i < len(h.peers); i++ {
		if !bytes.Equal(first, h.pending[i][:len(p)]) {
			log.Printf("netplay 2vs2: el invitado del jugador %d mandó datos distintos en la sincronización", h.peers[i].slot+1)
		}
	}
	n := copy(p, first)
	for i := range h.pending {
		h.pending[i] = h.pending[i][len(p):]
	}
	return n, nil
}

func (h *hubConn) Close() error {
	for _, pe := range h.peers {
		pe.conn.Close()
	}
	return nil
}
func (h *hubConn) LocalAddr() net.Addr  { return h.peers[0].conn.LocalAddr() }
func (h *hubConn) RemoteAddr() net.Addr { return h.peers[0].conn.RemoteAddr() }
func (h *hubConn) SetDeadline(t time.Time) error {
	for _, pe := range h.peers {
		pe.conn.SetDeadline(t)
	}
	return nil
}
func (h *hubConn) SetReadDeadline(t time.Time) error {
	for _, pe := range h.peers {
		pe.conn.SetReadDeadline(t)
	}
	return nil
}
func (h *hubConn) SetWriteDeadline(t time.Time) error { return nil }

// remotes: los buffers de los rivales (uno en 1vs1).
func (nc *NetConnection) remotes() []int {
	if len(nc.remIns) > 0 {
		return nc.remIns
	}
	return []int{nc.remIn}
}

// minRemote: el rival más atrasado manda (lockstep).
func (nc *NetConnection) minRemoteInpT() int32 {
	r := nc.remotes()
	m := nc.buf[r[0]].inpT
	for _, i := range r[1:] {
		if nc.buf[i].inpT < m {
			m = nc.buf[i].inpT
		}
	}
	return m
}

func (nc *NetConnection) minSenT() int32 {
	m := nc.buf[nc.locIn].senT
	for _, i := range nc.remotes() {
		if nc.buf[i].senT < m {
			m = nc.buf[i].senT
		}
	}
	return m
}

func encodeFrame(dst []byte, nb *NetBuffer, t int32) []byte {
	k := t & (NETBUF_NUM_FRAMES - 1)
	ib := int16(nb.buf[k])
	dst = append(dst, byte(ib), byte(ib>>8))
	for _, a := range nb.axisBuf[k] {
		dst = append(dst, byte(a))
	}
	return dst
}

// waitSpace: espera lugar en el buffer de un jugador (control de flujo).
func (nc *NetConnection) waitSpace(nb *NetBuffer) bool {
	for nb.inpT-nb.curT >= NETBUF_NUM_FRAMES {
		if nc.st != NS_Playing {
			return false
		}
		time.Sleep(time.Millisecond)
	}
	return true
}

func storeFrame(nb *NetBuffer, bits int16, axes []byte) {
	k := nb.inpT & (NETBUF_NUM_FRAMES - 1)
	nb.buf[k] = InputBits(bits)
	for j := range nb.axisBuf[k] {
		nb.axisBuf[k][j] = int8(axes[j])
	}
	nb.inpT++
	nb.senT = nb.inpT
}

func (nc *NetConnection) startMultiPlay() {
	if nc.host {
		nc.startMultiHost()
	} else {
		nc.startMultiGuest()
	}
}

func (nc *NetConnection) startMultiHost() {
	peers := nc.peers
	var wg sync.WaitGroup
	wg.Add(len(peers))
	<-nc.recvEnd
	SafeGo(func() {
		wg.Wait()
		nc.recvEnd <- true
	})
	for _, pe := range peers {
		pe := pe
		SafeGo(func() {
			defer wg.Done()
			nb := &nc.buf[pe.slot]
			hdr := make([]byte, 2)
			ax := make([]byte, 6)
			seenEnd := false
			for nc.st == NS_Playing {
				if _, err := io.ReadFull(pe.conn, hdr); err != nil {
					nc.st = NS_Error
					return
				}
				bits := int16(hdr[0]) | int16(hdr[1])<<8
				if bits < 0 {
					nc.st = NS_Stopped
					seenEnd = true
					break
				}
				if _, err := io.ReadFull(pe.conn, ax); err != nil {
					nc.st = NS_Error
					return
				}
				// reenviar a los demás invitados antes de usarla
				msg := append([]byte{byte(pe.slot)}, hdr...)
				msg = append(msg, ax...)
				for _, o := range peers {
					if o != pe {
						if err := o.write(msg); err != nil {
							nc.st = NS_Error
							return
						}
					}
				}
				if !nc.waitSpace(nb) {
					break
				}
				storeFrame(nb, bits, ax)
			}
			if seenEnd {
				return
			}
			for { // vaciar hasta el fin de este invitado
				if _, err := io.ReadFull(pe.conn, hdr); err != nil {
					return
				}
				if int16(hdr[0])|int16(hdr[1])<<8 < 0 {
					return
				}
				if _, err := io.ReadFull(pe.conn, ax); err != nil {
					return
				}
			}
		})
	}

	sendBuf := &nc.buf[nc.locIn]
	slot := byte(nc.locIn)
	<-nc.sendEnd
	SafeGo(func() {
		nb := sendBuf
		defer func() { nc.sendEnd <- true }()
		msg := make([]byte, 0, 9)
		for nc.st == NS_Playing {
			if nb.senT < nb.inpT {
				msg = encodeFrame(append(msg[:0], slot), nb, nb.senT)
				for _, o := range peers {
					if err := o.write(msg); err != nil {
						nc.st = NS_Error
						return
					}
				}
				nb.senT++
				continue
			}
			time.Sleep(time.Millisecond)
		}
		// El fin del anfitrión va último: después de él no llega nada más a los invitados.
		wg.Wait()
		for _, o := range peers {
			o.write([]byte{slot, 0xFF, 0xFF})
		}
	})
}

func (nc *NetConnection) startMultiGuest() {
	host := nc.peers[0]
	sendBuf := &nc.buf[nc.locIn]
	<-nc.sendEnd
	SafeGo(func() {
		nb := sendBuf
		defer func() { nc.sendEnd <- true }()
		msg := make([]byte, 0, 8)
		for nc.st == NS_Playing {
			if nb.senT < nb.inpT {
				if err := host.write(encodeFrame(msg[:0], nb, nb.senT)); err != nil {
					nc.st = NS_Error
					return
				}
				nb.senT++
				continue
			}
			time.Sleep(time.Millisecond)
		}
		host.write([]byte{0xFF, 0xFF})
	})

	<-nc.recvEnd
	SafeGo(func() {
		defer func() { nc.recvEnd <- true }()
		hdr := make([]byte, 3)
		ax := make([]byte, 6)
		isEnd := func() bool { return int(hdr[0]) == host.slot && int16(hdr[1])|int16(hdr[2])<<8 < 0 }
		for nc.st == NS_Playing {
			if _, err := io.ReadFull(host.conn, hdr); err != nil {
				nc.st = NS_Error
				return
			}
			if isEnd() {
				nc.st = NS_Stopped
				return
			}
			if _, err := io.ReadFull(host.conn, ax); err != nil {
				nc.st = NS_Error
				return
			}
			s := int(hdr[0])
			if s < 0 || s >= len(nc.buf) || s == nc.locIn {
				nc.st = NS_Error
				return
			}
			nb := &nc.buf[s]
			if !nc.waitSpace(nb) {
				break
			}
			storeFrame(nb, int16(hdr[1])|int16(hdr[2])<<8, ax)
		}
		for { // vaciar hasta el fin del anfitrión
			if _, err := io.ReadFull(host.conn, hdr); err != nil || isEnd() {
				return
			}
			if _, err := io.ReadFull(host.conn, ax); err != nil {
				return
			}
		}
	})
}

// multiHandshake: "IKEMENGO" con cada canal (como en 1vs1) y arma la conexión.
func (nc *NetConnection) multiHandshake(host bool, peers []*netPeer) {
	for _, pe := range peers {
		for !nc.isClosing() {
			c := pe.conn
			_ = c.SetDeadline(time.Now().Add(10 * time.Second))
			buf := make([]byte, 8)
			var err error
			if host {
				if _, err = c.Write([]byte("IKEMENGO")); err == nil {
					_, err = io.ReadFull(c, buf)
				}
			} else if _, err = io.ReadFull(c, buf); err == nil {
				_, err = c.Write([]byte("IKEMENGO"))
			}
			_ = c.SetDeadline(time.Time{})
			if err == nil && string(buf) == "IKEMENGO" {
				break
			}
			log.Printf("netplay 2vs2: apretón de manos con el jugador %d fallido, reintentando", pe.slot+1)
			time.Sleep(200 * time.Millisecond)
		}
	}
	if nc.isClosing() {
		return
	}
	nc.peers = peers
	log.Printf("netplay 2vs2: conectado (anfitrión=%v, jugador %d, %d canales)", host, nc.locIn+1, len(peers))
	if host {
		nc.conn = newHubConn(peers)
	} else {
		nc.conn = peers[0].conn
	}
}
