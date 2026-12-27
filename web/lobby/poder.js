// SHONEN RIVALS — PODER DORADO: premio al mejor personaje de cada 10 torneos. Módulo puro.
// Cada torneo guarda en torneos/<id>/res cuánto rindió cada participante; el premio se calcula de ahí
// (no se escribe aparte): los torneos se agrupan de a 10 en orden de fecha.
import { indice } from "./ranking.js";

export const TORNEOS_POR_PREMIO = 10;
// Rendimiento en un torneo = índice del ranking que sumó ahí.
export const puntajeTorneo = (delta) => indice(delta);

// torneos: { id: { fecha, tipo, res: { clave: puntaje }, ver: { clave: id de la versión } } }
// Si varios empatan, lo define un mata-mata que se guarda como torneos/poder<tanda>; su campeón se lleva el premio.
export function calcularPoder(torneos) {
	const lista = Object.entries(torneos || {}).filter(([, t]) => t && t.res && t.tipo !== "poder").sort((a, b) => a[1].fecha - b[1].fecha || a[0].localeCompare(b[0]));
	const premios = [], porClave = {};
	let pendiente = null;
	for (let i = 0; i + TORNEOS_POR_PREMIO <= lista.length; i += TORNEOS_POR_PREMIO) {
		const bloque = i / TORNEOS_POR_PREMIO + 1, suma = {}, ver = {};
		for (const [, t] of lista.slice(i, i + TORNEOS_POR_PREMIO))
			for (const [k, x] of Object.entries(t.res)) { suma[k] = (suma[k] || 0) + x; if (t.ver?.[k]) ver[k] = t.ver[k]; }
		const max = Math.max(...Object.values(suma));
		const mejores = Object.keys(suma).filter((k) => suma[k] === max).sort();
		const k = mejores.length === 1 ? mejores[0] : torneos[`poder${bloque}`]?.campeon?.clave;
		if (!k) { pendiente ||= { bloque, empatados: mejores.slice(0, 16).map((c) => ({ clave: c, id: ver[c] || null })) }; continue; }
		premios.push(k);
		porClave[k] = (porClave[k] || 0) + 1;
	}
	return { premios, porClave, jugados: lista.length % TORNEOS_POR_PREMIO, pendiente };
}
