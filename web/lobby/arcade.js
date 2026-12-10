// Arcade: una escalera de 10 peldaños contra la computadora, del tier 5 al tier S.
// Lógica pura (sin DOM ni Firebase) para poder probarla con `node --test`.
//
// Se juega solo (todo en el navegador) o de a dos contra un único enemigo (sala con un amigo; el estado
// vive en rooms/<id>/arc y solo lo escribe el anfitrión). En los dos casos el estado es el mismo objeto:
//   { paso: 1..10, vidas: 0..3, estado: "en_curso" | "victoria" | "fin", rivales: [10 ids], mapas: [10 mapas] }

export const NOMBRE = "Arcade";
export const PASOS = 10;
export const VIDAS = 3;
// Tier de cada peldaño: dos de tier 5, dos de 4, dos de 3, dos de 2, uno de 1 y el jefe final de tier S.
export const TIERES = ["5", "5", "4", "4", "3", "3", "2", "2", "1", "S"];
const ORDEN = { 5: 0, 4: 1, 3: 2, 2: 3, 1: 4, S: 5 };
// Nivel de la IA del motor (1 a 8) por peldaño; contra dos jugadores sube uno.
const NIVELES = [2, 3, 3, 4, 4, 5, 5, 6, 7, 8];

export const nivelIA = (paso, cooperativo) => Math.min(8, NIVELES[Math.max(1, Math.min(PASOS, paso)) - 1] + (cooperativo ? 1 : 0));

const ordenDe = (c) => (c && c.tier != null && ORDEN[String(c.tier)] !== undefined ? ORDEN[String(c.tier)] : -1);

/**
 * Arma los 10 rivales y sus mapas. `chars`: roster (id, tier, serie). `stages`: rutas; `stageSerie(ruta)` da la
 * serie "local" de un mapa (los de la serie del rival se evitan: su +1 de localía desarmaría la escalera).
 * Los personajes sin tier asignado no entran. Si un tier tiene pocos personajes se usa el más cercano
 * (el más difícil si hay empate) y, solo si no queda ninguno sin usar, se repite.
 */
export function crearEscalera({ chars, stages, miId = null, otroId = null, stageSerie = () => null, rng = Math.random }) {
	const elegibles = chars.filter((c) => ordenDe(c) >= 0 && c.id !== miId);
	if (!elegibles.length) throw new Error("No hay personajes con tier para armar el arcade.");
	const usados = new Set();
	const pick = (arr) => arr[Math.floor(rng() * arr.length)];
	const rivales = [];
	for (const t of TIERES) {
		const objetivo = ORDEN[t];
		const candidatos = (libres) => {
			const base = libres ? elegibles.filter((c) => !usados.has(c.id)) : elegibles;
			if (!base.length) return [];
			const dist = (c) => Math.abs(ordenDe(c) - objetivo);
			const mejor = Math.min(...base.map(dist));
			let cerca = base.filter((c) => dist(c) === mejor);
			const dura = cerca.filter((c) => ordenDe(c) > objetivo);
			if (cerca.some((c) => ordenDe(c) < objetivo) && dura.length) cerca = dura; // empate: el más difícil
			return cerca;
		};
		let cand = candidatos(true);
		if (!cand.length) cand = candidatos(false);
		// preferir no enfrentar al personaje del amigo si hay alternativa
		const sinOtro = cand.filter((c) => c.id !== otroId);
		const c = pick(sinOtro.length ? sinOtro : cand);
		usados.add(c.id);
		rivales.push(c);
	}
	// la escalera siempre sube: ordenada por tier (estable, el jefe final queda último)
	rivales.sort((a, b) => ordenDe(a) - ordenDe(b));
	const lista = stages && stages.length ? stages : ["stages/stage0-720.def"];
	let anterior = null;
	const mapas = rivales.map((r) => {
		let cand = lista.filter((s) => s !== anterior && stageSerie(s) !== r.serie);
		if (!cand.length) cand = lista.filter((s) => s !== anterior);
		if (!cand.length) cand = lista;
		anterior = pick(cand);
		return anterior;
	});
	return { rivales: rivales.map((r) => r.id), mapas };
}

export function nuevoEstado(esc) {
	return { paso: 1, vidas: VIDAS, estado: "en_curso", rivales: esc.rivales.slice(), mapas: esc.mapas.slice() };
}

/** Resultado de un combate: `ganador` 0 = ganó el jugador (o la pareja), 1 = perdió, cualquier otro = no terminó. */
export function aplicarResultado(e, ganador) {
	const n = { ...e, rivales: e.rivales.slice(), mapas: e.mapas.slice() };
	if (e.estado !== "en_curso") return n;
	if (ganador === 0) {
		if (e.paso >= PASOS) n.estado = "victoria";
		else n.paso = e.paso + 1;
	} else if (ganador === 1) {
		n.vidas = Math.max(0, e.vidas - 1);
		if (n.vidas === 0) n.estado = "fin";
	}
	return n;
}

export const rivalActual = (e) => e.rivales[e.paso - 1];
export const mapaActual = (e) => e.mapas[e.paso - 1];

// ----- Realtime Database (rooms/<id>/arc): sin arreglos, todo texto o número -----
export const aDb = (e) => ({ paso: e.paso, vidas: e.vidas, estado: e.estado, rivales: e.rivales.join(","), mapas: e.mapas.join(",") });
export function deDb(o) {
	if (!o || typeof o !== "object") return null;
	const rivales = String(o.rivales || "").split(",").filter(Boolean);
	const mapas = String(o.mapas || "").split(",").filter(Boolean);
	if (rivales.length !== PASOS || mapas.length !== PASOS) return null;
	return { paso: o.paso, vidas: o.vidas, estado: o.estado, rivales, mapas };
}
