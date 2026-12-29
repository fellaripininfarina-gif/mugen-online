// SHONEN RIVALS — LIGA SHONEN. Módulo puro (sin DOM ni red).
// 20 equipos de 10 personajes al azar (5 titulares y 5 suplentes), 10 en la zona A y 10 en la B. Antes de arrancar
// hay un mercado en ShonenCoin donde cada club compra según su personalidad. 9 fechas todos contra todos dentro de
// la zona y después los 8 mejores de cada zona a eliminación directa. Cada partido son 5 peleas uno contra uno.
// La fecha n se guarda en torneos/liga<edición>f<n>: `lp` = peleas (JSON); la 1.ª además `mer` = equipos y mercado (JSON).
export const NOMBRE_LIGA = "LIGA SHONEN", MONEDA = "ShonenCoin";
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
export const CLUBES = [
	["Dragones del Sur", "🐉", "#2fd1b0", "galactico"], ["Atlético Relámpago", "⚡", "#ffd93d", "apostador"], ["Deportivo Sakura", "🌸", "#ff8fc4", "cantera"], ["Cuervos FC", "🦅", "#9d8cff", "negociante"],
	["Lobos de la Pampa", "🐺", "#c9b48a", "ahorrador"], ["Tiburones del Puerto", "🦈", "#3d8bff", "analista"], ["Fénix United", "🔥", "#ff5c4d", "galactico"], ["Real Kitsune", "🦊", "#ff8a1f", "hincha"],
	["Titanes de Hierro", "🛡️", "#aab4c3", "analista"], ["Sporting Luna", "🌙", "#c9b8ff", "cantera"], ["Halcones del Norte", "🪶", "#e0b36a", "negociante"], ["Unión Kraken", "🐙", "#c45cff", "apostador"],
	["Club Samurái", "⚔️", "#ff6a6a", "galactico"], ["Academia del Dojo", "🥋", "#e8e8e8", "cantera"], ["Bisontes Rojos", "🐂", "#d9433b", "apostador"], ["Jaguares Negros", "🐆", "#f0c24b", "hincha"],
	["Cometas FC", "☄️", "#7cc4ff", "analista"], ["Tornado Ninja", "🌪️", "#3ddc84", "negociante"], ["Gigantes del Oeste", "🗿", "#8fa3a0", "ahorrador"], ["Cobras Reales", "🐍", "#6fbf4a", "hincha"],
];

const BASE = { S: 150, 1: 100, 2: 70, 3: 50, 4: 35, 5: 25 };
// Precio en ShonenCoin: el tier, lo que rindió (índice del ranking) y su puesto.
export const precio = (tier, indice = 0, pos = 0) => (BASE[tier] || 30) + Math.min(60, Math.floor(Math.max(0, indice) / 4)) + (!pos ? 0 : pos <= 10 ? 40 : pos <= 25 ? 25 : pos <= 50 ? 15 : pos <= 100 ? 8 : 0);
// Cuanto más tier S le toca de entrada, menos plata tiene.
export const presupuesto = (cuantosS) => Math.max(100, 400 - 50 * cuantosS);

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

// ---- equipos y mercado ----
// `chars` = roster; `stats` = { clave: { indice, pos } }. Devuelve { eq, mov }. Jugador: { k, id, t, p, r, s }.
export function armarMercado(chars, clave, stats = {}, rng = Math.random, premios = {}) {
	const porClave = new Map();
	for (const c of chars) { const k = clave(c); if (!porClave.has(k)) porClave.set(k, []); porClave.get(k).push(c); }
	if (porClave.size < 2 * EQUIPOS_POR_ZONA * PLANTEL) throw new Error("No hay suficientes personajes para la " + NOMBRE_LIGA);
	const jugador = (k) => {
		const c = uno(porClave.get(k), rng), st = stats[k] || {};
		return { k, id: c.id, t: String(c.tier ?? "3"), p: precio(c.tier, st.indice, st.pos), r: Math.max(0, st.indice || 0), s: c.serie || "" };
	};
	const todos = azar([...porClave.keys()], rng).map(jugador);
	const eq = azar(CLUBES.map((_, n) => n), rng).map((n, i) => ({ n, c: todos.slice(i * PLANTEL, (i + 1) * PLANTEL) }));
	for (const e of eq) {
		e.pre = premios[e.n] || 0;
		e.din = e.ini = presupuesto(e.c.filter((j) => j.t === "S").length) + e.pre;
	}
	const libres = todos.slice(eq.length * PLANTEL);
	const mov = [], tocados = new Set();
	const perfil = (e) => PERFILES[CLUBES[e.n][3]];
	// cuánto le gusta un jugador a cada club
	const gusto = (e, j) => {
		const tipo = CLUBES[e.n][3];
		if (tipo === "galactico") return fuerza(j) + j.p * 3;
		if (tipo === "cantera") return fuerza(j) + j.r * 8 - j.p * 4;
		if (tipo === "analista") return j.r * 10 + fuerza(j) / 2;
		if (tipo === "apostador") return fuerza(j) / 2 + rng() * 900;
		if (tipo === "hincha") return fuerza(j) + 400 * e.c.filter((x) => x !== j && x.s && x.s === j.s).length;
		return fuerza(j);
	};
	for (let d = 1; d <= DIAS; d++) {
		for (const i of azar(eq.map((_, i) => i), rng)) {
			const e = eq[i], P = perfil(e);
			if (rng() > P.ganas) continue;
			const sale = e.c.filter((j) => !tocados.has(j.k)).map((j) => [gusto(e, j), j]).sort((a, b) => a[0] - b[0])[0];
			if (!sale) continue;
			const [piso, x] = sale;
			const tope = Math.floor(e.din * P.gasto) + x.p; // lo que vale el que se va también cuenta
			const mejor = (lista) => lista.map((j) => [gusto(e, j), j]).filter(([g]) => g > piso).sort((a, b) => b[0] - a[0])[0]?.[1];
			if (rng() < P.roba) {
				// va a buscar a la figura de otro club: paga con plata más su jugador
				const otros = eq.flatMap((o, oi) => (oi === i ? [] : o.c.filter((j) => !tocados.has(j.k)).map((j) => ({ j, oi }))));
				const muestra = azar(otros, rng).slice(0, 40);
				const y = mejor(muestra.map((m) => m.j));
				if (!y) continue;
				const { oi } = muestra.find((m) => m.j === y), o = eq[oi], oferta = Math.round(y.p * perfil(o).pide);
				const efectivo = oferta - x.p;
				if (efectivo > e.din) continue;
				if (rng() < 0.35) { mov.push({ d, tipo: "no", e: i, o: oi, k: y.k, id: y.id, m: oferta }); continue; }
				e.c[e.c.indexOf(x)] = y; o.c[o.c.indexOf(y)] = x;
				e.din -= efectivo; o.din = Math.max(0, o.din + efectivo);
				tocados.add(x.k); tocados.add(y.k);
				mov.push({ d, tipo: "pase", e: i, o: oi, k: y.k, id: y.id, s: x.k, sid: x.id, m: efectivo });
			} else {
				const y = mejor(azar(libres, rng).slice(0, 40).filter((j) => !tocados.has(j.k) && j.p <= tope));
				if (!y) continue;
				e.c[e.c.indexOf(x)] = y; libres[libres.indexOf(y)] = x;
				e.din -= y.p - x.p;
				tocados.add(x.k); tocados.add(y.k);
				mov.push({ d, tipo: "libre", e: i, k: y.k, id: y.id, s: x.k, sid: x.id, m: y.p - x.p });
			}
		}
	}
	for (const e of eq) e.c.sort((a, b) => fuerza(b) - fuerza(a));
	return { eq, mov };
}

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
		if (!m.has(k)) m.set(k, { f: x.f, g: x.g, a: x.ea, b: x.eb, wa: 0, wb: 0, ra: 0, rb: 0 });
		const p = m.get(k);
		p.wa += x.wa > x.wb ? 1 : 0; p.wb += x.wb > x.wa ? 1 : 0; p.ra += x.wa; p.rb += x.wb;
	}
	return [...m.values()];
}

// Tabla de una zona (0 = A, 1 = B): 3 puntos por partido ganado; después peleas y rounds de diferencia.
export function tablaZona(peleas, z) {
	const filas = Array.from({ length: EQUIPOS_POR_ZONA }, (_, i) => ({ e: z * EQUIPOS_POR_ZONA + i, pj: 0, g: 0, p: 0, gf: 0, gc: 0, rf: 0, rc: 0, pts: 0 }));
	for (const m of partidosJugados(peleas)) {
		if (m.f > FECHAS_ZONA || Math.floor(m.a / EQUIPOS_POR_ZONA) !== z) continue;
		for (const [e, w, l, rw, rl] of [[m.a, m.wa, m.wb, m.ra, m.rb], [m.b, m.wb, m.wa, m.rb, m.ra]]) {
			const f = filas[e - z * EQUIPOS_POR_ZONA];
			f.pj++; f.gf += w; f.gc += l; f.rf += rw; f.rc += rl;
			if (w > l) { f.g++; f.pts += 3; } else f.p++;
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
	const tit = orden.slice(0, TITULARES), banco = orden.slice(TITULARES), racha = {};
	for (const x of peleas.slice().sort((a, b) => a.f - b.f)) {
		const lado = x.ea === i ? "a" : x.eb === i ? "b" : null;
		if (!lado) continue;
		const k = x["k" + lado], perdio = lado === "a" ? x.wb > x.wa : x.wa > x.wb;
		racha[k] = perdio ? (racha[k] || 0) + 1 : 0;
		const p = tit.indexOf(k);
		if (p >= 0 && racha[k] >= 2 && banco.length) { racha[k] = 0; tit[p] = banco.shift(); banco.push(k); }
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
	let premios = {};
	if (fecha === 1 && edicion > 1) {
		const antes = Array.from({ length: FECHAS }, (_, i) => todos[`liga${edicion - 1}f${i + 1}`]);
		premios = premiosLiga(leer(antes[0]?.mer, {}).eq, antes.flatMap((t) => leer(t?.lp, [])));
	}
	const ultima = hechas.at(-1) || (edicion > 1 ? todos[`liga${edicion - 1}f${FECHAS}`] : null);
	const habilitada = !ultima || Object.values(todos).some((t) => t?.tipo === "normal" && t.fecha > ultima.fecha);
	return { edicion, fecha, habilitada, premios, eq: mer.eq || null, mov: mer.mov || [], peleas: hechas.flatMap((t) => leer(t.lp, [])) };
}
