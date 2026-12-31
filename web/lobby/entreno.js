// El gimnasio (pedido del usuario): peleas de verdad que corren solas en un servidor para medir mejor a los
// personajes. No son de ningún torneo ni liga: solo cuentan para subir o bajar de tier. Lógica pura.
import { esperado, revisar } from "./niveles.js";

export const URL_ENTRENO = "https://raw.githubusercontent.com/fellaripininfarina-gif/mugen-online/datos/entreno.json";
export const FALLAS = 3; // con tantas peleas que no terminaron, deja de entrenar

// Los cruces del día: primero los que menos pelearon, contra uno de su mismo tier o el de al lado.
export function cruces(chars, clave, estado, cuantos, azar = Math.random) {
	const por = new Map();
	for (const c of chars) { const k = clave(c); (por.get(k) || por.set(k, []).get(k)).push(c); }
	const jugadas = (k) => estado.p?.[k]?.pj || 0;
	const vivos = [...por.keys()].filter((k) => por.get(k).some((c) => (estado.fallas?.[c.id] || 0) < FALLAS));
	const version = (k) => { const v = por.get(k).filter((c) => (estado.fallas?.[c.id] || 0) < FALLAS); return v[Math.floor(azar() * v.length)]; };
	const out = [], extra = {};
	const orden = () => vivos.map((k) => [k, jugadas(k) + (extra[k] || 0), azar()]).sort((a, b) => a[1] - b[1] || a[2] - b[2]).map((x) => x[0]);
	while (out.length < cuantos && vivos.length > 1) {
		const libres = orden();
		while (libres.length > 1 && out.length < cuantos) {
			const a = version(libres.shift());
			// entre los que siguen en la fila, el primero que esté a un tier o menos
			let i = libres.findIndex((k) => Math.abs(esperado(a.tier, por.get(k)[0].tier) - 0.5) <= 0.15);
			const b = version(libres.splice(i < 0 ? 0 : i, 1)[0]);
			extra[clave(a)] = (extra[clave(a)] || 0) + 1; extra[clave(b)] = (extra[clave(b)] || 0) + 1;
			out.push({ a: a.id, b: b.id, ka: clave(a), kb: clave(b), ta: String(a.tier), tb: String(b.tier) });
		}
	}
	return out;
}

// Suma los resultados (`g`: 1 ganó a, 2 ganó b, 0 empate, null no terminó).
export function juntar(estado, resultados) {
	const p = { ...(estado.p || {}) }, fallas = { ...(estado.fallas || {}) };
	let total = estado.total || 0;
	for (const r of resultados) {
		if (r.g === null) { for (const id of [r.a, r.b]) fallas[id] = (fallas[id] || 0) + 1; continue; }
		delete fallas[r.a]; delete fallas[r.b];
		if (r.g !== 1 && r.g !== 2) continue;
		total += 1;
		for (const [k, mio, suyo, gano] of [[r.ka, r.ta, r.tb, r.g === 1], [r.kb, r.tb, r.ta, r.g === 2]]) {
			const antes = p[k], nuevo = revisar(antes, { n: 1, s: (gano ? 1 : 0) - esperado(mio, suyo) });
			p[k] = { ...nuevo, pj: (antes?.pj || 0) + 1, g: (antes?.g || 0) + (gano ? 1 : 0) };
		}
	}
	return { total, p, fallas };
}
