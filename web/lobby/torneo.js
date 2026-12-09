// MUGEN Online — lógica del modo TORNEO (un jugador contra IA, eliminación directa).
// Módulo puro (sin DOM ni red): lo usa lobby.js y lo prueban los tests de Node.
//
// - El cuadro lo arma crearTorneo y queda fijo: nadie cambia de personaje a mitad del torneo.
// - Los rivales salen del catálogo real (roster.json), con preferencia de dificultad por ronda:
//   cerca del jugador en el cuadro (primeras rondas) pesan los tiers bajos, y en el lado de la
//   final pesan los altos. Es solo una preferencia de generación; nunca reemplaza rivales después.
// - Los combates entre dos IA se resuelven con simularCombate (coherente con vida, ataque,
//   defensa y dificultad del tier); la pelea del jugador se juega en el motor.
// - Tamaños soportados: 2^k con 2 <= tamaño <= 16 (por defecto 8).

export const NOMBRE = "TORNEO DE ARTES MARCIALES";

// Peso de cada tier según qué tan lejos del jugador (en rondas) puede cruzarse con él.
// 0 = primera pelea, 1 = rondas intermedias, 2 = lado de la final.
const PESO = [
	{ S: 0.3, 1: 0.6, 2: 1.0, 3: 2.2, 4: 3.0, 5: 3.2 },
	{ S: 0.8, 1: 1.8, 2: 2.6, 3: 2.2, 4: 1.0, 5: 0.6 },
	{ S: 3.0, 1: 2.6, 2: 1.6, 3: 0.8, 4: 0.3, 5: 0.15 },
];
const PESO_SIN_TIER = 1.5;

const esPotenciaDe2 = (n) => Number.isInteger(n) && n >= 2 && (n & (n - 1)) === 0;
export const nRondas = (size) => Math.log2(size);

export function nombreRonda(size, r) {
	const faltan = nRondas(size) - r; // 1 = final
	if (faltan === 1) return "FINAL";
	if (faltan === 2) return "SEMIFINAL";
	if (faltan === 3) return "CUARTOS DE FINAL";
	return "RONDA " + (r + 1);
}

function mezclar(arr, rng) {
	const a = arr.slice();
	for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rng() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
	return a;
}

function elegirPonderado(items, peso, rng) {
	const total = items.reduce((s, it) => s + peso(it), 0);
	let x = rng() * total;
	for (const it of items) { x -= peso(it); if (x <= 0) return it; }
	return items[items.length - 1];
}

const datos = (c, esJugador) => ({ id: c.id, nombre: c.name, tier: c.tier ?? null, vida: c.vida, ataque: c.ataque, defensa: c.defensa, retrato: c.retrato || null, formas: (c.formas || []).length, esJugador, repetido: false });

// opciones: { chars, jugadorId, size = 8, rng = Math.random }
export function crearTorneo({ chars, jugadorId, size = 8, rng = Math.random }) {
	if (!esPotenciaDe2(size) || size > 16) throw new Error("Tamaño de torneo no soportado: " + size);
	const propio = chars.find((c) => c.id === jugadorId);
	if (!propio) throw new Error("El personaje elegido no existe en el catálogo");
	const k = nRondas(size);
	// Posición del jugador en el cuadro (al azar) y distancia de cada puesto a él, en rondas.
	const pos = Math.floor(rng() * size);
	const etapa = (i) => {
		if (i === pos) return -1;
		let d = 1; // primera ronda en la que podrían cruzarse
		while ((i >> d) !== (pos >> d)) d++;
		return d === k ? 2 : d === 1 ? 0 : 1;
	};
	const part = new Array(size).fill(null);
	part[pos] = datos(propio, true);
	// Catálogo de rivales: distintos al del jugador mientras alcance; si no, se repiten (marcados).
	const otros = chars.filter((c) => c.id !== jugadorId);
	let pool = mezclar(otros, rng);
	const usados = new Map();
	const slots = mezclar([...Array(size).keys()].filter((i) => i !== pos), rng);
	for (const i of slots) {
		let repetido = false;
		if (!pool.length) { pool = otros.length ? otros.slice() : [propio]; repetido = true; }
		const pe = PESO[etapa(i)];
		const c = elegirPonderado(pool, (x) => (x.tier ? pe[x.tier] ?? PESO_SIN_TIER : PESO_SIN_TIER), rng);
		pool = pool.filter((x) => x !== c);
		const p = datos(c, false);
		const n = (usados.get(c.id) || 0) + 1;
		usados.set(c.id, n);
		p.repetido = repetido || n > 1;
		part[i] = p;
	}
	const rondas = [];
	for (let r = 0; r < k; r++) rondas.push(Array.from({ length: size >> (r + 1) }, () => ({ ganador: null, jugado: false, simulado: false })));
	const id = Date.now().toString(36) + Math.floor(rng() * 1e6).toString(36);
	return { v: 1, id, nombre: NOMBRE, size, jugadorId, pos, part, rondas, ronda: 0, estado: "en_curso", dificultad: null };
}

// Índices (en part) de los dos competidores de un combate.
export const competidores = (t, r, m) => {
	const hijo = (rr, mm, lado) => (rr === 0 ? mm * 2 + lado : t.rondas[rr - 1][mm * 2 + lado].ganador);
	return [hijo(r, m, 0), hijo(r, m, 1)];
};

// Próximo combate del jugador: { ronda, m, a, b } o null si terminó/eliminado.
export function proximoCombate(t) {
	if (t.estado !== "en_curso") return null;
	const r = t.ronda;
	for (let m = 0; m < t.rondas[r].length; m++) {
		const [a, b] = competidores(t, r, m);
		if (a === t.pos || b === t.pos) return { ronda: r, m, a, b, rival: a === t.pos ? b : a };
	}
	return null;
}

// Combate entre dos IA: lanzamientos coherentes con vida, ataque, defensa y dificultad.
// Devuelve { ganador: 'a' | 'b', vidaA, vidaB, turnos }. dif: { S: 90, ... } (de roster.json).
export function simularCombate(a, b, dif, rng = Math.random) {
	// "Día" de cada luchador en este combate: ±30 % de rendimiento, para que haya sorpresas.
	const dia = [0.7 + 0.6 * rng(), 0.7 + 0.6 * rng()];
	const habil = (x) => ((dif?.[x.tier] ?? 55) / 100) * (x === a ? dia[0] : dia[1]);
	let va = a.vida || 1000, vb = b.vida || 1000;
	let turnos = 0;
	while (va > 0 && vb > 0 && turnos < 2000) {
		turnos++;
		const golpe = (x, y) => {
			const p = Math.min(0.85, Math.max(0.12, 0.30 + 0.3 * (habil(x) - 0.6 * habil(y))));
			if (rng() >= p) return 0;
			const combo = 1 + 0.5 * habil(x) * rng(); // los tiers altos encadenan más
			return 110 * ((x.ataque || 100) / 100) / ((y.defensa || 100) / 100) * (0.75 + 0.5 * rng()) * combo;
		};
		// iniciativa: quien más ataca (ataque × habilidad) tiene más chances de golpear primero
		const ia = (a.ataque || 100) * habil(a), ib = (b.ataque || 100) * habil(b);
		const primeroA = rng() < ia / (ia + ib);
		if (primeroA) { vb -= golpe(a, b); if (vb > 0) va -= golpe(b, a); }
		else { va -= golpe(b, a); if (va > 0) vb -= golpe(a, b); }
	}
	const ganador = va > 0 ? "a" : vb > 0 ? "b" : rng() < 0.5 ? "a" : "b";
	return { ganador, vidaA: Math.max(0, Math.round(va)), vidaB: Math.max(0, Math.round(vb)), turnos };
}

// Simula todos los combates de la ronda actual donde no juega el jugador.
function simularRonda(t, dif, rng) {
	const r = t.ronda;
	t.rondas[r].forEach((mt, m) => {
		if (mt.ganador !== null) return;
		const [a, b] = competidores(t, r, m);
		if (a === t.pos || b === t.pos) return;
		const res = simularCombate(t.part[a], t.part[b], dif, rng);
		mt.ganador = res.ganador === "a" ? a : b;
		mt.simulado = true;
		mt.vidas = [res.vidaA, res.vidaB];
	});
}

// Registra el resultado del combate del jugador, resuelve a los demás y avanza de ronda.
// gano: true/false. Devuelve el torneo (el mismo objeto, modificado).
export function registrarResultado(t, gano, dif, rng = Math.random) {
	const pc = proximoCombate(t);
	if (!pc) throw new Error("No hay un combate pendiente del jugador");
	const mt = t.rondas[pc.ronda][pc.m];
	mt.ganador = gano ? t.pos : pc.rival;
	mt.jugado = true;
	if (!gano) {
		t.estado = "eliminado";
		// el resto del cuadro se completa para mostrar quién habría salido campeón
		completar(t, dif, rng);
		return t;
	}
	simularRonda(t, dif, rng);
	if (t.ronda === t.rondas.length - 1) { t.estado = "campeon"; return t; }
	t.ronda++;
	simularRonda(t, dif, rng); // los combates de la nueva ronda en los que no juega el jugador
	return t;
}

function completar(t, dif, rng) {
	while (true) {
		simularRonda(t, dif, rng);
		if (t.ronda >= t.rondas.length - 1) break;
		t.ronda++;
	}
}

// Campeón (índice en part) o null.
export function campeon(t) {
	const f = t.rondas[t.rondas.length - 1][0];
	return f.ganador;
}
