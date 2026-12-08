//go:build js

package main

import "syscall/js"

// MUGEN-ONLINE: web/audio.js llama a __mugenSetAudio(maestro, música, efectos,
// voces, interfaz, ambiente) al cambiar un control; no hay sondeo por cuadro.
func init() {
	js.Global().Set("__mugenSetAudio", js.FuncOf(func(this js.Value, a []js.Value) interface{} {
		v := [6]float64{100, 100, 100, 100, 100, 100}
		for i := 0; i < len(a) && i < 6; i++ {
			if a[i].Type() == js.TypeNumber {
				v[i] = a[i].Float()
			}
		}
		setAudioLevels(v[0], v[1], v[2], v[3], v[4], v[5])
		return nil
	}))
	if au := js.Global().Get("__mugenAudio"); au.Type() == js.TypeObject {
		if f := au.Get("apply"); f.Type() == js.TypeFunction {
			au.Call("apply")
		}
	}
}
