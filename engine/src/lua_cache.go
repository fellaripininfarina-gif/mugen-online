package main

// MUGEN-ONLINE: el código Lua de [Common] Lua (por defecto "loop()") se ejecuta en
// cada fotograma de la pelea. DoString lo analizaba y compilaba 60 veces por segundo
// (parser, buffers, prototipos: CPU y basura para el recolector). Acá se compila una
// sola vez por texto y por estado Lua y se reutiliza la función compilada; ejecutarla
// es lo mismo que hacía DoString (LoadString + PCall).

import lua "github.com/yuin/gopher-lua"

var luaChunkCache struct {
	l *lua.LState
	m map[string]*lua.LFunction
}

func luaDoStringCached(l *lua.LState, src string) error {
	if luaChunkCache.l != l || luaChunkCache.m == nil {
		luaChunkCache.l = l
		luaChunkCache.m = make(map[string]*lua.LFunction)
	}
	fn, ok := luaChunkCache.m[src]
	if !ok {
		var err error
		if fn, err = l.LoadString(src); err != nil {
			return err
		}
		luaChunkCache.m[src] = fn
	}
	l.Push(fn)
	return l.PCall(0, lua.MultRet, nil)
}
