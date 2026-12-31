// Liga Shonen con amigos (pedido del usuario): de 2 a 8 personas en la misma liga, cada una con su club o varias juntas
// en el mismo. Cada club decide su
// mercado y sus 5; los demás presidentes resuelven solos. Cada paso (empezar, pasar de día, jugar la fecha)
// sale cuando aprietan todos. Lógica pura: el estado es un objeto que se guarda como texto en salas/<código>.
import * as CA from "./campeonato.js";
import * as LG from "./liga.js";

const LETRAS = "abcdefghjkmnpqrstuvwxyz23456789";
export const nuevoCodigo = (rng = Math.random) => Array.from({ length: 6 }, () => LETRAS[Math.floor(rng() * LETRAS.length)]).join("");
export const ROLES = ["h", "g", "p3", "p4", "p5", "p6", "p7", "p8"]; // hasta 8 personas; h = quien invita
export const DIAS_DUO = 15;
export const enSala = (s) => ROLES.filter((r) => s.jug[r]);
// En un club entran como mucho 2 (pedido del usuario): los dos deciden juntos y cada movimiento lo autoriza el otro.
export const MAX_POR_CLUB = 2;
export const socios = (s, rol) => enSala(s).filter((r) => r !== rol && s.jug[r].club != null && s.jug[r].club === s.jug[rol].club);
export const esCoop = (s, rol) => socios(s, rol).length > 0;
const clubes = (s) => [...new Set(enSala(s).map((r) => s.jug[r].club))];
export const nombres = (s, roles) => roles.map((r) => s.jug[r].nombre).join(", ");
export const rolDe = (s, uid) => ROLES.find((r) => s?.jug?.[r]?.uid === uid) || null;

// El club de cada persona sale sorteado al entrar y siempre es de Primera (pedido del usuario). Para jugar juntos, uno
// puede pasarse al club del otro.
function sortearClub(jug, rng) {
	const tomados = new Set(Object.values(jug).map((j) => j.club)), libres = LG.CLUBES.map((_, n) => n).filter((n) => LG.divisionDe(n) === 0 && !tomados.has(n));
	return libres[Math.floor(rng() * libres.length)];
}
export function crearSala({ codigo, uid, nombre, stats = {}, rng = Math.random, solo = false, club: elegido = null }) {
	// solo (pedido del usuario): se juega con un club propio, elegido por uno
	const club = solo && elegido != null ? elegido : sortearClub({}, rng);
	return { v: 1, codigo, ...(solo ? { solo: true } : {}), jug: { h: { uid, nombre, club, sorteado: club } }, fase: "sala", t: null, hist: {}, listo: {}, cinco: {}, prop: [], stats, aviso: "" };
}
// Con la liga ya empezada también se puede entrar (pedido del usuario). Nadie elige club: sale sorteado entre los de Primera.
export function clubesParaEntrar(s) {
	const eq = s.t?.mk?.eq || s.t?.eq;
	const primera = eq ? eq.filter((_, i) => LG.divisionDe(i) === 0).map((e) => e.n) : LG.CLUBES.map((_, n) => n).filter((n) => LG.divisionDe(n) === 0);
	return primera.filter((n) => enSala(s).filter((r) => s.jug[r].club === n).length < MAX_POR_CLUB);
}
export function unirse(s, uid, nombre, rng = Math.random) {
	if (rolDe(s, uid)) return true;
	const libre = ROLES.find((r) => !s.jug[r]);
	if (!libre) return false;
	const empezada = s.fase !== "sala";
	let club;
	if (empezada) {
		const hay = clubesParaEntrar(s), solos = hay.filter((n) => !enSala(s).some((r) => s.jug[r].club === n));
		const pozo = solos.length ? solos : hay;
		if (!pozo.length) return false;
		club = pozo[Math.floor(rng() * pozo.length)];
	} else club = sortearClub(s.jug, rng);
	s.jug[libre] = { uid, nombre, club, sorteado: club };
	s.listo = {};
	if (empezada) tomarClub(s, club);
	return true;
}
// El club deja de manejarlo la IA: pasa a la lista de clubes de personas y se cancela lo que se le estaba negociando.
function tomarClub(s, n) {
	const t = s.t;
	if (!t) return;
	if (t.humanos && !t.humanos.includes(n)) t.humanos.push(n);
	const mk = t.mk, i = mk?.eq.findIndex((e) => e.n === n);
	if (!mk || i < 0) return;
	if (mk.mios && !mk.mios.includes(i)) mk.mios.push(i);
	for (const x of Object.values(mk.neg || {})) if (x.o === i && !["hecho", "cancelado"].includes(x.estado)) { x.estado = "cancelado"; x.d = mk.dia || 1; }
}
export function elegirClub(s, rol, n) {
	if (s.fase !== "sala" || !LG.CLUBES[n]) return false;
	if (enSala(s).filter((r) => r !== rol && s.jug[r].club === n).length >= MAX_POR_CLUB) return false;
	s.jug[rol].club = n;
	delete s.listo[rol];
	return true;
}
export const indiceClub = (s, rol) => (s.t?.mk?.eq || s.t?.eq || []).findIndex((e) => e.n === s.jug[rol]?.club);
export const rolDelIndice = (s, i) => enSala(s).find((r) => indiceClub(s, r) === i) || null;

// Los pedidos de los clubes sin persona se resuelven solos (se autoriza lo que está en norma).
function correrSolos(s, chars, rng) {
	const t = s.t;
	for (let n = 0; t.mk?.pend && t.mk.pend.para == null && n < 1000; n++) CA.resolverLiga(t, true, chars, rng);
}
// Los 5 que cada uno eligió la última vez se repiten mientras se pueda (si no, los arma el club).
function ponerCinco(s, chars, rng) {
	for (const n of clubes(s)) {
		const c = s.cinco[n];
		if (!c) continue;
		// si alguno de los de siempre ahora debe descansar o está suspendido, arma el club (no se lo arriesga sin avisar)
		const st = CA.estadoFecha(s.t), e = s.t.eq.find((x) => x.n === n);
		if (c.some((k) => { const j = e?.c.find((x) => x.k === k), x = st.get(k); return j && (x?.susp || LG.sinDescanso(j, x)); })) continue;
		try { CA.elegirCinco(s.t, n, c, chars, rng); } catch { delete s.cinco[n]; }
	}
}
function nuevaFecha(s, chars, rng) {
	const estado = LG.estadoLiga(s.hist);
	s.t = CA.crearLiga({ chars, estado, stats: s.stats, porDias: true, mios: clubes(s), dias: estado.fecha === LG.FECHA_MERCADO_CORTO ? LG.DIAS : DIAS_DUO, rng, palabras: s.acuerdos });
	if (s.t.mk) delete s.acuerdos;
	s.prop = [];
	if (s.t.mk) { s.fase = "mercado"; correrSolos(s, chars, rng); }
	else { s.fase = "previa"; ponerCinco(s, chars, rng); }
	ponerCapitanes(s);
}
export const claveFecha = (t) => `liga${t.edicion}f${t.jornada}`;
// La fecha se pelea en el motor (pedido del usuario: la pelea se ve siempre, a velocidad normal o a máxima y sin
// sonido). Primero se juegan los partidos donde hay alguna persona; el resto se simula al cerrar la fecha. Todos usan
// la misma semilla, así la pelea es la misma en cada celular; vale el primer resultado que llega.
function jugar(s, chars, rng) {
	const t = s.t;
	ponerCapitanes(s);
	s.semilla = 1 + Math.floor(rng() * 2e9);
	s.res = {};
	s.pelea = {};
	for (const r of enSala(s)) {
		const mia = t.partidos.find((p) => p.ea === indiceClub(s, r) || p.eb === indiceClub(s, r));
		if (mia) s.pelea[mia.g] = true;
	}
	s.fase = "pelea";
	if (!Object.keys(s.pelea).length) cerrarFecha(s, chars, rng);
}
// El combate del grupo `g` tal como lo pide el motor.
export function combateDe(t, g) {
	const i = t.partidos.findIndex((p) => p.g === g), equipos = i < 0 ? null : CA.equiposDe(t, i);
	return equipos ? { tipo: "grupos", i, a: t.partidos[i].a, b: t.partidos[i].b, equipos } : null;
}
export const pendientes = (s) => (s.fase === "pelea" ? Object.keys(s.pelea).map(Number).filter((g) => !s.res?.[g]) : []);
export function resultado(s, g, duelos, argv, chars, rng = Math.random) {
	if (s.fase !== "pelea" || !pendientes(s).includes(g)) return { ok: false, texto: "" }; // ya lo anotó otro
	const limpios = (duelos || []).map(({ m1, m2, g1, g2, v1, v2, o1, o2 }) => ({ m1, m2, g1, g2, v1, v2, ...(o1 != null ? { o1, o2 } : {}) }));
	try { CA.registrarEquipos(JSON.parse(JSON.stringify(s.t)), combateDe(s.t, g), limpios, chars); } catch { return { ok: false, texto: "La pelea no terminó: no se contó." }; }
	s.res = { ...s.res, [g]: { duelos: limpios, argv } };
	if (!pendientes(s).length) cerrarFecha(s, chars, rng);
	return { ok: true, texto: "Resultado anotado." };
}
function cerrarFecha(s, chars, rng) {
	const t = s.t;
	for (let n = 0, pc; (pc = CA.proximoCombate(t)) && n < 500; n++) {
		const r = s.res[t.partidos[pc.i].g];
		if (r) CA.registrarEquipos(t, pc, r.duelos, chars);
		else {
			const g = t.partidos[pc.i].g;
			CA.simularProximo(t, rng);
			for (const p of t.partidos) if (p.g === g) p.sim = true; // calculada sin pelear: no mide el rendimiento
		}
	}
	s.hist[claveFecha(t)] = { tipo: "liga", lp: JSON.stringify(CA.peleasLiga(t)), ...(LG.FECHAS_MERCADO.includes(t.jornada) ? { mer: JSON.stringify({ eq: t.eq, mov: t.mov, pg: t.pg }) } : {}) };
	s.fase = "fecha";
}
// Reparte lo que no se cobró por partidos (pedido del usuario) en la fecha que ya está armada: en un mercado abierto
// entra a la caja; si no, se ve como cobrado y queda firme en el próximo mercado (`preparar` en liga.js).
export function pagarAtrasados(s) {
	const t = s?.t;
	if (!t || t.pg || (!t.eq && !t.mk)) return s;
	const peleas = [];
	for (let f = 1; f <= LG.FECHAS; f++) { const x = s.hist?.[`liga${t.edicion}f${f}`]; if (x?.lp) peleas.push(...JSON.parse(x.lp)); }
	if (t.mk) {
		const eq = t.mk.eq;
		LG.cobrarPartidos(eq, peleas.filter((m) => m.f < t.jornada), 1);
		for (const e of eq) { e.din += e.gan || 0; delete e.gan; }
		t.pg = 1;
	} else LG.cobrarPartidos(t.eq, peleas, 1);
	return s;
}
// Las inyecciones pedidas antes de que hubiera cuotas también se devuelven.
export function marcarInyecciones(s) {
	const t = s?.t;
	if (!t || !s.iny) return s;
	const f = t.mk ? t.jornada : Math.max(...LG.FECHAS_MERCADO.filter((x) => x <= t.jornada));
	const poner = (eq) => { let cambio = false; for (const e of eq || []) if (s.iny[e.n] === t.edicion && !e.iny) { e.iny = { f }; cambio = true; } return cambio; };
	poner(t.mk?.eq); poner(t.eq);
	const clave = `liga${t.edicion}f${f}`, x = s.hist?.[clave];
	if (x?.mer) { const mer = JSON.parse(x.mer); if (poner(mer.eq)) s.hist[clave] = { ...x, mer: JSON.stringify(mer) }; }
	return s;
}
// Por qué todavía no se puede avanzar (o "" si se puede).
export function traba(s) {
	if (!s.solo && enSala(s).length < 2) return "Falta que entre al menos un amigo.";
	if (enSala(s).some((r) => s.jug[r].club == null)) return "Todos tienen que elegir club.";
	if (s.fase === "pelea") return `Falta jugar: ${pendientes(s).map((g) => { const p = s.t.partidos.find((x) => x.g === g); return `${LG.CLUBES[s.t.eq[p.ea].n][0]} vs ${LG.CLUBES[s.t.eq[p.eb].n][0]}`; }).join(", ")}.`;
	const p = s.t?.mk?.pend;
	if (s.fase === "mercado" && (s.t.mk.dia || 1) >= s.t.mk.dias) {
		const e = clubes(s).map((n) => s.t.mk.eq.find((x) => x.n === n)).find((x) => x && LG.excedido(x));
		if (e) return `${LG.CLUBES[e.n][0]} se pasa del tope de salarios (${LG.masaSalarial(e)} de ${LG.TOPE_SALARIOS}): tiene que vender o rescindir antes de cerrar.`;
	}
	if (s.fase === "mercado" && s.prop?.length) return "Falta autorizar un movimiento del club.";
	if (s.fase === "mercado" && p) return `Falta que ${nombres(s, enSala(s).filter((r) => indiceClub(s, r) === p.para)) || "alguien"} conteste un pedido.`;
	if (s.fase === "mercado" && s.t.mk.ofertas?.length) return `Falta que ${s.jug[rolDelIndice(s, s.t.mk.ofertas[0].para ?? s.t.mk.ofertas[0].o)]?.nombre} conteste una oferta.`;
	return "";
}
// Lo que traba por culpa de quienes no están: la IA lo resuelve. No vende ni compra nada por ellos (se rechaza lo que
// esté esperando su respuesta); sí los baja del tope de salarios al cerrar el mercado, si no no se podría cerrar.
function atender(s, sin, chars, rng) {
	if (s.fase !== "mercado" || !sin.length) return;
	const mk = s.t.mk, ausente = (i) => { const c = enSala(s).filter((r) => indiceClub(s, r) === i); return c.length > 0 && c.every((r) => sin.includes(r)); };
	for (let n = s.prop.length - 1; n >= 0; n--) {
		const p = s.prop[n];
		if (sin.includes(p.por)) s.prop.splice(n, 1);
		else if (socios(s, p.por).filter((r) => !p.si.includes(r)).every((r) => sin.includes(r))) { s.prop.splice(n, 1); JUGADAS[p.nombre](s, indiceClub(s, p.por), p.datos, chars, rng); }
	}
	for (let n = 0; mk.pend && ausente(mk.pend.para) && n < 100; n++) { CA.resolverLiga(s.t, false, chars, rng); correrSolos(s, chars, rng); }
	for (let n = (mk.ofertas?.length || 0) - 1; n >= 0; n--) { const i = mk.ofertas[n].para ?? mk.ofertas[n].o; if (ausente(i)) LG.contestarOferta(mk, i, n, false); }
	if ((mk.dia || 1) >= mk.dias) LG.venderExcedentes(mk, clubes(s).filter((n) => !ausente(mk.eq.findIndex((e) => e.n === n))));
}
function avanzar(s, chars, rng) {
	s.listo = {};
	if (s.fase === "sala" || s.fase === "fecha") nuevaFecha(s, chars, rng);
	else if (s.fase === "previa") jugar(s, chars, rng);
	else if ((s.t.mk.dia || 1) < s.t.mk.dias) { LG.resolverPujas(s.t.mk); CA.pasarDiaLiga(s.t, chars, rng); correrSolos(s, chars, rng); }
	else { LG.resolverPujas(s.t.mk); CA.cerrarLiga(s.t, chars, rng); s.fase = "previa"; ponerCinco(s, chars, rng); }
}
// Se puede apretar "listo" si nada traba, o si lo que traba depende solo de otros que todavía no apretaron.
export function puedeApretar(s, rol, chars, rng = () => 0.5) {
	if (!traba(s)) return true;
	if (s.fase !== "mercado" || (!s.solo && enSala(s).length < 2)) return false;
	const c = JSON.parse(JSON.stringify(s));
	const sin = enSala(s).filter((r) => r !== rol && !s.listo[r]);
	// Si hay un pedido esperando a uno que no apretó, se puede apretar aunque detrás venga otro: recién aparece al saltearlo.
	const p = s.t.mk.pend;
	if (p && enSala(s).some((r) => indiceClub(s, r) === p.para) && enSala(s).filter((r) => indiceClub(s, r) === p.para).every((r) => sin.includes(r))) return true;
	atender(c, sin, chars, rng);
	return !traba(c);
}
// Aprieto el botón. Cuando apretaron todos, se avanza un paso.
export function listo(s, rol, chars, rng = Math.random) {
	if (s.listo[rol]) { delete s.listo[rol]; return false; }
	if (!puedeApretar(s, rol, chars)) return false;
	s.listo[rol] = true;
	if (enSala(s).some((r) => !s.listo[r]) || traba(s)) return false;
	avanzar(s, chars, rng);
	return true;
}
// Pedido del usuario: con la mitad o más se puede seguir sin los que faltan y la IA juega por ellos.
export function faltantes(s, rol) {
	const todos = enSala(s);
	if (todos.length < 2 || s.fase === "sala") return [];
	const conPartido = (r) => pendientes(s).some((g) => s.t.partidos.some((p) => p.g === g && [p.ea, p.eb].includes(indiceClub(s, r))));
	const faltan = todos.filter((r) => (s.fase === "pelea" ? conPartido(r) : !s.listo[r]));
	return !faltan.includes(rol) && faltan.length && (todos.length - faltan.length) * 2 >= todos.length ? faltan : [];
}
export function seguirSin(s, rol, chars, rng = Math.random) {
	const faltan = faltantes(s, rol);
	if (!faltan.length) return { ok: false, texto: "Todavía no está la mitad." };
	const quienes = nombres(s, faltan);
	if (s.fase === "pelea") cerrarFecha(s, chars, rng); // sus partidos se simulan
	else {
		atender(s, faltan, chars, rng);
		if (traba(s)) { s.listo = {}; return { ok: true, texto: traba(s) }; }
		avanzar(s, chars, rng);
	}
	return { ok: true, texto: `La IA jugó por ${quienes}.` };
}
const sinListo = (s) => { s.listo = {}; };
// ---- mercado ----
const miPedido = (s, rol) => s.fase === "mercado" && s.t.mk.pend && s.t.mk.pend.para === indiceClub(s, rol);
const nada = (texto = "") => ({ ok: false, texto });
// Inyección de plata (pedido del usuario): cada técnico la puede pedir una vez por temporada, en un mercado.
export const INYECCION = LG.INYECCION;
export const pidioInyeccion = (s, i) => s.iny?.[s.t.mk.eq[i].n] === s.t.mk.edicion;
// Las jugadas que mueven plata o jugadores. En cooperativo las tiene que autorizar el otro.
const JUGADAS = {
	inyeccion(s, yo) {
		const e = s.t.mk.eq[yo];
		if (!e || pidioInyeccion(s, yo)) return nada("Ya pediste la inyección de esta temporada.");
		(s.iny ||= {})[e.n] = s.t.mk.edicion;
		e.din += INYECCION;
		e.iny = { f: s.t.jornada };
		s.t.mk.mov.push({ d: s.t.mk.dia || 1, tipo: "inyeccion", e: yo, m: INYECCION, res: "ok" });
		const n = LG.cuotasDe(s.t.jornada);
		return { ok: true, texto: `Entraron ${INYECCION} monedas. Se devuelven en ${n} cuotas de unas ${Math.round(INYECCION / n)}, con los sueldos.` };
	},
	responder(s, yo, { si }, chars, rng) {
		if (s.t.mk.pend?.para !== yo) return nada();
		CA.resolverLiga(s.t, si, chars, rng);
		correrSolos(s, chars, rng);
		return { ok: true, texto: "" };
	},
	pedirMas(s, yo, { monto }, chars, rng) {
		if (s.t.mk.pend?.para !== yo) return nada();
		const r = LG.pedirMas(s.t.mk, monto);
		if (!s.t.mk.pend) { CA.proponerLiga(s.t, chars, rng); correrSolos(s, chars, rng); }
		return r;
	},
	precio: (s, yo, { k, monto, queda }) => LG.ofrecerPase(s.t.mk, yo, k, monto, queda),
	prestamo: (s, yo, { k, monto, opcion }) => LG.pedirPrestamo(s.t.mk, yo, k, monto, opcion),
	cancelar: (s, yo, { k }) => LG.cancelar(s.t.mk, yo, k),
	renovar: (s, yo, { k, ...c }) => LG.renovar(s.t.mk, yo, k, c),
	enVenta: (s, yo, { k }) => LG.marcarVenta(s.t.mk, yo, k),
	retirar: (s, yo, { n }) => LG.retirarOferta(s.t.mk, yo, n),
	contrato: (s, yo, { k, ...c }) => ((s.t.mk.subasta = !s.solo && enSala(s).length > 1), LG.contratar(s.t.mk, yo, k, c)),
	liberar: (s, yo, { k }) => LG.liberar(s.t.mk, yo, k),
	precioPropio: (s, yo, { k, monto }) => LG.fijarPrecio(s.t.mk, yo, k, monto),
	// oferta al club del amigo (rivales): la contesta él
	ofertar: (s, yo, oferta, chars) => (s.t.mk.mios.includes(s.t.mk.eq.findIndex((e) => e.c.some((j) => j.k === oferta.k))) ? LG.ofertar(s.t.mk, CA.libresLiga(s.t, chars), yo, oferta) : nada("Primero hay que investigarlo.")),
	contestarOferta: (s, yo, { n, si }) => LG.contestarOferta(s.t.mk, yo, n, si),
	contraofertar: (s, yo, { n, monto }) => LG.contraofertar(s.t.mk, yo, n, monto),
};
export function jugada(s, rol, nombre, datos, texto, chars, rng = Math.random) {
	if (s.fase !== "mercado" || !JUGADAS[nombre]) return nada("El mercado está cerrado.");
	if (esCoop(s, rol)) {
		if (s.prop.some((p) => p.nombre === nombre && p.datos.k === datos.k)) return nada("Eso ya está esperando autorización.");
		s.prop.push({ por: rol, nombre, datos, texto, club: s.jug[rol].club, si: [] });
		s.listo = {};
		return { ok: true, texto: `Falta que autorice: ${nombres(s, socios(s, rol))}.` };
	}
	const r = JUGADAS[nombre](s, indiceClub(s, rol), datos, chars, rng);
	if (r.ok) s.listo = {};
	return r;
}
export function autorizar(s, rol, n, si, chars, rng = Math.random) {
	const p = s.prop?.[n];
	if (!p || p.por === rol || p.club !== s.jug[rol].club || p.si.includes(rol) || s.fase !== "mercado") return nada();
	s.listo = {};
	if (!si) { s.prop.splice(n, 1); return { ok: true, texto: "No se autorizó." }; }
	p.si.push(rol);
	const faltan = socios(s, p.por).filter((r) => !p.si.includes(r));
	if (faltan.length) return { ok: true, texto: `Falta que autorice: ${nombres(s, faltan)}.` };
	s.prop.splice(n, 1);
	return JUGADAS[p.nombre](s, indiceClub(s, rol), p.datos, chars, rng);
}
// Averiguar no mueve nada: lo hace cualquiera de los dos.
export function investigar(s, rol, k, chars) {
	if (s.fase !== "mercado") return nada("El mercado está cerrado.");
	const r = LG.investigar(s.t.mk, CA.libresLiga(s.t, chars), indiceClub(s, rol), k);
	if (r.ok) s.listo = {};
	return r;
}
// ---- etiquetas ----
export const ETIQUETAS = { capitan: "©️ Capitán", indiscutido: "🌟 Indiscutido", titular: "✅ Titular", suplente: "🪑 Suplente" };
const planteles = (s) => s.t?.mk?.eq || s.t?.eq || [];
// La etiqueta "capitán" no es de adorno: ese pasa a ser el capitán del club.
function ponerCapitanes(s) {
	for (const e of planteles(s)) {
		const cap = Object.entries(s.etiq?.[e.n] || {}).find(([k, et]) => et === "capitan" && e.c.some((j) => j.k === k));
		if (cap) e.cap = cap[0];
	}
}
// Poner o sacar (tocando de nuevo) la etiqueta de un jugador propio. Capitán hay uno solo.
export function etiquetar(s, rol, k, et) {
	const n = s.jug[rol].club, e = planteles(s).find((x) => x.n === n);
	if (!e?.c.some((j) => j.k === k) || !ETIQUETAS[et]) return { ok: false, texto: "No es de tu plantel." };
	const mias = ((s.etiq ||= {})[n] ||= {}), sacar = mias[k] === et;
	if (s.fase === "pelea" && (et === "capitan" || mias[k] === "capitan")) return { ok: false, texto: "El capitán no se cambia con la fecha en juego." };
	if (et === "capitan") for (const x of Object.keys(mias)) if (mias[x] === "capitan") delete mias[x];
	const era = mias[k];
	if (sacar) delete mias[k]; else mias[k] = et;
	if (era === "capitan" || (sacar && et === "capitan")) e.cap = LG.capitan(e);
	ponerCapitanes(s);
	return { ok: true, texto: "" };
}
// El apodo que le pone cada uno a un jugador de su plantel (vacío = sacarlo).
export function apodar(s, rol, k, texto) {
	const n = s.jug[rol].club;
	if (!planteles(s).find((x) => x.n === n)?.c.some((j) => j.k === k)) return { ok: false, texto: "No es de tu plantel." };
	const apodo = String(texto || "").replace(/\s+/g, " ").trim().slice(0, 24), mios = ((s.apodos ||= {})[n] ||= {});
	if (apodo) mios[k] = apodo; else delete mios[k];
	return { ok: true, texto: apodo ? `Ahora le dicen «${apodo}».` : "Apodo sacado." };
}
// ---- acuerdos de palabra para el próximo mercado ----
// Entre mercado y mercado se habla con el jugador: si acepta el contrato, queda apalabrado con ese club.
// Con dos ofertas, el jugador elige: la que paga más; si pagan igual, mejor lugar y después más temporadas.
const ORDEN_LUGAR = Object.keys(LG.ROLES_CONTRATO);
export const mejorContrato = (a, b) => (a.sueldo - b.sueldo || ORDEN_LUGAR.indexOf(b.rol) - ORDEN_LUGAR.indexOf(a.rol) || a.anios - b.anios) > 0;
export function contactar(s, rol, k, { sueldo, lugar, anios }, chars) {
	const no = (texto) => ({ ok: false, texto }), t = s.t;
	if (!["previa", "fecha", "pelea"].includes(s.fase) || !t?.eq) return no("Con el mercado abierto se negocia directamente.");
	const n = s.jug[rol].club, paga = Math.floor(+sueldo || 0), a = Math.floor(+anios || 0);
	if (!LG.ROLES_CONTRATO[lugar] || a < 1 || a > 3 || paga < 1) return no("Completá sueldo, lugar y temporadas.");
	const duenio = t.eq.find((e) => e.c.some((j) => j.k === k));
	if (duenio?.n === n) return no("Ya es de tu club.");
	const j = duenio ? duenio.c.find((x) => x.k === k) : CA.libresLiga({ ...t, stats: s.stats }, chars).find((x) => x.k === k);
	if (!j) return no("No se puede contactar.");
	const todos = (s.acuerdos ||= {});
	const antes = todos[k], rival = antes && antes.n !== n ? antes : null;
	if (antes?.n !== n && Object.values(todos).filter((x) => x.n === n).length >= LG.MAX_PALABRAS) return no(`Como mucho ${LG.MAX_PALABRAS} acuerdos: soltá uno.`);
	const pide = LG.pretension({ edicion: t.edicion }, k, j, lugar, a);
	if (paga < pide) return no(`El jugador: «Por eso quiero ${pide} 🪙 de contrato».`);
	const nuevo = { n, id: j.id, sueldo: paga, rol: lugar, anios: a };
	if (rival && !mejorContrato(nuevo, rival)) return no("El jugador: «Ya tengo una oferta mejor o igual. Mejorala».");
	// al que le ganaron la pulseada le queda anotado
	const perdio = (antes?.perdio || []).filter((x) => x !== n);
	if (rival) perdio.push(rival.n);
	todos[k] = { ...nuevo, ...(perdio.length ? { perdio } : {}) };
	return { ok: true, texto: rival ? "¡Elige tu contrato! Ahora te dio su palabra a vos." : "¡Te dio su palabra! Aparece en tus negocios cuando abra el mercado." };
}
export function soltarPalabra(s, rol, k) {
	if (s.acuerdos?.[k]?.n !== s.jug[rol].club) return { ok: false, texto: "" };
	delete s.acuerdos[k];
	return { ok: true, texto: "Acuerdo deshecho." };
}
// ---- el banco ----
export function banco(s, rol, claves) {
	if (s.fase !== "previa") return { ok: false, texto: "Ahora no se puede cambiar." };
	try { CA.elegirBanco(s.t, s.jug[rol].club, claves); } catch (e) { return { ok: false, texto: e.message }; }
	delete s.listo[rol];
	return { ok: true, texto: "Banco anotado." };
}
// ---- los 5 ----
export function cinco(s, rol, claves, chars, rng = Math.random) {
	if (s.fase !== "previa") return { ok: false, texto: "Ahora no se puede cambiar." };
	const n = s.jug[rol].club;
	s.t.humanos = clubes(s);
	try { CA.elegirCinco(s.t, n, claves, chars, rng); } catch (e) { return { ok: false, texto: e.message }; }
	s.cinco[n] = claves;
	delete s.listo[rol];
	return { ok: true, texto: "Listo, esos 5 juegan." };
}
