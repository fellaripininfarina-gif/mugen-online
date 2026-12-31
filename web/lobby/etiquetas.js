// SHONEN RIVALS — ETIQUETAS de las series (la "mística" en los torneos). Módulo puro.
// Se ponen a los 16 torneos y quedan fijas 20 torneos (16, 36, 56…). No suman ni restan nada.
// En cada corte nuevo se juzga SOLO lo que pasó desde el corte anterior: así se puede limpiar la imagen.
export const PRIMER_CORTE = 16, CADA = 20, MIN_PARTICIPACIONES = 4;
export const ETIQUETAS = {
	aura: { icono: "🔥", nombre: "Anime con aura", texto: "Pesado en los torneos: nadie se lo quiere cruzar." },
	frio: { icono: "🥶", nombre: "Pecho frío", texto: "Llega lejos, pero a la hora de la verdad no gana nada." },
	duro: { icono: "🧱", nombre: "Hueso duro", texto: "Casi siempre pasa de grupos." },
	paseo: { icono: "🧳", nombre: "De paseo", texto: "Casi nunca pasa de grupos." },
};

// Etiquetas que no esperan al corte: salen de lo acumulado en el ranking de series y se ven al momento.
export const INSIGNIAS = {
	gigante: { icono: "🗿", nombre: "Gigante", texto: "Tres títulos o más." },
	diminuto: { icono: "🐜", nombre: "Diminuto", texto: "Participó varias veces y nunca pasó de grupos." },
	segundo: { icono: "🥈", nombre: "Eterno segundo", texto: "Perdió dos finales o más y nunca salió campeón." },
};
export function insignias({ tor = 0, cam = 0, camo = 0, sub = 0, subo = 0, cua = 0, semi = 0, fin = 0 }) {
	const titulos = cam + camo, out = [];
	if (titulos >= 3) out.push("gigante");
	if (!titulos && sub + subo >= 2) out.push("segundo");
	if (tor >= MIN_PARTICIPACIONES && !titulos && !Math.max(cua, semi, fin)) out.push("diminuto");
	return out;
}

// Último corte alcanzado con esa cantidad de torneos (0 si todavía no hay ninguno).
export const corte = (torneos) => (torneos < PRIMER_CORTE ? 0 : PRIMER_CORTE + Math.floor((torneos - PRIMER_CORTE) / CADA) * CADA);
export const contarTorneos = (torneos) => Object.values(torneos || {}).filter((t) => t && t.tipo && t.tipo !== "poder" && t.tipo !== "arcade" && t.tipo !== "super" && t.tipo !== "regional" && t.tipo !== "liga" && t.tipo !== "duo" && t.tipo !== "mundial").length;

export const CAMBIOS = { limpio: "✨ Limpió la imagen", mejora: "⬆️ Mejoró", empeora: "⬇️ Empeoró", igual: "➡️ Sigue igual" };
const VALOR = { aura: 4, duro: 3, "": 2, paseo: 1, frio: 0 };
const MALAS = ["frio", "paseo"];

// `s` = { tor, tit (títulos), cua (veces que pasó de grupos) }. Devuelve el id de la etiqueta o "".
export function etiquetaDe({ tor = 0, tit = 0, cua = 0 }) {
	if (tor < MIN_PARTICIPACIONES) return "";
	if (tit && tit / tor >= 0.12) return "aura"; // el doble de lo que le toca por azar (1 de 16)
	if (!tit && cua >= 3) return "frio";
	if (cua / tor >= 0.65) return "duro";
	if (cua / tor <= 0.25) return "paseo";
	return "";
}

export function cambio(antes, ahora) {
	if (!antes && !ahora) return "";
	if (antes === ahora) return "igual";
	if (MALAS.includes(antes) && !MALAS.includes(ahora)) return "limpio";
	return VALOR[ahora] > VALOR[antes] ? "mejora" : "empeora";
}

// `series` = ranking de series (acumulado); `anterior` = lo guardado en el corte anterior (o null).
// Guarda también los acumulados, para poder restar en el corte siguiente.
export function calcularEtiquetas(series, anterior = null) {
	const antes = new Map(Object.values(anterior || {}).map((x) => [x.s, x]));
	return series.map((f) => {
		const total = { tor: f.tor || 0, tit: (f.cam || 0) + (f.camo || 0), cua: Math.max(f.cua || 0, f.semi || 0, f.fin || 0) };
		const a = antes.get(f.nombre);
		const tramo = a ? { tor: total.tor - a.tor, tit: total.tit - a.tit, cua: total.cua - a.cua } : total;
		// con muy pocas participaciones en el tramo no alcanza para juzgar: queda como estaba
		const t = a && tramo.tor < MIN_PARTICIPACIONES ? a.t : etiquetaDe(tramo);
		return { s: f.nombre, t, c: anterior ? cambio(a?.t || "", t) : "", ...total };
	});
}
