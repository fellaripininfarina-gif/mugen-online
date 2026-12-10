//go:build js

package main

// MUGEN-ONLINE: transporte de netplay para el navegador.
//
// La página (web/lobby/netplay.js) abre un RTCDataChannel confiable y ordenado entre
// los dos jugadores y lo expone como window.__mugenNet:
//
//	ready() bool                  canal abierto
//	send(Uint8Array)              envía bytes
//	listen(onData, onClose)       registra callbacks (entrega lo que llegó antes)
//
// Acá se envuelve como net.Conn (flujo de bytes), así el netcode original de
// Ikemen (netplay.go) funciona sin cambios sobre WebRTC.

import (
	"errors"
	"io"
	"net"
	"sync"
	"syscall/js"
	"time"
)

func webNetBridge() js.Value {
	v := js.Global().Get("__mugenNet")
	if v.IsUndefined() || v.IsNull() {
		return js.Undefined()
	}
	return v
}

func webNetAvailable() bool { return !webNetBridge().IsUndefined() }

var (
	webConnMu  sync.Mutex
	webConnCur *webConn
)

func webNetDial() (net.Conn, error) {
	b := webNetBridge()
	if b.IsUndefined() {
		return nil, errors.New("sin canal web")
	}
	if !b.Call("ready").Bool() {
		return nil, errors.New("canal web no listo")
	}
	webConnMu.Lock()
	defer webConnMu.Unlock()
	if webConnCur != nil && !webConnCur.isClosed() {
		return webConnCur, nil
	}
	c := newWebConn(b)
	webConnCur = c
	return c, nil
}

// newWebConn envuelve un canal de la página (bridge) como net.Conn.
func newWebConn(b js.Value) *webConn {
	c := &webConn{bridge: b, notify: make(chan struct{}, 1)}
	c.onData = js.FuncOf(func(this js.Value, args []js.Value) any {
		u8 := args[0]
		n := u8.Get("length").Int()
		tmp := make([]byte, n)
		js.CopyBytesToGo(tmp, u8)
		c.mu.Lock()
		c.buf = append(c.buf, tmp...)
		c.mu.Unlock()
		c.wake()
		return nil
	})
	c.onClose = js.FuncOf(func(this js.Value, args []js.Value) any {
		c.mu.Lock()
		c.closed = true
		c.mu.Unlock()
		c.wake()
		return nil
	})
	b.Call("listen", c.onData, c.onClose)
	return c
}

// MUGEN-ONLINE: 2vs2. La página expone en __mugenNet:
//
//	multi: true, slot: jugador local (0..3), players: 4,
//	peers: [{slot, bridge}]  (anfitrión: un canal por invitado; invitado: solo el del anfitrión)
//	remotes: [jugadores] (opcional) los jugadores humanos remotos. Sin esto se esperan las entradas
//	de todos los lugares menos el propio; con esto (arcade cooperativo: P2 es la IA) solo las de esos.
func webNetMulti() (slot, players int, peers []*netPeer, remotes []int, ok bool) {
	b := webNetBridge()
	if b.IsUndefined() || !b.Get("multi").Truthy() {
		return 0, 0, nil, nil, false
	}
	slot, players = b.Get("slot").Int(), b.Get("players").Int()
	if rs := b.Get("remotes"); rs.Truthy() {
		for i := 0; i < rs.Length(); i++ {
			remotes = append(remotes, rs.Index(i).Int())
		}
	}
	ps := b.Get("peers")
	for i := 0; i < ps.Length(); i++ {
		p := ps.Index(i)
		br := p.Get("bridge")
		for !br.Call("ready").Bool() {
			time.Sleep(50 * time.Millisecond)
		}
		peers = append(peers, &netPeer{slot: p.Get("slot").Int(), conn: newWebConn(br)})
	}
	return slot, players, peers, remotes, true
}

func webNetIsMulti() bool {
	b := webNetBridge()
	return !b.IsUndefined() && b.Get("multi").Truthy()
}

type webConn struct {
	bridge          js.Value
	onData, onClose js.Func
	mu              sync.Mutex
	buf             []byte
	closed          bool
	readDeadline    time.Time
	notify          chan struct{}
}

type webTimeout struct{}

func (webTimeout) Error() string   { return "i/o timeout" }
func (webTimeout) Timeout() bool   { return true }
func (webTimeout) Temporary() bool { return true }

func (c *webConn) wake() {
	select {
	case c.notify <- struct{}{}:
	default:
	}
}

func (c *webConn) isClosed() bool {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.closed
}

func (c *webConn) Read(p []byte) (int, error) {
	for {
		c.mu.Lock()
		if len(c.buf) > 0 {
			n := copy(p, c.buf)
			c.buf = c.buf[n:]
			c.mu.Unlock()
			return n, nil
		}
		if c.closed {
			c.mu.Unlock()
			return 0, io.EOF
		}
		dl := c.readDeadline
		c.mu.Unlock()
		if dl.IsZero() {
			<-c.notify
			continue
		}
		wait := time.Until(dl)
		if wait <= 0 {
			return 0, webTimeout{}
		}
		t := time.NewTimer(wait)
		select {
		case <-c.notify:
			t.Stop()
		case <-t.C:
		}
	}
}

func (c *webConn) Write(p []byte) (int, error) {
	if c.isClosed() {
		return 0, io.ErrClosedPipe
	}
	u8 := js.Global().Get("Uint8Array").New(len(p))
	js.CopyBytesToJS(u8, p)
	if ok := c.bridge.Call("send", u8); !ok.Bool() {
		return 0, io.ErrClosedPipe
	}
	return len(p), nil
}

// Close no cierra el canal WebRTC (lo administra la página); sólo deja de usar
// esta conexión. La página decide cuándo cortar.
func (c *webConn) Close() error {
	c.mu.Lock()
	c.closed = true
	c.mu.Unlock()
	c.wake()
	webConnMu.Lock()
	if webConnCur == c {
		webConnCur = nil
	}
	webConnMu.Unlock()
	return nil
}

type webAddr struct{}

func (webAddr) Network() string { return "webrtc" }
func (webAddr) String() string  { return "webrtc" }

func (c *webConn) LocalAddr() net.Addr  { return webAddr{} }
func (c *webConn) RemoteAddr() net.Addr { return webAddr{} }
func (c *webConn) SetDeadline(t time.Time) error {
	return c.SetReadDeadline(t)
}
func (c *webConn) SetReadDeadline(t time.Time) error {
	c.mu.Lock()
	c.readDeadline = t
	c.mu.Unlock()
	c.wake() // que un Read en espera recalcule su plazo
	return nil
}
func (c *webConn) SetWriteDeadline(time.Time) error { return nil }

// loadingYield cede al loop de eventos del navegador (ver loading() en script.go).
func loadingYield() { time.Sleep(2 * time.Millisecond) }
