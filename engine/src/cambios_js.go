//go:build js

package main

import "syscall/js"

// El pedido que deja el botón CAMBIO de la página: window.__mugenCambio = [ordenLado1, ordenLado2].
func cambiosPedido(lado int) []int {
	p := js.Global().Get("__mugenCambio")
	if p.Type() != js.TypeObject {
		return nil
	}
	l := p.Index(lado)
	if l.Type() != js.TypeObject {
		return nil
	}
	out := make([]int, l.Length())
	for i := range out {
		out[i] = l.Index(i).Int()
	}
	p.SetIndex(lado, js.Null())
	return out
}

// window.__mugenTurnos = { orden: [[...],[...]], pos: [puesto en la cancha de cada lado] }
func cambiosPublicar(s *System) {
	orden := js.Global().Get("Array").New(2)
	for lado := 0; lado < 2; lado++ {
		a := js.Global().Get("Array").New()
		s.selMutex.RLock()
		n := len(s.sel.selected[lado])
		s.selMutex.RUnlock()
		for i := 0; i < n; i++ {
			a.Call("push", cambiosIntegrante(lado, i))
		}
		orden.SetIndex(lado, a)
	}
	o := js.Global().Get("Object").New()
	o.Set("orden", orden)
	o.Set("pos", js.ValueOf([]any{int(s.wins[1]), int(s.wins[0])}))
	js.Global().Set("__mugenTurnos", o)
}
