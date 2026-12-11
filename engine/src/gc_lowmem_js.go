//go:build js

package main

import "syscall/js"

// MUGEN-ONLINE: la página marca window.__mugenMemBaja cuando el navegador dice que la PC tiene poca memoria
// (main.js). Ahí el recolector trabaja con poco margen para no agotar la memoria en plena pelea.
func init() {
	if v := js.Global().Get("__mugenMemBaja"); v.Truthy() {
		gcFightHeadroom = 80 << 20
		gcMinPct = 40
	}
}
