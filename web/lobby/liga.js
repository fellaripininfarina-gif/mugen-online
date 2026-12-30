// SHONEN RIVALS — LIGA SHONEN. Módulo puro (sin DOM ni red).
// 20 clubes de hasta 10 personajes (5 titulares y el resto suplentes), 10 en la zona A y 10 en la B. Los planteles se
// conservan de una temporada a la otra. Antes de cada temporada hay un mercado en ShonenCoin: el presidente de cada
// club propone y el dueño de la liga (el usuario) autoriza o rechaza cada movimiento. 9 fechas todos contra todos dentro de
// la zona y después los 8 mejores de cada zona a eliminación directa. Cada partido son 5 peleas uno contra uno.
// La fecha n se guarda en torneos/liga<edición>f<n>: `lp` = peleas (JSON); la 1.ª además `mer` = equipos y mercado (JSON).
export const NOMBRE_LIGA = "LIGA SHONEN", MONEDA = "ShonenCoin";
export const CUPO = 10, MINIMO = 8, CADA_SUELDO = 4;
export const EQUIPOS_POR_ZONA = 10, PLANTEL = 10, TITULARES = 5, FECHAS_ZONA = 9, FECHAS = 13, DIAS = 7, CLASIFICAN = 8;
export const ETAPAS = { 10: "OCTAVOS DE FINAL", 11: "CUARTOS DE FINAL", 12: "SEMIFINALES", 13: "FINAL" };
export const nombreFecha = (f) => ETAPAS[f] || `FECHA ${f}`;

// Personalidades de mercado: `ganas` = cuántas veces por día sale a buscar; `gasto` = parte de su plata que arriesga
// en una operación; `pide` = cuánto más que el precio exige para vender; `busca` = a quién prefiere.
export const PERFILES = {
	galactico: { nombre: "Galáctico", lema: "Va por las estrellas, cueste lo que cueste", ganas: 0.65, gasto: 1, pide: 1.8, roba: 0.6 },
	cantera: { nombre: "Cantera", lema: "Busca baratos que rindan", ganas: 0.5, gasto: 0.5, pide: 1.3, roba: 0.15 },
	negociante: { nombre: "Negociante", lema: "Vende caro y compra justo", ganas: 0.55, gasto: 0.6, pide: 1.15, roba: 0.35 },
	ahorrador: { nombre: "Ahorrador", lema: "Cuida cada moneda", ganas: 0.25, gasto: 0.3, pide: 1.25, roba: 0.1 },
	apostador: { nombre: "Apostador", lema: "Compra por corazonada", ganas: 0.6, gasto: 0.9, pide: 1.3, roba: 0.3 },
	analista: { nombre: "Analista", lema: "Compra mirando el ranking", ganas: 0.45, gasto: 0.7, pide: 1.45, roba: 0.4 },
	hincha: { nombre: "Hincha", lema: "Quiere juntar personajes del mismo anime", ganas: 0.45, gasto: 0.7, pide: 1.6, roba: 0.3 },
};
// Los 20 clubes y presidentes que eligió el usuario. Los clásicos van de a pares (0-1, 2-3 … 16-17) y siempre caen
// en la misma zona; Vélez (18) y Tigre (19) no tienen.
export const CLUBES = [
	["Rosario Central", "💛", "#ffd93d", "hincha"], ["Newell's Old Boys", "🔴", "#e5484d", "cantera"], ["Banfield", "🪛", "#3ddc84", "ahorrador"], ["Lanús", "🍷", "#c0486a", "cantera"],
	["Boca Juniors", "⚓", "#4f7dff", "galactico"], ["River Plate", "💰", "#ff6a6a", "galactico"], ["Colón", "🐟", "#ff5c4d", "apostador"], ["Unión", "🎩", "#e8e8e8", "ahorrador"],
	["Argentinos Juniors", "🐞", "#ff7b72", "cantera"], ["Platense", "🦑", "#c9a27a", "apostador"], ["Independiente", "😈", "#ff4040", "apostador"], ["Racing Club", "🎓", "#7cc4ff", "galactico"],
	["Talleres", "🛠️", "#6f8cff", "negociante"], ["Belgrano", "🏴‍☠️", "#8fd3ff", "hincha"], ["San Lorenzo", "🐦‍⬛", "#8f9cff", "hincha"], ["Huracán", "🎈", "#f4f4f4", "analista"],
	["Estudiantes", "🦁", "#ff8a8a", "analista"], ["Gimnasia", "🐺", "#9db8d8", "negociante"], ["Vélez Sarsfield", "🏰", "#b9c8ff", "negociante"], ["Tigre", "🐯", "#f0c24b", "analista"],
];
export const clasicoDe = (n) => (n < 18 ? n ^ 1 : null);
export const esClasicoClub = (a, b) => clasicoDe(a) === b;

export const PRESIDENTES = ["Gonzalo Belloso", "Ignacio Boero", "Matías Mariotto", "Nicolás Russo", "Juan Román Riquelme", "Stefano Di Carlo", "José Alonso", "Luis Spahn",
	"Cristian Malaspina", "Gastón Arcieri", "Luciano Nakis", "Diego Milito", "Andrés Fassi", "Luis Fabián Artime", "Marcelo Culotta", "Abel Poza", "Juan Sebastián Verón", "Carlos Anacleto", "Nelson Pugliese", "Martín Suárez"];
const BASE = { S: 200, 1: 100, 2: 70, 3: 50, 4: 35, 5: 25 };
// Precio en ShonenCoin: el tier, lo que rindió (índice del ranking) y su puesto.
export const precio = (tier, indice = 0, pos = 0) => (BASE[tier] || 30) + Math.min(60, Math.floor(Math.max(0, indice) / 4)) + (!pos ? 0 : pos <= 10 ? 40 : pos <= 25 ? 25 : pos <= 50 ? 15 : pos <= 100 ? 8 : 0);
// Cuanto más tier S le toca de entrada, menos plata tiene.
export const presupuesto = (cuantosS) => Math.max(100, 400 - 50 * cuantosS);
// Contrato: lo que gana cada jugador y se le paga cada 4 fechas (fechas 1, 5, 9 y 13).
export const sueldo = (p) => Math.max(1, Math.round(p / 20));
export const masaSalarial = (e) => e.c.reduce((n, j) => n + (j.sal ?? sueldo(j.p)), 0);
export const pagosHechos = (fecha) => Math.floor((fecha - 1) / CADA_SUELDO) + 1;
export const saldo = (e, fecha) => e.din - pagosHechos(fecha) * masaSalarial(e);

// Premios en ShonenCoin según hasta dónde llegó; se suman al presupuesto de la edición siguiente.
export const PREMIOS_LIGA = { campeon: 300, sub: 200, semi: 120, cuartos: 80, octavos: 50 };
// { club: monedas } de una edición terminada (vacío si todavía no se jugó la final).
export function premiosLiga(eq, peleas) {
	const jugados = partidosJugados(peleas), out = {};
	if (!eq || !jugados.some((m) => m.f === FECHAS)) return out;
	const puesto = { 10: "octavos", 11: "cuartos", 12: "semi", 13: "sub" };
	for (const m of jugados) {
		if (m.f <= FECHAS_ZONA) continue;
		const [gana, pierde] = m.wa > m.wb ? [m.a, m.b] : [m.b, m.a];
		out[eq[pierde].n] = PREMIOS_LIGA[puesto[m.f]];
		if (m.f === FECHAS) out[eq[gana].n] = PREMIOS_LIGA.campeon;
	}
	return out;
}

const azar = (arr, rng) => {
	const a = arr.slice();
	for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rng() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
	return a;
};
const uno = (arr, rng) => arr[Math.floor(rng() * arr.length)];

// Fuerza para armar el equipo: primero el tier, después lo que rindió.
export const fuerza = (j) => (BASE[j.t] || 30) * 10 + (j.r || 0);

// ---- bombas del mercado ----
// Los ganadores de la última entrega de premios y los campeones vigentes (el último de cada torneo) son bombas:
// valen 30 % más, todos los clubes los quieren y su dueño no los suelta fácil.
export const PLUS_BOMBA = 0.3;
export function bombas(torneos, premios = null) {
	const out = {};
	const dar = (k, titulo) => { if (k && !(out[k] ||= []).includes(titulo)) out[k].push(titulo); };
	const tanda = premios?.tandas?.at(-1);
	dar(tanda?.poder, "🏅 Poder Dorado");
	dar(tanda?.copa, "👑 La Corona Shonen");
	dar(tanda?.vict, "⚔️ Más victorias");
	dar(tanda?.part, "🎟️ Más participaciones");
	const lista = Object.values(torneos || {}).filter(Boolean).sort((a, b) => (a.fecha || 0) - (b.fecha || 0));
	const ultimo = (tipo, vale = () => true) => lista.filter((t) => t.tipo === tipo && t.campeon?.clave && vale(t)).at(-1)?.campeon.clave;
	dar(ultimo("normal"), "🏆 Campeón vigente");
	dar(ultimo("oro"), "🥇 Shonen de Oro");
	dar(ultimo("classic"), "⚔️ Campeón del Classic");
	dar(ultimo("arcade", (t) => t.puesto === 1), "🕹️ Campeón del Arcade Dorado");
	dar(ultimo("super", (t) => Array.isArray(t.sig) && t.sig.length === 1), "🔥 Campeón del Súper Torneo");
	return out;
}

// Orden de los clubes en las zonas (los primeros 10 son la A): cada clásico queda junto en una zona.
export function zonas(rng = Math.random) {
	const pares = azar(Array.from({ length: 9 }, (_, i) => [2 * i, 2 * i + 1]), rng);
	return [...azar(pares.slice(0, 5).flat(), rng), ...azar([...pares.slice(5).flat(), 18, 19], rng)];
}

// ---- planteles y mercado ----
// `stats` = { clave: { indice, pos } }. Jugador: { k, id, t, p, sal, r, s, pct?: { n, v }, prest?: { de, opc } }.
export function fichas(chars, clave, stats = {}, rng = Math.random, estrellas = {}) {
	const porClave = new Map();
	for (const c of chars) { const k = clave(c); if (!porClave.has(k)) porClave.set(k, []); porClave.get(k).push(c); }
	return new Map([...porClave].map(([k, vs]) => {
		const c = uno(vs, rng), st = stats[k] || {}, b = estrellas[k], p = Math.round(precio(c.tier, st.indice, st.pos) * (b ? 1 + PLUS_BOMBA : 1));
		return [k, { k, id: c.id, t: String(c.tier ?? "3"), p, sal: sueldo(p), r: Math.max(0, st.indice || 0), s: c.serie || "", ...(b ? { b } : {}) }];
	}));
}
const perfilDe = (e) => PERFILES[CLUBES[e.n][3]];
const porNumero = (eq, n) => eq.findIndex((e) => e.n === n);
// Los ídolos: el club se encariñó y no los vende, no los presta ni los libera.
export const MAX_IDOLOS = 3, VENTAS_POR_CLUB = 2;
export const esIdolo = (e, k) => !!e.idolos?.includes(k);
function encariñar(e, triunfos) {
	const propios = e.c.filter((j) => !j.prest);
	const ids = (e.idolos || []).filter((k) => propios.some((j) => j.k === k));
	// primero los que se lo ganaron en la cancha, después las figuras del plantel
	for (const j of propios.filter((x) => (triunfos[x.k] || 0) >= 5).sort((a, b) => triunfos[b.k] - triunfos[a.k])) if (ids.length < MAX_IDOLOS && !ids.includes(j.k)) ids.push(j.k);
	for (const j of propios.slice().sort((a, b) => fuerza(b) - fuerza(a))) if (ids.length < 2 && !ids.includes(j.k)) ids.push(j.k);
	e.idolos = ids;
}
const peor = (e) => e.c.filter((j) => !j.prest && !esIdolo(e, j.k)).sort((a, b) => fuerza(a) - fuerza(b))[0];
const volver = (eq, e, j) => { // fin del préstamo: vuelve a su club (si no hay lugar, el club libera al más flojo)
	const dueño = eq[porNumero(eq, j.prest.de)];
	e.c.splice(e.c.indexOf(j), 1);
	delete j.prest;
	if (dueño.c.length >= CUPO) dueño.c.splice(dueño.c.indexOf(peor(dueño)), 1);
	dueño.c.push(j);
};

// Abre el mercado. `previo` = planteles con los que terminó la temporada anterior (null en la primera).
export function abrirMercado({ chars, clave, stats = {}, previo = null, premios = {}, triunfos = {}, edicion = 1, estrellas = {}, rng = Math.random }) {
	const todas = fichas(chars, clave, stats, rng, estrellas);
	let eq;
	const cola = [];
	if (!previo) {
		if (todas.size < 2 * EQUIPOS_POR_ZONA * PLANTEL) throw new Error("No hay suficientes personajes para la " + NOMBRE_LIGA);
		const lista = azar([...todas.values()], rng);
		eq = zonas(rng).map((n, i) => ({ n, c: lista.slice(i * PLANTEL, (i + 1) * PLANTEL) }));
		for (const e of eq) { e.pre = 0; e.din = e.ini = presupuesto(e.c.filter((j) => j.t === "S").length); }
	} else {
		const orden = zonas(rng);
		eq = [...previo].sort((x, y) => orden.indexOf(x.n) - orden.indexOf(y.n)).map((e) => ({
			n: e.n,
			// cada temporada se actualizan el precio y el sueldo según lo que rindió
			c: e.c.map((j) => { const f = todas.get(j.k); return { ...j, b: f?.b, ...(f ? { id: f.id === j.id ? f.id : j.id, p: f.p, sal: f.sal, r: f.r, t: f.t, s: f.s } : {}) }; }),
			din: saldo(e, FECHAS), pre: premios[e.n] || 0, idolos: e.idolos || [],
		}));
		for (const e of eq) { e.din += presupuesto(e.c.filter((j) => j.t === "S" && !j.prest).length) + e.pre; e.ini = e.din; }
		for (const e of eq) for (const j of e.c.filter((x) => x.prest)) {
			if (j.prest.opc) cola.push({ d: 1, tipo: "ejercer", e: eq.indexOf(e), o: porNumero(eq, j.prest.de), k: j.k, id: j.id, m: j.prest.opc });
			else volver(eq, e, j);
		}
	}
	for (const e of eq) encariñar(e, triunfos);
	const turnos = [];
	for (let d = 1; d <= DIAS; d++) for (const i of azar(eq.map((_, i) => i), rng)) if (rng() < perfilDe(eq[i]).ganas) turnos.push([d, i]);
	return { eq, turnos, cola, pend: null, mov: [], tocados: [], triunfos, ventas: {}, edicion };
}

// Las normas que el dueño chequea antes de autorizar.
export function normas(mk, op) {
	const e = mk.eq[op.e], o = op.o == null ? null : mk.eq[op.o], out = [];
	out.push({ ok: e.din >= op.m, texto: `Tiene la plata: ${e.din} en caja, paga ${op.m}` });
	if (op.tipo !== "ejercer") out.push({ ok: e.c.length < CUPO || !!op.baja, texto: e.c.length < CUPO ? `Hay cupo: tiene ${e.c.length} de ${CUPO}` : op.baja ? `Plantel completo: libera a uno para hacer lugar` : `Plantel completo (${CUPO}) y no libera a nadie` });
	if (o && (op.tipo === "compra" || op.tipo === "prestamo")) out.push({ ok: o.c.length - 1 >= MINIMO, texto: `El que vende queda con ${o.c.length - 1} (mínimo ${MINIMO})` });
	const j = (op.tipo === "ejercer" ? e : o)?.c.find((x) => x.k === op.k);
	if (op.tipo === "compra" || op.tipo === "prestamo") out.push({ ok: !j?.prest, texto: j?.prest ? "El jugador está a préstamo: no lo pueden negociar" : "El jugador es del club que lo ofrece" });
	return out;
}
export const enNorma = (mk, op) => normas(mk, op).every((x) => x.ok);

// La charla entre presidentes: oferta, contraoferta y, si se acercan, acuerdo. `q` = club que habla.
const FRASES = {
	abre: ["Nos interesa {j}. Ofrecemos {m}.", "Vengo por {j}: pongo {m} sobre la mesa.", "Queremos a {j}. ¿Lo hablamos por {m}?"],
	pide: ["Por menos de {m} no se mueve.", "Ni hablar. Son {m}.", "Es importante para nosotros: {m}.", "Me estás cargando. Quiero {m}."],
	sube: ["Estiro hasta {m}.", "Hagamos un esfuerzo: {m}.", "Última mejora: {m}.", "Mirá que no sobra la plata… {m}."],
	baja: ["Te lo dejo en {m}.", "Por ser ustedes, {m}.", "Bajo a {m}, no más."],
	si: ["Trato hecho por {m}.", "Cerrado en {m}. Cuidalo.", "Dale, {m} y es tuyo."],
	no: ["No llegamos. Se cae.", "Así no. Se queda con nosotros.", "Se terminó la charla."],
};
export function negociar({ e, o, nombre, precio: valor, minimo, maximo, rng }) {
	const charla = [], dice = (q, tipo, m) => charla.push({ q, t: uno(FRASES[tipo], rng).replace("{j}", nombre).replace("{m}", `${m} 🪙`) });
	let oferta = Math.max(1, Math.min(maximo, Math.round(valor * 0.8))), pedido = Math.max(oferta + 1, Math.round(minimo * 1.3));
	dice(e, "abre", oferta); dice(o, "pide", pedido);
	for (let i = 0; i < 3 && oferta < pedido; i++) {
		const sube = Math.min(maximo, Math.round((oferta + pedido) / 2));
		if (sube <= oferta) break;
		oferta = sube; dice(e, "sube", oferta);
		if (oferta >= minimo && (oferta >= pedido * 0.92 || i === 2)) break;
		pedido = Math.max(minimo, Math.round((pedido + oferta) / 2)); dice(o, "baja", pedido);
	}
	const trato = oferta >= minimo;
	dice(trato ? o : e, trato ? "si" : "no", oferta);
	return { trato, monto: oferta, charla };
}

// La próxima operación para autorizar (queda en mk.pend); null = se cerró el mercado.
export function proponer(mk, libres, rng = Math.random) {
	if (mk.pend) return mk.pend;
	if (mk.cola.length) return (mk.pend = mk.cola.shift());
	const eq = mk.eq, ocupados = new Set(eq.flatMap((e) => e.c.map((j) => j.k)));
	const gusto = (e, j) => gustoBase(e, j) + (j.b ? 700 : 0);
	const gustoBase = (e, j) => {
		const tipo = CLUBES[e.n][3];
		if (tipo === "galactico") return fuerza(j) + j.p * 3;
		if (tipo === "cantera") return fuerza(j) + j.r * 8 - j.p * 4;
		if (tipo === "analista") return j.r * 10 + fuerza(j) / 2;
		if (tipo === "apostador") return fuerza(j) / 2 + rng() * 900;
		if (tipo === "hincha") return fuerza(j) + 400 * e.c.filter((x) => x !== j && x.s && x.s === j.s).length;
		return fuerza(j);
	};
	const nombre = mk.nombres || ((k) => k);
	while (mk.turnos.length) {
		const [d, i] = mk.turnos.shift(), e = eq[i], P = perfilDe(e);
		const flojo = peor(e);
		if (!flojo) continue;
		const baja = e.c.length >= CUPO ? { baja: flojo.k, bajaId: flojo.id } : {};
		// un jugador le sirve si es mejor que su quinto titular
		const quinto = e.c.map((x) => gusto(e, x)).sort((a, b) => b - a)[TITULARES - 1] ?? 0;
		const piso = Math.max(gusto(e, flojo), CLUBES[e.n][3] === "apostador" ? 0 : quinto);
		// de vez en cuando un presidente se manda una fuera de norma: el dueño tiene que frenarla
		const trampa = rng() < 0.07;
		const caja = Math.max(0, e.din - masaSalarial(e));
		const tope = trampa ? Infinity : Math.floor(caja * (0.4 + 0.6 * P.gasto));
		const elegir = (lista, costo) => azar(lista, rng).slice(0, 40).filter((x) => !mk.tocados.includes((x.j || x).k) && (trampa || costo(x) <= tope))
			.map((x) => [gusto(e, x.j || x), x]).filter(([g]) => g > piso).sort((a, b) => b[0] - a[0])[0]?.[1];
		const motivo = (j) => CLUBES[e.n][3] === "hincha" && e.c.some((x) => x.s === j.s) ? `Ya tenemos gente de ${j.s}: con él cierra el grupo.` : CLUBES[e.n][3] === "cantera" && j.p <= 70 ? "Es barato y rinde: justo lo nuestro." : "Mejora a nuestros titulares, nos sirve.";
		if (rng() < P.roba + 0.25) {
			// va a buscar a un jugador de otro club: compra, préstamo o préstamo con opción
			const forma = rng();
			const tipo = forma < 0.55 ? "compra" : "prestamo";
			const conOpcion = tipo === "prestamo" && forma < 0.8;
			const pct = tipo === "compra" && rng() < 0.45 ? uno([10, 20, 30, 40, 50], rng) : 0;
			const parte = tipo === "compra" ? 1 - (pct / 100) * 0.8 : 0.15;
			const otros = eq.flatMap((o, oi) => (oi === i || (!trampa && (o.c.length <= MINIMO || (mk.ventas[oi] || 0) >= VENTAS_POR_CLUB)) ? [] : o.c.filter((j) => !j.prest).map((j) => ({ j, o: oi }))));
			const x = elegir(otros, (x) => Math.round(x.j.p * parte));
			if (!x) continue;
			const o = eq[x.o], op = { d, tipo, e: i, o: x.o, k: x.j.k, id: x.j.id, ...(x.j.b ? { bomba: x.j.b } : {}), por: motivo(x.j), ...baja, ...(pct ? { pct } : {}) };
			mk.tocados.push(x.j.k);
			if (esIdolo(o, x.j.k)) {
				mk.mov.push({ ...op, m: 0, res: "no", charla: [{ q: i, t: `¿Cuánto por ${nombre(x.j.k)}?` }, { q: x.o, t: uno(["Ni lo sueñes: es intransferible.", "Ese no se vende. Es el alma del club.", "Ni por todo el oro del mundo."], rng) }] });
				continue;
			}
			// lo que pide el dueño del pase: más si es titular o ya le ganó peleas, menos si le sobra
			const titular = o.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).indexOf(x.j) < TITULARES;
			const apego = (titular ? 1.2 : 0.75) + (x.j.b ? 0.3 : 0) + Math.min(0.5, (mk.triunfos[x.j.k] || 0) * 0.07);
			const rival = esClasicoClub(e.n, o.n);
			const minimo = Math.max(1, Math.round(x.j.p * (1 + (perfilDe(o).pide - 1) * 0.5) * apego * parte * 0.85 * (rival ? 1.6 : 1)));
			const maximo = Math.max(1, Math.round(Math.min(tope, x.j.p * parte * (1.15 + P.gasto * 0.8 + rng() * 0.5))));
			const n = negociar({ e: i, o: x.o, nombre: nombre(x.j.k), precio: x.j.p * parte, minimo, maximo: trampa ? Math.max(maximo, minimo, e.din + 20) : maximo, rng });
			if (rival) n.charla.splice(1, 0, { q: x.o, t: "¿Al clásico? Te va a salir bastante más caro." });
			Object.assign(op, { m: n.monto, charla: n.charla, ...(conOpcion ? { opc: Math.round(x.j.p * perfilDe(o).pide * apego) } : {}) });
			if (!n.trato) { mk.mov.push({ ...op, res: "no" }); continue; }
			return (mk.pend = op);
		}
		const x = elegir(libres.filter((j) => !ocupados.has(j.k)), (j) => j.p);
		if (!x) continue;
		return (mk.pend = { ...(x.b ? { bomba: x.b } : {}), d, tipo: "libre", e: i, o: null, k: x.k, id: x.id, m: x.p, j: x, por: motivo(x), ...baja });
	}
	return null;
}

// El dueño decide. Lo que no está en norma no se puede autorizar. Devuelve true si quedó hecho.
export function resolver(mk, aprobar) {
	const op = mk.pend;
	if (!op) return false;
	const ok = aprobar && enNorma(mk, op), eq = mk.eq, e = eq[op.e], o = op.o == null ? null : eq[op.o];
	mk.pend = null;
	const { j: ficha, ...limpia } = op;
	mk.mov.push({ ...limpia, res: ok ? "ok" : "rechazado" });
	if (!mk.tocados.includes(op.k)) mk.tocados.push(op.k);
	if (op.tipo === "ejercer") {
		const j = e.c.find((x) => x.k === op.k);
		if (ok) { e.din -= op.m; o.din += op.m; delete j.prest; j.desde = mk.edicion; } else volver(eq, e, j);
		return ok;
	}
	if (!ok) return false;
	if (op.baja) e.c.splice(e.c.findIndex((x) => x.k === op.baja), 1);
	e.din -= op.m;
	if (op.tipo === "libre") e.c.push({ ...ficha, desde: mk.edicion });
	else {
		const j = o.c.splice(o.c.findIndex((x) => x.k === op.k), 1)[0];
		let cobra = op.m;
		mk.ventas[op.o] = (mk.ventas[op.o] || 0) + 1;
		if (op.tipo === "compra") {
			j.desde = mk.edicion;
			// si un club anterior se había quedado con un porcentaje, lo cobra ahora
			const antes = j.pct && j.pct.n !== o.n ? eq[porNumero(eq, j.pct.n)] : null;
			if (antes) { const parte = Math.round(op.m * j.pct.v / 100); antes.din += parte; cobra -= parte; }
			if (op.pct) j.pct = { n: o.n, v: op.pct }; else delete j.pct;
		} else j.prest = { de: o.n, ...(op.opc ? { opc: op.opc } : {}) };
		o.din += cobra;
		e.c.push(j);
	}
	return true;
}
// El capitán: el más longevo del club; a igual antigüedad, el ídolo; después el más regular (más peleas ganadas).
export function capitan(e, triunfos = {}) {
	return e.c.filter((j) => !j.prest).sort((a, b) => (a.desde || 1) - (b.desde || 1) || esIdolo(e, b.k) - esIdolo(e, a.k) || (triunfos[b.k] || 0) - (triunfos[a.k] || 0) || fuerza(b) - fuerza(a))[0]?.k || null;
}
export const ponerCapitanes = (eq, triunfos) => { for (const e of eq) e.cap = capitan(e, triunfos); };
export const ordenarPlanteles = (eq) => { for (const e of eq) e.c.sort((a, b) => fuerza(b) - fuerza(a)); };

// ---- calendario ----
// Fecha 1 a 9 de una zona de 10 (método del círculo): pares de posiciones 0..9.
export function cruzarZona(fecha) {
	const resto = [1, 2, 3, 4, 5, 6, 7, 8, 9], j = (fecha - 1) % 9;
	const o = [0, ...resto.slice(j), ...resto.slice(0, j)];
	return [0, 1, 2, 3, 4].map((i) => (fecha % 2 ? [o[i], o[9 - i]] : [o[9 - i], o[i]]));
}

// Partidos ya jugados: [{ f, g, a, b, wa, wb, ra, rb }] (wa/wb = peleas ganadas; ra/rb = rounds).
export function partidosJugados(peleas) {
	const m = new Map();
	for (const x of peleas) {
		const k = `${x.f}:${x.g}`;
		if (!m.has(k)) m.set(k, { f: x.f, g: x.g, a: x.ea, b: x.eb, wa: 0, wb: 0, ra: 0, rb: 0, ca: 0, cb: 0 });
		const p = m.get(k);
		p.wa += x.wa > x.wb ? 1 : 0; p.wb += x.wb > x.wa ? 1 : 0; p.ra += x.wa; p.rb += x.wb;
		// el capitán: ganar suma un punto extra en la tabla; perder en empate, también uno
		if (x.cp & 1 && (x.wa > x.wb || x.em)) p.ca++;
		if (x.cp & 2 && (x.wb > x.wa || x.em)) p.cb++;
	}
	return [...m.values()];
}

// Tabla de una zona (0 = A, 1 = B): 3 puntos por partido ganado; después peleas y rounds de diferencia.
export function tablaZona(peleas, z) {
	const filas = Array.from({ length: EQUIPOS_POR_ZONA }, (_, i) => ({ e: z * EQUIPOS_POR_ZONA + i, pj: 0, g: 0, p: 0, gf: 0, gc: 0, rf: 0, rc: 0, pts: 0 }));
	for (const m of partidosJugados(peleas)) {
		if (m.f > FECHAS_ZONA || Math.floor(m.a / EQUIPOS_POR_ZONA) !== z) continue;
		for (const [e, w, l, rw, rl, cap] of [[m.a, m.wa, m.wb, m.ra, m.rb, m.ca], [m.b, m.wb, m.wa, m.rb, m.ra, m.cb]]) {
			const f = filas[e - z * EQUIPOS_POR_ZONA];
			f.pj++; f.gf += w; f.gc += l; f.rf += rw; f.rc += rl;
			if (w > l) { f.g++; f.pts += 3; } else f.p++;
			if (cap) f.pts += 1;
		}
	}
	return filas.sort((x, y) => y.pts - x.pts || (y.gf - y.gc) - (x.gf - x.gc) || (y.rf - y.rc) - (x.rf - x.rc) || y.rf - x.rf || x.e - y.e);
}

// Los partidos de una fecha: [[equipo, equipo]] (índices 0..19).
export function cruces(fecha, peleas) {
	if (fecha <= FECHAS_ZONA) return [0, 1].flatMap((z) => cruzarZona(fecha).map(([a, b]) => [z * EQUIPOS_POR_ZONA + a, z * EQUIPOS_POR_ZONA + b]));
	if (fecha === FECHAS_ZONA + 1) {
		const A = tablaZona(peleas, 0).map((x) => x.e), B = tablaZona(peleas, 1).map((x) => x.e);
		return [[A[0], B[7]], [B[3], A[4]], [A[2], B[5]], [B[1], A[6]], [B[0], A[7]], [A[3], B[4]], [B[2], A[5]], [A[1], B[6]]];
	}
	const antes = partidosJugados(peleas).filter((m) => m.f === fecha - 1).sort((x, y) => x.g - y.g).map((m) => (m.wa > m.wb ? m.a : m.b));
	return Array.from({ length: antes.length / 2 }, (_, i) => [antes[2 * i], antes[2 * i + 1]]);
}

// Los 5 titulares de un equipo: los mejores de entrada; el que pierde dos peleas seguidas va al banco.
export function titulares(equipo, i, peleas) {
	const orden = equipo.c.map((j) => j.k);
	// el capitán siempre es titular
	if (equipo.cap && orden.indexOf(equipo.cap) >= TITULARES) { orden.splice(orden.indexOf(equipo.cap), 1); orden.splice(TITULARES - 1, 0, equipo.cap); }
	const tit = orden.slice(0, TITULARES), banco = orden.slice(TITULARES), racha = {};
	for (const x of peleas.slice().sort((a, b) => a.f - b.f)) {
		const lado = x.ea === i ? "a" : x.eb === i ? "b" : null;
		if (!lado) continue;
		const k = x["k" + lado], perdio = lado === "a" ? x.wb > x.wa : x.wa > x.wb;
		racha[k] = perdio ? (racha[k] || 0) + 1 : 0;
		const p = tit.indexOf(k);
		if (p >= 0 && racha[k] >= 2 && banco.length && k !== equipo.cap) { racha[k] = 0; tit[p] = banco.shift(); banco.push(k); }
	}
	return { tit, banco };
}

const leer = (x, def) => { try { return JSON.parse(x) ?? def; } catch { return def; } };

// Lo próximo de la Liga: { edicion, fecha, habilitada, eq, mov, peleas }. Una fecha por cada torneo normal.
export function estadoLiga(torneos) {
	const todos = torneos || {};
	let edicion = 1;
	while (todos[`liga${edicion}f${FECHAS}`]) edicion++;
	let fecha = 1;
	while (todos[`liga${edicion}f${fecha}`]) fecha++;
	const hechas = Array.from({ length: fecha - 1 }, (_, i) => todos[`liga${edicion}f${i + 1}`]);
	const mer = leer(hechas[0]?.mer, {});
	let premios = {}, previo = null;
	const triunfos = {};
	if (fecha === 1 && edicion > 1) {
		const antes = Array.from({ length: FECHAS }, (_, i) => todos[`liga${edicion - 1}f${i + 1}`]);
		previo = leer(antes[0]?.mer, {}).eq || null;
		const jugadas = antes.flatMap((t) => leer(t?.lp, []));
		premios = premiosLiga(previo, jugadas);
		for (const x of jugadas) { const k = x.wa > x.wb ? x.ka : x.kb; triunfos[k] = (triunfos[k] || 0) + 1; }
	}
	const ultima = hechas.at(-1) || (edicion > 1 ? todos[`liga${edicion - 1}f${FECHAS}`] : null);
	const habilitada = !ultima || Object.values(todos).some((t) => t?.tipo === "normal" && t.fecha > ultima.fecha);
	return { edicion, fecha, habilitada, premios, previo, triunfos, eq: mer.eq || null, mov: mer.mov || [], peleas: hechas.flatMap((t) => leer(t.lp, [])) };
}
