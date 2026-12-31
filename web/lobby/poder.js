// SHONEN RIVALS — PREMIOS de cada 10 torneos. Módulo puro.
//  · Poder Dorado: el de mayor índice de la tanda.
//  · Premio de serie: cada serie que participó premia a su personaje de mayor índice.
//  · Más victorias y Más participaciones: uno solo cada uno.
// Se calculan desde torneos/<id> (res: índice, vic: victorias); no se escriben aparte. Si hay empate en
// Poder Dorado, victorias o participaciones, lo define un mata-mata guardado como torneos/<premio><tanda>.
import { indice } from "./ranking.js";

export const TORNEOS_POR_PREMIO = 10;
export const DESEMPATES = { poder: "PODER DORADO", vict: "PREMIO MÁS VICTORIAS", part: "PREMIO MÁS PARTICIPACIONES" };
// La Copa de Leyendas: la juegan los premiados de cada serie y el ganador se lleva La Corona Shonen.
export const COPA = "COPA DE LEYENDAS", CORONA = "LA CORONA SHONEN", MAX_COPA = 64;
const CAMPO = { poder: "poder", vict: "maxv", part: "maxp" };
export const puntajeTorneo = (delta) => indice(delta);

// serieDe: (clave) => nombre de la serie (o "" si no tiene).
export function calcularPremios(torneos, serieDe = () => "") {
	const lista = Object.entries(torneos || {}).filter(([, t]) => t && t.res && t.tipo !== "poder"
		// registros viejos de las partidas online también traen `res`, con otra forma: no son torneos
		&& Object.values(t.res).every((x) => typeof x === "number")).sort((a, b) => a[1].fecha - b[1].fecha || a[0].localeCompare(b[0]));
	const tandas = [], porClave = {}, pendientes = [];
	const dar = (k, campo) => { (porClave[k] ||= { poder: 0, pser: 0, maxv: 0, maxp: 0, corona: 0 }); porClave[k][campo] = (porClave[k][campo] || 0) + 1; };
	for (let i = 0; i + TORNEOS_POR_PREMIO <= lista.length; i += TORNEOS_POR_PREMIO) {
		const n = i / TORNEOS_POR_PREMIO + 1, st = {};
		for (const [, t] of lista.slice(i, i + TORNEOS_POR_PREMIO))
			for (const [k, x] of Object.entries(t.res)) {
				const s = (st[k] ||= { k, idx: 0, v: 0, tor: 0, id: null });
				s.idx += x; s.v += t.vic?.[k] || 0; s.tor++; s.id = t.ver?.[k] || s.id;
			}
		const filas = Object.values(st);
		const mejor = (a, b) => b.idx - a.idx || b.v - a.v || b.tor - a.tor || a.k.localeCompare(b.k);
		const tanda = { n, series: [], poder: null, vict: null, part: null, copa: null };
		const porSerie = new Map();
		for (const s of filas.slice().sort(mejor)) {
			const serie = serieDe(s.k);
			if (serie && !porSerie.has(serie)) porSerie.set(serie, s.k);
		}
		for (const [serie, k] of [...porSerie].sort((a, b) => a[0].localeCompare(b[0]))) { tanda.series.push({ serie, clave: k }); dar(k, "pser"); }
		for (const [premio, valor] of [["poder", (s) => s.idx], ["vict", (s) => s.v], ["part", (s) => s.tor]]) {
			const max = Math.max(...filas.map(valor));
			const top = filas.filter((s) => valor(s) === max).sort(mejor);
			const k = top.length === 1 ? top[0].k : torneos[premio + n]?.campeon?.clave;
			if (!k) { pendientes.push({ premio, bloque: n, empatados: top.slice(0, 16).map((s) => ({ clave: s.k, id: s.id })) }); continue; }
			tanda[premio] = k;
			dar(k, CAMPO[premio]);
		}
		// Copa de Leyendas entre los premiados de serie (si fueran más de 64, los 64 mejores)
		if (tanda.series.length >= 2) {
			const k = torneos["copa" + n]?.campeon?.clave;
			if (k) { tanda.copa = k; dar(k, "corona"); }
			else {
				const premiados = new Set(tanda.series.map((x) => x.clave));
				pendientes.push({ premio: "copa", bloque: n, empatados: filas.filter((s) => premiados.has(s.k)).sort(mejor).slice(0, MAX_COPA).map((s) => ({ clave: s.k, id: s.id })) });
			}
		}
		tandas.push(tanda);
	}
	// el Torneo Classic pesa un poco más: bonus para su campeón y subcampeón (además de cam/sub)
	for (const t of Object.values(torneos || {})) {
		if (t?.tipo !== "classic") continue;
		if (t.campeon?.clave) dar(t.campeon.clave, "camc");
		if (t.sub?.clave) dar(t.sub.clave, "subc");
	}
	pendientes.sort((a, b) => (a.premio === "copa") - (b.premio === "copa")); // primero los empates
	// Torneo Classic: uno por cada tanda de 10, hasta que se juegue
	const classics = tandas.map((t) => t.n).filter((n) => !torneos["clasico" + n]);
	return { tandas, porClave, pendientes, classics, jugados: lista.length % TORNEOS_POR_PREMIO };
}
