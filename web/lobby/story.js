// Historia "Las Crónicas del Multiverso": lógica pura (sin DOM ni Firebase) para probarla con `node --test`.
//
// Todo sale del catálogo real (roster.json: id, tier, serie) y de web/story.json (textos). No hay una lista de
// personajes escrita acá: al agregar un personaje con tier y serie, aparece solo en su universo.
//
// Estado de la cuenta (users/<uid>/story en Firebase), todo con claves de texto:
//   hechos:    { "<universo>_<tier>_<personaje|eco>": true }   combates ganados
//   libres:    { "<IdPersonaje>": true }                         personajes liberados (tier 4 o más)
//   visitados: { "<universo>": true }
//   aviso:     número de mensajes de Anti-Spiral que ya se mostraron

export const TIERS = ["5", "4", "3", "2", "1", "S"];
export const ORDEN = { 5: 0, 4: 1, 3: 2, 2: 3, 1: 4, S: 5 };
// Dificultad de la IA del motor (1 a 8) según el tier del combate; el cooperativo sube uno. Equivale a 40…90/100.
export const NIVEL_IA = { 5: 3, 4: 4, 3: 5, 2: 6, 1: 7, S: 8 };
export const DIFICULTAD = { 5: 40, 4: 50, 3: 60, 2: 70, 1: 80, S: 90 };
export const GENERICO = "stages/stage0-720.def";
export const MENSAJE_BLOQUEO = "Desbloqueá este personaje derrotándolo en el modo Historia";

const tierOk = (t) => t != null && ORDEN[String(t)] !== undefined;
export const ordenDe = (t) => (tierOk(t) ? ORDEN[String(t)] : -1);

export const slugDe = (s) => String(s || "").toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/['’]/g, "").replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "");
export const claveDe = (slug, tier, quien) => `${slug}_${tier}_${quien}`;

// ----- catálogo: bloqueo de personajes -----
/** Un personaje es jugable si es tier 5 o si ya se liberó. Sin tier asignado no se habilita nunca solo. */
export const estaLibre = (c, libres = {}) => !!c && tierOk(c.tier) && (String(c.tier) === "5" || !!libres[c.id]);
export const jugables = (chars, libres = {}) => chars.filter((c) => estaLibre(c, libres));
export const libresValidos = (chars, libres = {}) => chars.filter((c) => tierOk(c.tier) && String(c.tier) !== "5" && libres[c.id]).map((c) => c.id);

// ----- universos y combates -----
/**
 * Arma los universos a partir del catálogo. Cada universo tiene una etapa por personaje, en orden cronológico según
 * su aparición en el anime (cronologia en story.json), con su tier de siempre (no se les baja nada). Los personajes
 * sin tier no entran.
 */
export function crearUniversos(chars, data = {}) {
	const meta = data.universos || {};
	const porSerie = new Map();
	for (const c of chars) {
		if (!c.serie || !tierOk(c.tier)) continue;
		if (!porSerie.has(c.serie)) porSerie.set(c.serie, []);
		porSerie.get(c.serie).push(c);
	}
	const orden = [...Object.keys(meta).filter((s) => porSerie.has(s)), ...[...porSerie.keys()].filter((s) => !(s in meta))];
	const unis = orden.map((nombre) => {
		const cs = porSerie.get(nombre), slug = slugDe(nombre), m = meta[nombre] || {};
		// una etapa por combate, en el orden en que cada personaje apareció en su anime ("cronologia" en story.json);
		// los que no estén en esa lista van al final (hay que ubicarlos en su lugar cuando se agregan)
		const cron = Array.isArray(m.cronologia) ? m.cronologia : [];
		// el tier no interviene nunca: un personaje que todavía no está en la cronología va al final, en el orden del catálogo
		const pos = (c) => { const i = cron.indexOf(c.id); return i < 0 ? cron.length + cs.indexOf(c) : i; };
		const ordenados = [...cs].sort((a, b) => pos(a) - pos(b));
		const etapas = ordenados.map((c) => ({ tier: String(c.tier), peleas: [{ key: claveDe(slug, String(c.tier), c.id), tier: String(c.tier), rival: c.id, eco: false, arco: (data.personajes && data.personajes[c.id] && data.personajes[c.id].arco) || null }] }));
		return {
			id: slug, slug, nombre, lugar: m.lugar || `Una distorsión dimensional ha envuelto el mundo de ${nombre}.`,
			desc: m.desc || `El universo de ${nombre}.`, chars: ordenados.map((c) => c.id), etapas,
		};
	});
	// el libro va de la historia con más capítulos (combates) a la que menos tiene; a igual cantidad, queda el orden de siempre
	const caps = (u) => u.etapas.reduce((n, e) => n + e.peleas.length, 0);
	return unis.map((u, i) => ({ u, i })).sort((x, y) => caps(y.u) - caps(x.u) || x.i - y.i).map((x) => x.u);
}
export const todasLasPeleas = (unis) => unis.flatMap((u) => u.etapas.flatMap((e) => e.peleas));
export const claves = (unis) => todasLasPeleas(unis).map((p) => p.key);

export const etapaCompleta = (et, hechos = {}) => et.peleas.every((p) => hechos[p.key]);
/** Se puede jugar una etapa solo si la anterior del mismo universo está completa (la primera siempre). */
export const etapaAbierta = (u, i, hechos = {}) => i === 0 || etapaCompleta(u.etapas[i - 1], hechos);
export function etapaActual(u, hechos = {}) {
	const i = u.etapas.findIndex((e) => !etapaCompleta(e, hechos));
	return i < 0 ? null : i;
}
/** Próximo combate del universo (el primero sin ganar de la etapa en curso); null si el universo está completo. */
export function proximaPelea(u, hechos = {}) {
	const i = etapaActual(u, hechos);
	if (i === null) return null;
	const p = u.etapas[i].peleas.find((x) => !hechos[x.key]);
	return { etapa: i, pelea: p };
}
export const puedeJugar = (u, pelea, hechos = {}) => {
	const i = u.etapas.findIndex((e) => e.peleas.some((p) => p.key === pelea.key));
	return i >= 0 && etapaAbierta(u, i, hechos);
};
export function progreso(u, hechos = {}) {
	const total = u.etapas.reduce((n, e) => n + e.peleas.length, 0);
	const hechas = u.etapas.reduce((n, e) => n + e.peleas.filter((p) => hechos[p.key]).length, 0);
	const i = etapaActual(u, hechos);
	return { hechas, total, tierActual: i === null ? null : u.etapas[i].tier, completo: i === null };
}

/**
 * Registra una victoria. Pura: devuelve estado nuevo. Solo cuenta si el combate estaba habilitado y no estaba hecho;
 * un eco nunca libera a nadie, un enemigo real de tier 4 o más sí. Los de tier 5 ya estaban libres (solo abren la etapa).
 */
export function resolverVictoria(u, pelea, estado, chars) {
	const hechos = { ...(estado.hechos || {}) }, libres = { ...(estado.libres || {}) };
	const visitados = { ...(estado.visitados || {}), [u.id]: true };
	const base = { ...estado, hechos, libres, visitados, liberado: null, etapaNueva: null, repetido: false };
	if (!puedeJugar(u, pelea, estado.hechos || {})) return { ...base, rechazado: true };
	if (hechos[pelea.key]) return { ...base, repetido: true };
	const antes = etapaActual(u, hechos);
	hechos[pelea.key] = true;
	let liberado = null;
	const c = chars.find((x) => x.id === pelea.rival);
	if (!pelea.eco && c && tierOk(c.tier) && String(c.tier) !== "5" && !libres[c.id]) { libres[c.id] = true; liberado = c.id; }
	const despues = etapaActual(u, hechos);
	return { ...base, liberado, etapaNueva: despues !== antes && despues !== null ? u.etapas[despues].tier : null, universoCompleto: despues === null };
}

// ----- preparación del combate -----
export const nivelIA = (tier, coop = false) => Math.min(8, (NIVEL_IA[String(tier)] || 3) + (coop ? 1 : 0));
/** El tier siguiente hacia abajo (S → 1 → 2 → 3 → 4 → 5): para compensar la localía (+1 tier) del enemigo en su mapa. */
// Regla del modo historia: contra un rival solo se puede usar un personaje de su mismo tier o menor (S es el más fuerte, 5 el más débil).
// el tier más alto que alcanza el personaje contando sus transformaciones (cada forma ya trae su tier en el catálogo)
export const tierMaximo = (c) => (c.formas || []).reduce((m, f) => (TIERS.indexOf(String(f.tier)) > TIERS.indexOf(m) ? String(f.tier) : m), String(c.tier));
// quien con alguna transformación supera el tier del rival no puede usarse contra él
export const puedeContra = (c, tierRival) => !c || TIERS.indexOf(tierMaximo(c)) <= TIERS.indexOf(String(tierRival));
export const bajar = (t) => TIERS[Math.max(0, TIERS.indexOf(String(t)) - 1)];

const hash = (s) => { let h = 7; for (const ch of String(s)) h = (h * 31 + ch.charCodeAt(0)) >>> 0; return h; };
/**
 * Qué se juega: personaje rival, mapa, tier forzado (solo los ecos) y nivel de la IA.
 * El mapa es el del universo (si hay uno cargado); si no, uno genérico. En su propio mapa el enemigo tiene la
 * localía del juego (+1 tier): por eso un eco se fuerza un tier más bajo, para que su tier efectivo sea el de la misión;
 * en tier 5 no se puede bajar, así que ese eco pelea en el mapa genérico.
 */
export function planPelea(u, pelea, { stages = [], stageInfo = {}, coop = false } = {}) {
	// si el universo tiene varios mapas, cada misión usa uno distinto (siempre el mismo para la misma misión, así los dos amigos coinciden)
	const propios = stages.filter((s) => stageInfo[s] && stageInfo[s].serie === u.nombre);
	const propio = propios.length ? propios[hash(pelea.key) % propios.length] : null;
	const mapa = propio || GENERICO, forzado = null;
	return { rival: pelea.rival, mapa, tierForzado: forzado, nivel: nivelIA(pelea.tier, coop), local: mapa !== GENERICO };
}
/** Argumentos del motor para un combate de historia (1 jugador, o 2 en equipo contra la IA con `amigo`). */
export function argvPelea(plan, { yo, amigo = null }) {
	const a = ["-p1", yo, "-p2", plan.rival, "-p2.ai", String(plan.nivel)];
	if (amigo) a.push("-p3", amigo, "-p3.input", "3", "-tmode1", "1", "-tmode2", "0", "-coophist", "1");
	a.push("-s", plan.mapa);
	if (plan.tierForzado) a.push("-tier2", plan.tierForzado);
	return a;
}

// ----- textos narrativos: plantillas + datos de cada personaje -----
const elegir = (lista, semilla) => (lista && lista.length ? lista[hash(semilla) % lista.length] : "");
const llenar = (t, v) => t.replace(/\{(\w+)\}/g, (_, k) => (v[k] != null ? v[k] : ""));
const cap = (s) => (s ? s[0].toUpperCase() + s.slice(1) : s);
const meta = (data, id) => (data.personajes && data.personajes[id]) || {};
const T = (t) => (String(t) === "S" ? "TIER S" : `TIER ${t}`);

/** Introducción del enemigo (antes de elegir guerrero). */
export function textoIntro(u, pelea, chars, data = {}) {
	const c = chars.find((x) => x.id === pelea.rival) || { id: pelea.rival, name: pelea.rival };
	const m = meta(data, c.id), pl = data.plantillas || {};
	const nombre = c.name;
	if (pelea.eco) {
		const cuerpo = `${u.lugar}\n\nAnti-Spiral ha levantado un eco dimensional de ${nombre}: una copia sin voluntad, tan fuerte como exige ${T(pelea.tier).toLowerCase()}, que bloquea el camino del viajero.\n\n${elegir(pl.motivoEco, pelea.key)}`;
		return { universo: u.nombre.toUpperCase(), objetivo: `DERROTAR AL ECO DE ${nombre.toUpperCase()}`, cuerpo, recompensa: `ABRIR LA ETAPA SIGUIENTE · ${T(pelea.tier)}`, eco: true };
	}
	const cuerpo = `${u.lugar}\n\n${nombre} ha quedado atrapado en una ilusión creada por Anti-Spiral${m.epiteto ? `, ${m.epiteto}` : ""}. ${m.situacion ? cap(m.situacion) + "." : ""}${m.poder ? ` Conserva ${m.poder}.` : ""}\n\n${elegir(pl.motivoReal, pelea.key)}`;
	const libera = String(c.tier) !== "5";
	return {
		universo: u.nombre.toUpperCase(), objetivo: `LIBERAR A ${nombre.toUpperCase()}`, cuerpo,
		recompensa: libera ? `${nombre.toUpperCase()} — ${T(c.tier)}` : `ABRIR LA ETAPA SIGUIENTE · ${T(c.tier)}`, eco: false,
	};
}
/** Texto al elegir guerrero: cambia según el guerrero y el enemigo. */
export function textoGuerrero(u, pelea, guerrero, chars, data = {}) {
	const g = typeof guerrero === "string" ? chars.find((x) => x.id === guerrero) || { id: guerrero, name: guerrero } : guerrero;
	const r = chars.find((x) => x.id === pelea.rival) || { id: pelea.rival, name: pelea.rival };
	const pl = data.plantillas || {};
	const epiteto = meta(data, g.id).epiteto || "el guerrero elegido";
	const vars = { guerrero: g.name, epiteto: cap(epiteto), rival: r.name, universo: u.nombre };
	const cuerpo = llenar(elegir(pelea.eco ? pl.guerreroEco : pl.guerrero, g.id + "|" + pelea.key), vars);
	return { guerrero: g.name, objetivo: pelea.eco ? `eco de ${r.name}` : r.name, cuerpo };
}

// ----- Anti-Spiral -----
export const cuantosLiberados = (chars, libres) => libresValidos(chars, libres).length;
/** Mensaje de Anti-Spiral que corresponde mostrar ahora (el mayor alcanzado que todavía no se vio); null si no hay. */
export function mensajeAntiEspiral(data, liberados, vistos = 0) {
	const ms = ((data.antiEspiral || {}).mensajes || []).filter((m) => liberados >= m.desde);
	return ms.length > vistos ? { indice: ms.length, ...ms[ms.length - 1] } : null;
}
/** Estado del combate final: "bloqueado" (faltan liberaciones), "pendiente" (no hay personaje de Anti-Spiral) o "listo". */
export function estadoFinal(data, chars, liberados) {
	const cfg = data.antiEspiral || {};
	if (liberados < (cfg.requiere ?? 10)) return { estado: "bloqueado", faltan: (cfg.requiere ?? 10) - liberados };
	const c = cfg.personaje && chars.find((x) => x.id === cfg.personaje);
	return c ? { estado: "listo", personaje: c.id } : { estado: "pendiente" };
}
