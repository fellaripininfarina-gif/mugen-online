//go:build js

package main

import (
	"fmt"
	"strings"
	"syscall/js"
)

var webKeyHooks []js.Func // las funciones expuestas al navegador no se pueden liberar

// MUGEN-ONLINE: teclas configurables desde el menú web.
// El navegador guarda la elección del jugador (localStorage) y la pasa al motor
// como -teclas1 "up=ArrowUp,down=ArrowDown,...,a=KeyZ" (KeyboardEvent.code).
// Se aplica sobre la configuración cargada; una acción sin tecla válida conserva
// la que ya tenía.
func applyWebKeyOverrides() {
	for p := 1; p <= 2; p++ {
		val, ok := sys.cmdFlags[fmt.Sprintf("-teclas%d", p)]
		if !ok || val == "" {
			continue
		}
		fmt.Printf("Teclas P%d: %d acciones configuradas por el jugador\n", p, applyWebKeys(p, val))
	}
	registerWebKeyHooks()
}

// applyWebKeys aplica "accion=Code,..." a la configuración del jugador p (1 o 2) y devuelve cuántas acciones cambió.
func applyWebKeys(p int, val string) int {
	if p < 1 || p > len(sys.keyConfig) {
		return 0
	}
	kc := &sys.keyConfig[p-1]
	applied := 0
	for _, pair := range strings.Split(val, ",") {
		kv := strings.SplitN(pair, "=", 2)
		if len(kv) != 2 {
			continue
		}
		k, found := jsCodeToKeyLUT[strings.TrimSpace(kv[1])]
		if !found {
			continue
		}
		code := int(k)
		switch strings.ToLower(strings.TrimSpace(kv[0])) {
		case "up":
			kc.dU = code
		case "down":
			kc.dD = code
		case "left":
			kc.dL = code
		case "right":
			kc.dR = code
		case "a":
			kc.bA = code
		case "b":
			kc.bB = code
		case "c":
			kc.bC = code
		case "x":
			kc.bX = code
		case "y":
			kc.bY = code
		case "z":
			kc.bZ = code
		case "start":
			kc.bS = code
		case "d":
			kc.bD = code
		case "w":
			kc.bW = code
		default:
			continue
		}
		applied++
	}
	return applied
}

// registerWebKeyHooks expone al navegador lo que necesita el menú de controles de la pelea (web/pausa.js):
//
//	__mugenAplicarTeclas(jugador, "accion=Code,...") cambia las teclas con la pelea en curso;
//	__mugenPausa(true|false) pausa o reanuda; devuelve false si no se puede (online: los dos jugadores van sincronizados).
func registerWebKeyHooks() {
	if webKeyHooks != nil {
		return
	}
	aplicar := js.FuncOf(func(this js.Value, args []js.Value) any {
		if len(args) < 2 {
			return 0
		}
		return applyWebKeys(args[0].Int(), args[1].String())
	})
	pausa := js.FuncOf(func(this js.Value, args []js.Value) any {
		if sys.netConnection != nil || len(args) < 1 {
			return false
		}
		sys.paused = args[0].Truthy()
		return true
	})
	webKeyHooks = []js.Func{aplicar, pausa}
	g := js.Global()
	g.Set("__mugenAplicarTeclas", aplicar)
	g.Set("__mugenPausa", pausa)
}
