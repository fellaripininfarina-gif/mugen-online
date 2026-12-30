// Liga Shonen de a dos (pedido del usuario): dos personas, cada una con su club, en la misma liga. Cada una decide el
// mercado y los 5 de su club; los demás presidentes resuelven solos. Cada paso (empezar, pasar de día, jugar la fecha)
// sale cuando los dos aprietan. Lógica pura: el estado es un objeto que se guarda como texto en salas/<código>.
import * as CA from "./campeonato.js";
import * as LG from "./liga.js";

const LETRAS = "abcdefghjkmnpqrstuvwxyz23456789";
export const nuevoCodigo = (rng = Math.random) => Array.from({ length: 6 }, () => LETRAS[Math.floor(rng() * LETRAS.length)]).join("");
export const ROLES = ["h", "g"]; // h = quien invita, g = el invitado
export const rolDe = (s, uid) => ROLES.find((r) => s?.jug?.[r]?.uid === uid) || null;
export const otro = (rol) => (rol === "h" ? "g" : "h");

export function crearSala({ codigo, uid, nombre, stats = {} }) {
	return { v: 1, codigo, jug: { h: { uid, nombre, club: null }, g: null }, fase: "sala", t: null, hist: {}, listo: {}, cinco: {}, stats, aviso: "" };
}
export function unirse(s, uid, nombre) {
	if (rolDe(s, uid)) return true;
	if (s.jug.g) return false;
	s.jug.g = { uid, nombre, club: null };
	return true;
}
export function elegirClub(s, rol, n) {
	if (s.fase !== "sala" || !LG.CLUBES[n] || s.jug[otro(rol)]?.club === n) return false;
	s.jug[rol].club = n;
	delete s.listo[rol];
	return true;
}
export const indiceClub = (s, rol) => (s.t?.mk?.eq || s.t?.eq || []).findIndex((e) => e.n === s.jug[rol]?.club);
export const rolDelIndice = (s, i) => ROLES.find((r) => indiceClub(s, r) === i) || null;

// Los pedidos de los clubes sin persona se resuelven solos (se autoriza lo que está en norma).
function correrSolos(s, chars, rng) {
	const t = s.t;
	for (let n = 0; t.mk?.pend && t.mk.pend.para == null && n < 1000; n++) CA.resolverLiga(t, true, chars, rng);
}
// Los 5 que cada uno eligió la última vez se repiten mientras se pueda (si no, los arma el club).
function ponerCinco(s, chars, rng) {
	for (const r of ROLES) {
		const n = s.jug[r].club, c = s.cinco[n];
		if (c) try { CA.elegirCinco(s.t, n, c, chars, rng); } catch { delete s.cinco[n]; }
	}
}
function nuevaFecha(s, chars, rng) {
	const estado = LG.estadoLiga(s.hist);
	s.t = CA.crearLiga({ chars, estado, stats: s.stats, porDias: true, mios: ROLES.map((r) => s.jug[r].club), rng });
	if (s.t.mk) { s.fase = "mercado"; correrSolos(s, chars, rng); }
	else { s.fase = "previa"; ponerCinco(s, chars, rng); }
}
export const claveFecha = (t) => `liga${t.edicion}f${t.jornada}`;
function jugar(s, chars, rng) {
	const t = s.t;
	for (let n = 0; CA.proximoCombate(t) && n < 500; n++) CA.simularProximo(t, rng);
	s.hist[claveFecha(t)] = { tipo: "liga", lp: JSON.stringify(CA.peleasLiga(t)), ...(LG.FECHAS_MERCADO.includes(t.jornada) ? { mer: JSON.stringify({ eq: t.eq, mov: t.mov }) } : {}) };
	s.fase = "fecha";
}
// Por qué todavía no se puede avanzar (o "" si se puede).
export function traba(s) {
	if (!s.jug.g) return "Falta que entre tu amigo.";
	if (ROLES.some((r) => s.jug[r].club == null)) return "Los dos tienen que elegir club.";
	const p = s.t?.mk?.pend;
	if (s.fase === "mercado" && p) return `Falta que ${s.jug[rolDelIndice(s, p.para)]?.nombre || "alguien"} conteste un pedido.`;
	if (s.fase === "mercado" && s.t.mk.ofertas?.length) return `Falta que ${s.jug[rolDelIndice(s, s.t.mk.ofertas[0].o)]?.nombre} conteste una oferta.`;
	return "";
}
// Aprieto el botón. Cuando apretaron los dos, se avanza un paso.
export function listo(s, rol, chars, rng = Math.random) {
	if (traba(s)) return false;
	if (s.listo[rol]) { delete s.listo[rol]; return false; }
	s.listo[rol] = true;
	if (!s.listo[otro(rol)]) return false;
	s.listo = {};
	if (s.fase === "sala" || s.fase === "fecha") nuevaFecha(s, chars, rng);
	else if (s.fase === "previa") jugar(s, chars, rng);
	else if ((s.t.mk.dia || 1) < LG.DIAS) { CA.pasarDiaLiga(s.t, chars, rng); correrSolos(s, chars, rng); }
	else { CA.cerrarLiga(s.t, chars, rng); s.fase = "previa"; ponerCinco(s, chars, rng); }
	return true;
}
const sinListo = (s) => { s.listo = {}; };
// ---- mercado ----
const miPedido = (s, rol) => s.fase === "mercado" && s.t.mk.pend && s.t.mk.pend.para === indiceClub(s, rol);
export function responder(s, rol, si, chars, rng = Math.random) {
	if (!miPedido(s, rol)) return { ok: false, texto: "" };
	CA.resolverLiga(s.t, si, chars, rng);
	correrSolos(s, chars, rng);
	sinListo(s);
	return { ok: true, texto: "" };
}
export function pedirMas(s, rol, monto, chars, rng = Math.random) {
	if (!miPedido(s, rol)) return { ok: false, texto: "" };
	const r = LG.pedirMas(s.t.mk, monto);
	if (!s.t.mk.pend) { CA.proponerLiga(s.t, chars, rng); correrSolos(s, chars, rng); }
	sinListo(s);
	return r;
}
function enMercado(s, hacer) {
	if (s.fase !== "mercado") return { ok: false, texto: "El mercado está cerrado." };
	const r = hacer(s.t.mk);
	if (r.ok) sinListo(s);
	return r;
}
export const fichar = (s, rol, oferta, chars) => enMercado(s, (mk) => LG.ofertar(mk, CA.libresLiga(s.t, chars), indiceClub(s, rol), oferta));
export const liberar = (s, rol, k) => enMercado(s, (mk) => LG.liberar(mk, indiceClub(s, rol), k));
export const contestarOferta = (s, rol, n, si) => enMercado(s, (mk) => LG.contestarOferta(mk, indiceClub(s, rol), n, si));
// ---- los 5 ----
export function cinco(s, rol, claves, chars, rng = Math.random) {
	if (s.fase !== "previa") return { ok: false, texto: "Ahora no se puede cambiar." };
	const n = s.jug[rol].club;
	try { CA.elegirCinco(s.t, n, claves, chars, rng); } catch (e) { return { ok: false, texto: e.message }; }
	s.cinco[n] = claves;
	delete s.listo[rol];
	return { ok: true, texto: "Listo, esos 5 juegan." };
}
