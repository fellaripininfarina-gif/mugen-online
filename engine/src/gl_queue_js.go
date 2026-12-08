//go:build js

// MUGEN-ONLINE: cola de comandos WebGL.
//
// Cada llamada de Go a JavaScript (syscall/js) cuesta varios microsegundos y deja
// basura en el heap de Go (argumentos encajados en interfaces). El motor hace
// ~900 llamadas WebGL por fotograma en una pelea, así que en vez de cruzar a JS una
// vez por llamada, las llamadas frecuentes (estado, uniforms, buffers, draws) se
// anotan en un arreglo de enteros de 32 bits y se ejecutan todas juntas en JS con
// una sola llamada: al final del fotograma (SwapBuffers) o justo antes de cualquier
// llamada WebGL que no pasa por la cola (crear objetos, subir texturas, leer
// píxeles, consultas), así el orden de los comandos es exactamente el mismo.
//
// Formato: código de operación seguido de sus argumentos (enteros con signo como
// int32, flotantes como bits de float32, objetos y ubicaciones de uniforms como sus
// handles). Los datos de buffers/arrays de uniforms van en línea, rellenados a 4 bytes.
package main

import (
	"math"
	"syscall/js"
	"unsafe"
)

var (
	glQ       []uint32
	glQRun    js.Value // función JS que ejecuta la cola
	glQObjs   js.Value // handle -> objeto WebGL (espejo de glObjs del lado de JS)
	glQLocs   js.Value // handle -> WebGLUniformLocation
	glQBuf    js.Value // Uint8Array donde se copia la cola
	glQBufCap int
)

const glQRunner = `
let buf = null, u8 = null, i32 = null, f32 = null;
return function (src, n) {
	if (src.buffer !== buf) { buf = src.buffer; u8 = new Uint8Array(buf); i32 = new Int32Array(buf); f32 = new Float32Array(buf); }
	const g = gl;
	let p = 0, nb = 0, t = 0;
	while (p < n) {
		switch (i32[p++]) {
		case 1: g.bindBuffer(i32[p], O[i32[p + 1]] || null); p += 2; break;
		case 2: t = i32[p]; nb = i32[p + 2]; p += 3; g.bufferData(t, u8.subarray(p * 4, p * 4 + nb), i32[p - 2]); p += (nb + 3) >> 2; break;
		case 3: t = i32[p]; nb = i32[p + 2]; p += 3; g.bufferSubData(t, i32[p - 2], u8.subarray(p * 4, p * 4 + nb)); p += (nb + 3) >> 2; break;
		case 4: g.bindVertexArray(O[i32[p++]] || null); break;
		case 5: g.enableVertexAttribArray(i32[p++]); break;
		case 6: g.disableVertexAttribArray(i32[p++]); break;
		case 7: g.vertexAttribPointer(i32[p], i32[p + 1], i32[p + 2], i32[p + 3] !== 0, i32[p + 4], i32[p + 5]); p += 6; break;
		case 8: t = i32[p + 1];
			if (t === 2) g.vertexAttrib2f(i32[p], f32[p + 2], f32[p + 3]);
			else if (t === 3) g.vertexAttrib3f(i32[p], f32[p + 2], f32[p + 3], f32[p + 4]);
			else g.vertexAttrib4f(i32[p], f32[p + 2], f32[p + 3], f32[p + 4], f32[p + 5]);
			p += 2 + t; break;
		case 9: g.activeTexture(i32[p++]); break;
		case 10: g.bindTexture(i32[p], O[i32[p + 1]] || null); p += 2; break;
		case 11: g.texParameteri(i32[p], i32[p + 1], i32[p + 2]); p += 3; break;
		case 12: g.pixelStorei(i32[p], i32[p + 1]); p += 2; break;
		case 13: g.useProgram(O[i32[p++]] || null); break;
		case 14: g.uniform1i(L[i32[p]], i32[p + 1]); p += 2; break;
		case 15: g.uniform1f(L[i32[p]], f32[p + 1]); p += 2; break;
		case 16: g.uniform2f(L[i32[p]], f32[p + 1], f32[p + 2]); p += 3; break;
		case 17: g.uniform3f(L[i32[p]], f32[p + 1], f32[p + 2], f32[p + 3]); p += 4; break;
		case 18: g.uniform4f(L[i32[p]], f32[p + 1], f32[p + 2], f32[p + 3], f32[p + 4]); p += 5; break;
		case 19: nb = i32[p + 1]; g.uniform1fv(L[i32[p]], f32.subarray(p + 2, p + 2 + nb)); p += 2 + nb; break;
		case 20: nb = i32[p + 1]; g.uniform4fv(L[i32[p]], f32.subarray(p + 2, p + 2 + nb)); p += 2 + nb; break;
		case 21: nb = i32[p + 1]; g.uniformMatrix3fv(L[i32[p]], false, f32.subarray(p + 2, p + 2 + nb)); p += 2 + nb; break;
		case 22: nb = i32[p + 1]; g.uniformMatrix4fv(L[i32[p]], false, f32.subarray(p + 2, p + 2 + nb)); p += 2 + nb; break;
		case 23: g.drawArrays(i32[p], i32[p + 1], i32[p + 2]); p += 3; break;
		case 24: g.drawElements(i32[p], i32[p + 1], i32[p + 2], i32[p + 3]); p += 4; break;
		case 25: g.enable(i32[p++]); break;
		case 26: g.disable(i32[p++]); break;
		case 27: g.depthFunc(i32[p++]); break;
		case 28: g.depthMask(i32[p++] !== 0); break;
		case 29: g.frontFace(i32[p++]); break;
		case 30: g.cullFace(i32[p++]); break;
		case 31: g.blendEquation(i32[p++]); break;
		case 32: g.blendFunc(i32[p], i32[p + 1]); p += 2; break;
		case 33: g.scissor(i32[p], i32[p + 1], i32[p + 2], i32[p + 3]); p += 4; break;
		case 34: g.viewport(i32[p], i32[p + 1], i32[p + 2], i32[p + 3]); p += 4; break;
		case 35: g.clear(i32[p++]); break;
		case 36: g.bindFramebuffer(i32[p], O[i32[p + 1]] || null); p += 2; break;
		case 37: g.blitFramebuffer(i32[p], i32[p + 1], i32[p + 2], i32[p + 3], i32[p + 4], i32[p + 5], i32[p + 6], i32[p + 7], i32[p + 8], i32[p + 9]); p += 10; break;
		case 38: g.bindRenderbuffer(i32[p], O[i32[p + 1]] || null); p += 2; break;
		default: throw new Error("cola WebGL: operación desconocida " + i32[p - 1] + " en " + (p - 1));
		}
	}
};`

func glQInit(ctx js.Value) {
	glQObjs = js.Global().Get("Array").New()
	glQObjs.SetIndex(0, js.Null())
	glQLocs = js.Global().Get("Array").New()
	glQRun = js.Global().Get("Function").New("gl", "O", "L", glQRunner).Invoke(ctx, glQObjs, glQLocs)
	glQ = make([]uint32, 0, 1<<14)
}

func glF(f float32) uint32 { return math.Float32bits(f) }
func glB(b bool) uint32 {
	if b {
		return 1
	}
	return 0
}
func glQ1(op, a uint32)    { glQ = append(glQ, op, a) }
func glQ2(op, a, b uint32) { glQ = append(glQ, op, a, b) }

// glQData anota una operación con datos en línea: op, a, b, len(bytes), datos.
func glQData(op, a, b uint32, data []byte) {
	n := len(data)
	glQ = append(glQ, op, a, b, uint32(n))
	start := len(glQ)
	words := (n + 3) >> 2
	for i := 0; i < words; i++ {
		glQ = append(glQ, 0)
	}
	if n > 0 {
		copy(unsafe.Slice((*byte)(unsafe.Pointer(&glQ[start])), words*4), data)
	}
}

// glQFloats anota op, ubicación, cantidad y los flotantes.
func glQFloats(op uint32, loc int32, values []float32) {
	glQ = append(glQ, op, uint32(loc), uint32(len(values)))
	for _, v := range values {
		glQ = append(glQ, math.Float32bits(v))
	}
}

// glFlush ejecuta en JS todo lo anotado en la cola.
func glFlush() {
	n := len(glQ)
	if n == 0 {
		return
	}
	b := unsafe.Slice((*byte)(unsafe.Pointer(&glQ[0])), n*4)
	if n*4 > glQBufCap {
		c := 1 << 16
		for c < n*4 {
			c *= 2
		}
		glQBuf = js.Global().Get("Uint8Array").New(c)
		glQBufCap = c
	}
	js.CopyBytesToJS(glQBuf, b)
	glQ = glQ[:0]
	glQRun.Invoke(glQBuf, n)
}
