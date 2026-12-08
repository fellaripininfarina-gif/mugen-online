//go:build js

package main

import (
	"fmt"
	"strings"
)

// MUGEN-ONLINE: teclas configurables desde el menú web.
// El navegador guarda la elección del jugador (localStorage) y la pasa al motor
// como -teclas1 "up=ArrowUp,down=ArrowDown,...,a=KeyZ" (KeyboardEvent.code).
// Se aplica sobre la configuración cargada; una acción sin tecla válida conserva
// la que ya tenía.
func applyWebKeyOverrides() {
	for p := 1; p <= 2; p++ {
		val, ok := sys.cmdFlags[fmt.Sprintf("-teclas%d", p)]
		if !ok || val == "" || p > len(sys.keyConfig) {
			continue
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
		fmt.Printf("Teclas P%d: %d acciones configuradas por el jugador\n", p, applied)
	}
}
