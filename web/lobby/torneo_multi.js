// MUGEN Online — torneo con amigos (2 a 4 jugadores humanos + personajes de la computadora).
// Módulo puro (sin DOM ni red): lo usa lobby.js y lo prueban los tests de Node.
//
// - El anfitrión arma el cuadro (crearCuadroMulti) y es el único que lo modifica; se guarda como JSON
//   en torneos/<id>/cuadro. Los jugadores solo informan el resultado de SUS combates (torneos/<id>/res).
// - Combate de un humano contra la computadora: se juega en su navegador contra la IA del motor.
// - Combate entre dos humanos: se juega online 1vs1 entre ellos.
// - Combates entre dos personajes de la computadora: los resuelve simularCombate al abrirse la ronda.
// - Tamaños: 4 u 8 participantes (los humanos ocupan lugares al azar; el resto lo completa la computadora).

import { competidores, simularCombate, nRondas, nombreRonda } from "./torneo.js";
export { competidores, nRondas, nombreRonda };

export const NOMBRE = "TORNEO CON AMIGOS";
export const MAX_HUMANOS = 4;
export const TAMANOS = [4, 8];

function mezclar(arr, rng) {
	const a = arr.slice();
	for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rng() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
	return a;
}

const ficha = (c, extra) => ({ id: c.id, nombre: c.name, tier: c.tier ?? null, vida: c.vida, ataque: c.ataque, defensa: c.defensa, retrato: c.retrato || null, formas: (c.formas || []).length, uid: null, jugador: null, repetido: false, ...extra });

// humanos: [{ uid, name, charId }] (2 a 4). chars: catálogo de roster.json.
export function crearCuadroMulti({ chars, humanos, size = 8, rng = Math.random }) {
	if (!TAMANOS.includes(size)) throw new Error("Tamaño de torneo no soportado: " + size);
	if (humanos.length < 2 || humanos.length > MAX_HUMANOS) throw new Error("Un torneo con amigos necesita de 2 a 4 jugadores");
	if (humanos.length > size) throw new Error("Hay más jugadores que lugares en el cuadro");
	const porId = new Map(chars.map((c) => [c.id, c]));
	for (const h of humanos) if (!porId.has(h.charId)) throw new Error("El personaje elegido por " + h.name + " no existe en el catálogo");
	const part = new Array(size).fill(null);
	const lugares = mezclar([...Array(size).keys()], rng);
	for (const h of humanos) part[lugares.shift()] = ficha(porId.get(h.charId), { uid: h.uid, jugador: h.name });
	// Rivales de la computadora: personajes que nadie eligió, mientras alcance el catálogo.
	const usados = new Set(humanos.map((h) => h.charId));
	const otros = chars.filter((c) => !usados.has(c.id));
	let pool = mezclar(otros, rng);
	const usadosIA = new Map();
	for (const i of lugares) {
		let repetido = false;
		if (!pool.length) { pool = mezclar(otros.length ? otros : chars, rng); repetido = true; }
		const c = pool.shift();
		const n = (usadosIA.get(c.id) || 0) + 1;
		usadosIA.set(c.id, n);
		part[i] = ficha(c, { repetido: repetido || n > 1 });
	}
	const rondas = [];
	for (let r = 0; r < nRondas(size); r++) rondas.push(Array.from({ length: size >> (r + 1) }, () => ({ ganador: null, jugado: false, simulado: false })));
	const t = { v: 2, id: Date.now().toString(36) + Math.floor(rng() * 1e6).toString(36), nombre: NOMBRE, size, part, rondas, ronda: 0, estado: "en_curso" };
	avanzar(t, rng);
	return t;
}

const esHumano = (t, i) => i !== null && i !== undefined && !!t.part[i].uid;

// Combates de la ronda actual que todavía no tienen ganador y en los que juega al menos un humano.
export function pendientes(t) {
	if (t.estado !== "en_curso") return [];
	const out = [];
	t.rondas[t.ronda].forEach((mt, m) => {
		if (mt.ganador !== null) return;
		const [a, b] = competidores(t, t.ronda, m);
		if (a === null || b === null) return;
		out.push({ ronda: t.ronda, m, a, b, clave: `${t.ronda}_${m}`, humanos: [a, b].filter((i) => esHumano(t, i)).map((i) => t.part[i].uid) });
	});
	return out;
}

// Próximo combate de un jugador: { ronda, m, a, b, clave, yo, rival, contraHumano } o null.
export function proximoDe(t, uid) {
	const p = pendientes(t).find((x) => x.humanos.includes(uid));
	if (!p) return null;
	const yo = t.part[p.a].uid === uid ? p.a : p.b;
	const rival = yo === p.a ? p.b : p.a;
	return { ...p, yo, rival, contraHumano: esHumano(t, rival) };
}

// ¿Sigue vivo en el cuadro? (no perdió ningún combate)
export function sigueEnCarrera(t, uid) {
	const idx = t.part.findIndex((p) => p.uid === uid);
	if (idx < 0) return false;
	for (let r = 0; r < t.rondas.length; r++) {
		for (let m = 0; m < t.rondas[r].length; m++) {
			const mt = t.rondas[r][m];
			if (mt.ganador === null) continue;
			const [a, b] = competidores(t, r, m);
			if ((a === idx || b === idx) && mt.ganador !== idx) return false;
		}
	}
	return true;
}

// Resuelve los combates de computadora contra computadora de la ronda actual y, si ya no queda
// ninguno con humanos sin jugar, pasa a la ronda siguiente (o termina el torneo).
export function avanzar(t, rng = Math.random) {
	while (t.estado === "en_curso") {
		const r = t.ronda;
		t.rondas[r].forEach((mt, m) => {
			if (mt.ganador !== null) return;
			const [a, b] = competidores(t, r, m);
			if (a === null || b === null || esHumano(t, a) || esHumano(t, b)) return;
			const res = simularCombate(t.part[a], t.part[b], rng);
			mt.ganador = res.ganador === "a" ? a : b;
			mt.simulado = true;
			mt.vidas = [res.vidaA, res.vidaB];
		});
		if (t.rondas[r].some((mt) => mt.ganador === null)) return t;
		if (r === t.rondas.length - 1) { t.estado = "fin"; return t; }
		t.ronda++;
	}
	return t;
}

// Registra el ganador (índice en part) de un combate de la ronda actual y avanza.
// Devuelve false si el resultado no corresponde (combate ya resuelto o ganador ajeno).
export function registrar(t, ronda, m, ganador, rng = Math.random) {
	if (t.estado !== "en_curso" || ronda !== t.ronda) return false;
	const mt = t.rondas[ronda] && t.rondas[ronda][m];
	if (!mt || mt.ganador !== null) return false;
	const [a, b] = competidores(t, ronda, m);
	if (ganador !== a && ganador !== b) return false;
	mt.ganador = ganador;
	mt.jugado = true;
	avanzar(t, rng);
	return true;
}

// Campeón (índice en part) o null.
export const campeon = (t) => (t.estado === "fin" ? t.rondas[t.rondas.length - 1][0].ganador : null);
