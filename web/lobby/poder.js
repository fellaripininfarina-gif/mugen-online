// SHONEN RIVALS — PODER DORADO: premio al mejor personaje de cada 10 torneos. Módulo puro.
// Cada torneo guarda en torneos/<id>/res cuánto rindió cada participante; el premio se calcula de ahí
// (no se escribe aparte): los torneos se agrupan de a 10 en orden de fecha.
import { indice } from "./ranking.js";

export const TORNEOS_POR_PREMIO = 10;
// Índice del ranking de ese torneo y, para desempatar, sus puntos (nunca llegan a 1000 en 10 torneos).
export const puntajeTorneo = (delta) => indice(delta) * 1000 + (delta.pts || 0);

// torneos: { id: { fecha, res: { clave: puntaje } } }
export function calcularPoder(torneos) {
	const lista = Object.entries(torneos || {}).filter(([, t]) => t && t.res).sort((a, b) => a[1].fecha - b[1].fecha || a[0].localeCompare(b[0]));
	const premios = [], porClave = {};
	for (let i = 0; i + TORNEOS_POR_PREMIO <= lista.length; i += TORNEOS_POR_PREMIO) {
		const suma = {}, ultimo = {};
		lista.slice(i, i + TORNEOS_POR_PREMIO).forEach(([, t], n) => {
			for (const [k, x] of Object.entries(t.res)) { suma[k] = (suma[k] || 0) + x; ultimo[k] = n; }
		});
		// empate total: el que jugó más cerca del final de la tanda
		const [k] = Object.keys(suma).sort((a, b) => suma[b] - suma[a] || ultimo[b] - ultimo[a] || a.localeCompare(b));
		premios.push(k);
		porClave[k] = (porClave[k] || 0) + 1;
	}
	return { premios, porClave, jugados: lista.length % TORNEOS_POR_PREMIO };
}
