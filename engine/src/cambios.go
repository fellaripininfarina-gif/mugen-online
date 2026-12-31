package main

// MUGEN-ONLINE (pedido del usuario): cambios durante el 5 contra 5 de la Liga. En la pelea por turnos cada
// peleador se carga recién cuando cae el anterior, así que entre pelea y pelea se puede reordenar a los que
// faltan y meter a uno del banco. La lista elegida trae los titulares primero (-titulares 5) y después el banco.
// `cambiosOrig[lado][puesto]` = qué integrante (orden de sus -p) ocupa ese puesto ahora.

import (
	"fmt"
	"strconv"
	"strings"
)

var (
	cambiosOrig  [2][]int
	cambiosBase  [2][][2]int // la selección tal como se armó
	cambiosLog   []string    // "ronda:lado:i.i.i" de lo aplicado, para repetir la pelea igual
	cambiosCaras [2]bool     // hay que volver a armar las fotos de los que vienen
)

func cambiosIntegrante(lado, puesto int) int {
	if o := cambiosOrig[lado&1]; puesto >= 0 && puesto < len(o) {
		return o[puesto]
	}
	return puesto
}

// cambiosNuevoOrden: los puestos ya jugados (y el que sigue en la cancha) no se tocan.
func cambiosNuevoOrden(actual, pedido []int, fijos int) []int {
	fijos = int(Clamp(int32(fijos), 0, int32(len(actual))))
	nuevo := append([]int{}, actual[:fijos]...)
	usado := make(map[int]bool, len(actual))
	for _, x := range nuevo {
		usado[x] = true
	}
	for _, x := range append(append([]int{}, pedido...), actual...) {
		if x >= 0 && x < len(actual) && !usado[x] {
			nuevo = append(nuevo, x)
			usado[x] = true
		}
	}
	return nuevo
}

// El pedido grabado de una pelea anterior (-cambios "ronda:lado:i.i.i;...").
func cambiosGrabado(flag string, ronda int32, lado int) []int {
	pre := fmt.Sprintf("%d:%d:", ronda, lado)
	for _, x := range strings.Split(flag, ";") {
		if !strings.HasPrefix(x, pre) {
			continue
		}
		var out []int
		for _, n := range strings.Split(strings.TrimPrefix(x, pre), ".") {
			if v, err := strconv.Atoi(n); err == nil {
				out = append(out, v)
			}
		}
		return out
	}
	return nil
}

// aplicarCambios corre al terminar cada pelea, antes de cargar al que entra.
func aplicarCambios(s *System, ronda int32) {
	grabado := s.cmdFlags["-cambios"]
	for lado := 0; lado < 2; lado++ {
		if s.tmode[lado] != TM_Turns {
			continue
		}
		pedido := cambiosPedido(lado)
		if grabado != "" {
			pedido = cambiosGrabado(grabado, ronda, lado)
		}
		if len(pedido) == 0 {
			continue
		}
		s.selMutex.Lock()
		if cambiosBase[lado] == nil {
			cambiosBase[lado] = append([][2]int{}, s.sel.selected[lado]...)
			for i := range cambiosBase[lado] {
				cambiosOrig[lado] = append(cambiosOrig[lado], i)
			}
		}
		fijos := int(s.wins[lado^1])
		if !s.effectiveLoss[lado] {
			fijos++ // el que ganó sigue en la cancha
		}
		nuevo := cambiosNuevoOrden(cambiosOrig[lado], pedido, fijos)
		if fmt.Sprint(nuevo) != fmt.Sprint(cambiosOrig[lado]) && len(nuevo) == len(s.sel.selected[lado]) {
			for k, o := range nuevo {
				s.sel.selected[lado][k] = cambiosBase[lado][o]
			}
			cambiosOrig[lado] = nuevo
			cambiosCaras[lado] = true
			txt := make([]string, len(nuevo))
			for k, o := range nuevo {
				txt[k] = strconv.Itoa(o)
			}
			cambiosLog = append(cambiosLog, fmt.Sprintf("%d:%d:%s", ronda, lado, strings.Join(txt, ".")))
		}
		s.selMutex.Unlock()
	}
	cambiosPublicar(s)
}
