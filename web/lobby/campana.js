// Campañas del Modo Historia: una historia principal por anime (o juego) que sigue la obra original, e historias
// secundarias opcionales (fanmangas, versiones alternativas, continuidades no principales). Lógica pura y sin DOM;
// los datos viven en web/campanas.json (nada de esto depende del tier: manda la narrativa de cada obra).
//
// Una misión es un capítulo de la historia: puede ser un combate o una escena narrativa. Cada misión nombra a los
// personajes que de verdad participan. Si alguno no está instalado, la misión queda "requiere instalar": se muestra
// quién falta, no se reemplaza por otro y no traba las misiones siguientes, pero la campaña no se da por completa.
import { NIVEL_IA, GENERICO, slugDe } from "./story.js";

export const ESTADO = { HECHA: "hecha", LISTA: "lista", ESPERA: "espera", FALTA: "falta" };

const lista = (x) => (Array.isArray(x) ? x : x == null ? [] : [x]);
/** Clave de progreso de una misión: universo + id de la misión (solo a-z, 0-9, guion y guion bajo). */
export const claveMision = (slugUni, id) => `${slugUni}__${id}`;

/** Personajes que participan en un combate de la misión (los que hay que tener instalados). */
export function participantes(m) {
	const ids = [];
	for (const c of lista(m.combates)) { ids.push(...lista(c.yo), ...lista(c.aliado), ...lista(c.rival)); }
	ids.push(...lista(m.protagonistas), ...lista(m.antagonistas));
	return [...new Set(ids.filter(Boolean))];
}
/** Los que necesita para jugarse (solo los de los combates; el resto es contexto narrativo). */
export function requeridos(m) {
	const ids = [];
	for (const c of lista(m.combates)) ids.push(...lista(c.yo), ...lista(c.aliado), ...lista(c.rival));
	return [...new Set(ids.filter(Boolean))];
}
export const faltantes = (m, instalados) => requeridos(m).filter((id) => !instalados.has(id));

/** Normaliza el JSON: cada misión recibe su `key`, su universo y el orden dentro de su ruta. */
export function crearCampanas(data = {}, chars = []) {
	const instalados = new Set(chars.map((c) => c.id));
	const nombres = (data.personajes && typeof data.personajes === "object") ? data.personajes : {};
	const unis = [];
	for (const [nombre, cfg] of Object.entries(data.universos || {})) {
		const slug = slugDe(nombre);
		const rutas = [];
		const armar = (id, titulo, tipo, grupos) => {
			const misiones = [];
			const sagas = grupos.map((g) => {
				const ms = lista(g.misiones).map((m) => {
					const mm = { ...m, key: claveMision(slug, m.id), uni: slug, ruta: id, saga: g.nombre, sagaId: g.id, continuidad: g.continuidad || null };
					mm.faltan = faltantes(mm, instalados);
					mm.tipo = m.tipo || (lista(m.combates).length ? "combate" : "narrativa");
					misiones.push(mm);
					return mm;
				});
				return { id: g.id, nombre: g.nombre, continuidad: g.continuidad || null, misiones: ms };
			});
			return { id, titulo, tipo, sagas, misiones };
		};
		// historia principal: continuidades (p. ej. Dragon Ball / Z / Super) una tras otra, cada una con sus sagas
		const sagasPrincipal = [];
		for (const co of lista(cfg.principal && cfg.principal.continuidades)) for (const sg of lista(co.sagas)) sagasPrincipal.push({ ...sg, continuidad: co.nombre });
		if (sagasPrincipal.length) rutas.push(armar("principal", "Historia principal", "principal", sagasPrincipal));
		// historias secundarias: cada grupo es una campaña independiente y opcional
		for (const gr of lista(cfg.secundarias)) {
			const sagas = lista(gr.sagas).length ? gr.sagas : [{ id: gr.id, nombre: gr.nombre, misiones: gr.misiones }];
			rutas.push(armar(`sec-${gr.id}`, gr.nombre, "secundaria", sagas));
		}
		unis.push({ id: slug, nombre, desc: cfg.desc || "", fuentes: lista(cfg.fuentes), rutas, enPreparacion: !!cfg.enPreparacion });
	}
	return { unis, nombres };
}

/** Estado de una misión dentro de su ruta. La anterior que cuenta es la última *jugable* (las que requieren instalar no traban). */
export function estadoMision(ruta, m, hechos = {}) {
	if (hechos[m.key]) return ESTADO.HECHA;
	if (m.faltan.length) return ESTADO.FALTA;
	const i = ruta.misiones.indexOf(m);
	for (let j = i - 1; j >= 0; j--) {
		const p = ruta.misiones[j];
		if (p.faltan.length) continue;
		return hechos[p.key] ? ESTADO.LISTA : ESTADO.ESPERA;
	}
	return ESTADO.LISTA;
}
/** La misión previa que hay que tener hecha (o null si es la primera jugable). Es la misma regla que aplican las reglas de Firebase. */
export function previa(ruta, m) {
	const i = ruta.misiones.indexOf(m);
	for (let j = i - 1; j >= 0; j--) if (!ruta.misiones[j].faltan.length) return ruta.misiones[j];
	return null;
}
export function progresoRuta(ruta, hechos = {}) {
	const total = ruta.misiones.length;
	const hechas = ruta.misiones.filter((m) => hechos[m.key]).length;
	const pendientes = ruta.misiones.filter((m) => !hechos[m.key] && m.faltan.length).length;
	const sig = ruta.misiones.find((m) => estadoMision(ruta, m, hechos) === ESTADO.LISTA) || null;
	// completa solo si no queda ninguna misión sin jugar (las que requieren instalar cuentan como pendientes)
	return { total, hechas, pendientes, completa: total > 0 && hechas === total, siguiente: sig };
}
/** Personajes faltantes de toda la ruta (para avisar qué hay que instalar). */
export function faltantesRuta(ruta, hechos = {}) {
	const s = new Set();
	for (const m of ruta.misiones) if (!hechos[m.key]) for (const id of m.faltan) s.add(id);
	return [...s];
}
export const puedeJugar = (ruta, m, hechos = {}) => estadoMision(ruta, m, hechos) === ESTADO.LISTA;

/** Personajes que libera una misión: los que declara `desbloquea` o, si no declara, los que combaten en ella (instalados, no de tier 5). */
export function desbloquea(m, chars) {
	const ids = Array.isArray(m.desbloquea) ? m.desbloquea : requeridos(m);
	const porId = new Map(chars.map((c) => [c.id, c]));
	return ids.filter((id) => { const c = porId.get(id); return c && String(c.tier) !== "5"; });
}
/** Registra una victoria (o el cierre de una escena). Pura: devuelve el estado nuevo; solo cuenta si la misión estaba disponible. */
export function resolverMision(ruta, m, estado, chars) {
	const hechos = { ...(estado.hechos || {}) }, libres = { ...(estado.libres || {}) };
	const base = { ...estado, hechos, libres, liberados: [], repetido: false, rechazado: false };
	if (hechos[m.key]) return { ...base, repetido: true };
	if (!puedeJugar(ruta, m, estado.hechos || {})) return { ...base, rechazado: true };
	hechos[m.key] = true;
	const liberados = [];
	for (const id of desbloquea(m, chars)) if (!libres[id]) { libres[id] = true; liberados.push(id); }
	return { ...base, liberados, completa: progresoRuta(ruta, hechos).completa };
}

// ----- preparación del combate -----
const hash = (s) => { let h = 7; for (const ch of String(s)) h = (h * 31 + ch.charCodeAt(0)) >>> 0; return h; };
/** Nivel de IA según el tier del rival (el tier sigue siendo solo dificultad de combate, no cuenta nada de la historia). */
export const nivelDe = (tier) => NIVEL_IA[String(tier)] || 4;
/**
 * Qué se juega en un combate de la misión: el protagonista que manda la historia (no se elige), el rival, el mapa
 * (el de la misión si lo trae; si no, uno del universo; si no, uno genérico) y la IA.
 */
export function planCombate(m, combate, { chars = [], stages = [], stageInfo = {}, nombreUniverso = "" } = {}) {
	const rival = lista(combate.rival)[0], yo = lista(combate.yo)[0];
	const rc = chars.find((c) => c.id === rival);
	const propios = stages.filter((s) => stageInfo[s] && stageInfo[s].serie === nombreUniverso);
	const mapa = (combate.mapa && stages.includes(combate.mapa) && combate.mapa) || (propios.length ? propios[hash(m.key) % propios.length] : GENERICO);
	return { yo, rival, aliado: lista(combate.aliado)[0] || null, mapa, nivel: nivelDe(rc && rc.tier) };
}
export function argvCombate(plan) {
	const a = ["-p1", plan.yo, "-p2", plan.rival, "-p2.ai", String(plan.nivel)];
	// los aliados de la escena (`aliado`) son parte de la narrativa: por ahora el combate es 1 contra 1 con el protagonista
	a.push("-s", plan.mapa);
	return a;
}
