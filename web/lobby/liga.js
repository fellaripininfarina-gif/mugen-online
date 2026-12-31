// SHONEN RIVALS — LIGA SHONEN. Módulo puro (sin DOM ni red).
// 20 clubes de hasta 15 personajes (5 titulares y el resto suplentes), todos en una sola tabla. Los planteles se
// conservan de una temporada a la otra. Antes de cada temporada hay un mercado en ShonenCoin: el presidente de cada
// club propone y el dueño de la liga (el usuario) autoriza o rechaza cada movimiento. 38 fechas todos contra todos, ida y vuelta: sale
// campeón el primero de la tabla (no hay eliminatoria). Cada partido son 5 peleas uno contra uno.
// La fecha n se guarda en torneos/liga<edición>f<n>: `lp` = peleas (JSON); la 1.ª y la 20.ª además `mer` = equipos y mercado
// (JSON). Hay mercado antes de empezar y al terminar la primera vuelta (el del final es el de la temporada siguiente).
export const NOMBRE_LIGA = "LIGA SHONEN", MONEDA = "ShonenCoin";
export const CUPO = 15, MINIMO = 5, CADA_SUELDO = 4;
export const EQUIPOS = 20, PLANTEL = 15, TITULARES = 5, FECHAS_IDA = 19, FECHAS = 38, DIAS = 7;
// Mercados (pedido del usuario): al empezar, uno corto de 7 días tras 10 fechas y el de la mitad (fecha 20).
export const FECHA_MERCADO_CORTO = 11;
export const FECHAS_MERCADO = [1, FECHA_MERCADO_CORTO, FECHAS_IDA + 1];
export const nombreFecha = (f) => `FECHA ${f}`;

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
// Los 20 clubes y presidentes que eligió el usuario. Los clásicos van de a pares (0-1, 2-3 … 16-17); Vélez (18) y Tigre (19) no tienen.
export const CLUBES = [
	["Rosario Central", "💛", "#ffd93d", "hincha"], ["Newell's Old Boys", "🔴", "#e5484d", "cantera"], ["Banfield", "🪛", "#3ddc84", "ahorrador"], ["Lanús", "🍷", "#c0486a", "cantera"],
	["Boca Juniors", "⚓", "#4f7dff", "galactico"], ["River Plate", "💰", "#ff6a6a", "galactico"], ["Colón", "🐟", "#ff5c4d", "apostador"], ["Unión", "🎩", "#e8e8e8", "ahorrador"],
	["Argentinos Juniors", "🐞", "#ff7b72", "cantera"], ["Platense", "🦑", "#c9a27a", "apostador"], ["Independiente", "😈", "#ff4040", "apostador"], ["Racing Club", "🎓", "#7cc4ff", "galactico"],
	["Talleres", "🛠️", "#6f8cff", "negociante"], ["Belgrano", "🏴‍☠️", "#8fd3ff", "hincha"], ["San Lorenzo", "🐦‍⬛", "#8f9cff", "hincha"], ["Huracán", "🎈", "#f4f4f4", "analista"],
	["Estudiantes", "🦁", "#ff8a8a", "analista"], ["Gimnasia", "🐺", "#9db8d8", "negociante"], ["Vélez Sarsfield", "🏰", "#b9c8ff", "negociante"], ["Tigre", "🐯", "#f0c24b", "analista"],
	// Segunda división (números 20 a 39), los 20 que pasó el usuario.
	["Instituto", "🔺", "#ff5c5c", "cantera"], ["Quilmes", "🍺", "#9fc5ff", "hincha"], ["Atlético de Rafaela", "🥛", "#8fe3ff", "ahorrador"], ["Ferro Carril Oeste", "🚂", "#4fd08a", "analista"],
	["Chacarita Juniors", "⚰️", "#ff7a7a", "apostador"], ["San Martín de Tucumán", "😇", "#ff6b6b", "hincha"], ["Godoy Cruz", "🍇", "#6fa8ff", "negociante"], ["All Boys", "🤍", "#e8e8e8", "cantera"],
	["Nueva Chicago", "🐂", "#5fd36a", "apostador"], ["Temperley", "🌀", "#9ad1ff", "ahorrador"], ["Los Andes", "🏔️", "#ff8f6b", "analista"], ["Chaco Forever", "🦓", "#d0d0d0", "apostador"],
	["Almirante Brown", "⛵", "#ffe066", "negociante"], ["Deportivo Morón", "🐓", "#ff9a9a", "cantera"], ["Deportivo Madryn", "🐋", "#f7d354", "ahorrador"], ["Independiente Rivadavia", "🔵", "#5b8cff", "galactico"],
	["Estudiantes de Río Cuarto", "🦌", "#7fdcff", "negociante"], ["Gimnasia y Esgrima de Mendoza", "🤺", "#e0e0e0", "analista"], ["Barracas Central", "🛢️", "#ff6a6a", "galactico"], ["Aldosivi", "🦈", "#4fe0a0", "hincha"],
];
// Clásicos fuera de las parejas de Primera (0-1, 2-3 … 16-17), por número de club. Un club puede tener más de uno.
const OTROS_CLASICOS = [
	[27, 28], [29, 30], [32, 33], [35, 37], // All Boys-Chicago, Temperley-Los Andes, Brown-Morón, el mendocino
	[18, 23], [19, 24], [2, 30], [26, 35], [12, 20], [13, 20], // Vélez-Ferro, Tigre-Chacarita, Banfield-Los Andes, Godoy Cruz-Indep. Rivadavia, Instituto con Talleres y Belgrano
];
export const rivalesClub = (n) => [...(n < 18 ? [n ^ 1] : []), ...OTROS_CLASICOS.filter((c) => c.includes(n)).map((c) => c.find((x) => x !== n))];
export const esClasicoClub = (a, b) => rivalesClub(a).includes(b);
// Al clásico casi no se le vende (pedido del usuario): los clubes del juego ni escuchan 9 de cada 10 veces, piden 2,5
// veces lo que pedirían a otro y no le prestan.
export const RECARGO_CLASICO = 2.5, CIERRA_CLASICO = 0.9;

export const PRESIDENTES = ["Gonzalo Belloso", "Ignacio Boero", "Matías Mariotto", "Nicolás Russo", "Juan Román Riquelme", "Stefano Di Carlo", "José Alonso", "Luis Spahn",
	"Cristian Malaspina", "Gastón Arcieri", "Luciano Nakis", "Diego Milito", "Andrés Fassi", "Luis Fabián Artime", "Marcelo Culotta", "Abel Poza", "Juan Sebastián Verón", "Carlos Anacleto", "Nelson Pugliese", "Martín Suárez"];
// los de la B (20 a 39)
PRESIDENTES.push("Juan Manuel Cavagliatto", "Mateo Magadán", "Francisco Paravano", "Daniel Pandolfi", "Néstor Di Pierro", "Rubén Moisello", "Alejandro Chapini", "Nicolás Cambiasso",
	"Juan Ángel Guerra", "Alberto Lecchi", "Omar Plaini", "Héctor Gómez", "Maximiliano Levy", "Gabriel Mansilla", "Ricardo Sastre", "Daniel Vila", "Alicio Dagatti", "Fernando Porretta", "Matías Tapia", "José Moscuzza");
// ---- divisiones (pedido del usuario) ----
// Las posiciones 0 a 19 del plantel de la liga son de Primera y las 20 a 39 de la B (el número de club no cambia al
// ascender o descender). La B tiene planteles más chicos, la mitad de presupuesto y de premios, y cobra menos por partido.
export const PLANTEL_B = 8, DESCENSOS = 2;
export const GANA = [15, 8], PIERDE = [5, 3]; // monedas por partido jugado: [Primera, B]
export const divisionDe = (i) => (i >= 20 ? 1 : 0);
export const NOMBRE_DIVISION = ["PRIMERA", "SEGUNDA DIVISIÓN"];
const BASE = { S: 200, 1: 100, 2: 70, 3: 50, 4: 35, 5: 25 };
// Precio en ShonenCoin: el tier, lo que rindió (índice del ranking) y su puesto.
export const BASE_Z = 350; // los de tier Z son los más caros: nunca valen menos de esto (pedido del usuario)
export const precio = (tier, indice = 0, pos = 0, z = false) => (z ? BASE_Z : BASE[tier] || 30) + Math.min(60, Math.floor(Math.max(0, indice) / 4)) + (!pos ? 0 : pos <= 10 ? 40 : pos <= 25 ? 25 : pos <= 50 ? 15 : pos <= 100 ? 8 : 0);
// La nota de sus rounds ganados: promedio de 0 (puro E) a 6 (puro Z); null con menos de 5 rounds.
export const LETRAS = ["E", "D", "C", "B", "A", "S", "Z"], MIN_ROUNDS_NOTA = 5, VALOR_NOTA = 7;
export function notaDe(grados) {
	const total = (grados || []).reduce((s, n) => s + (n || 0), 0);
	return total < MIN_ROUNDS_NOTA ? null : Math.round((grados.reduce((s, n, i) => s + (n || 0) * i, 0) / total) * 10) / 10;
}
// Cuánto suma (o resta) al precio: mucho Z lo encarece, mucho E lo abarata (hasta ±21): es un dato más, no el principal.
export const plusNota = (nota) => (nota == null ? 0 : Math.round((nota - 3) * VALOR_NOTA));
// El puesto en el ranking también abarata: de la mitad para abajo vale menos, y entre los últimos, la mitad.
export function factorPuesto(pos, total) {
	if (!pos || total < 20) return 1;
	const q = pos / total;
	return q > 0.9 ? 0.5 : q > 0.75 ? 0.65 : q > 0.5 ? 0.85 : 1;
}
export const TOPE_COLA = 1.1; // por uno del último cuarto del ranking no se paga más que esto sobre su precio
// Cuanto más tier S le toca de entrada, menos plata tiene.
export const presupuesto = (cuantosS) => Math.max(100, 400 - 50 * cuantosS);
// Contrato: lo que gana cada jugador y se cobra cada 4 fechas jugadas (CADA_SUELDO).
export const sueldo = (p) => Math.max(1, Math.round(p / 20));
// Pedido del usuario: un tier Z cobra entre 11 y 20; los demás (S incluidos) hasta 15; y cada club puede pagar hasta 60
// en sueldos: el que se pasa tiene que vender.
export const SUELDO_MAX = 15, SUELDO_MIN_Z = 11, SUELDO_MAX_Z = 20, TOPE_SALARIOS = 60;
const Z = new Set(); // claves de los tier Z del juego (las registra el lobby al cargar los personajes)
export const registrarZ = (claves) => { Z.clear(); for (const k of claves) Z.add(k); };
export const esZ = (j) => !!(j?.z || Z.has(j?.id)); // por versión: cada una es un jugador aparte
// La clave de un jugador de la Liga puede traer la versión (`goku--gokussj`); la del ranking es la del personaje.
export const baseClave = (k) => String(k).split("--")[0];
export const topeSueldo = (j, n) => (esZ(j) ? Math.min(SUELDO_MAX_Z, Math.max(SUELDO_MIN_Z, n)) : Math.min(SUELDO_MAX, n));
export const salarioDe = (j) => topeSueldo(j, j?.sal ?? sueldo(j?.p || 0));
export const MARGEN_SALARIOS = 10; // al abrir el mercado los clubes del juego dejan lugar para comprar
export const excedido = (e) => e.c.length > MINIMO && masaSalarial(e) > TOPE_SALARIOS;
export const masaSalarial = (e) => e.c.reduce((n, j) => n + salarioDe(j), 0);
// Rescindir un contrato cuesta cuatro sueldos (pedido del usuario).
export const SUELDOS_RESCISION = 4;
export const rescision = (j) => SUELDOS_RESCISION * salarioDe(j);
// el sueldo se cobra después de jugadas 4 fechas (pedido del usuario): al llegar a la 5, la 9, la 13…
export const pagosHechos = (fecha) => Math.floor((fecha - 1) / CADA_SUELDO);
// Inyección de plata (pedido del usuario): se devuelve sin interés, una cuota cada vez que se pagan sueldos, repartida
// entre los cobros que quedan de la temporada. `e.iny.f` = fecha del mercado en que se pidió.
export const INYECCION = 200;
export const cuotasDe = (f) => pagosHechos(FECHAS) - pagosHechos(f);
export const devuelto = (e, fecha) => (e.iny ? Math.round(INYECCION * Math.min(1, Math.max(0, pagosHechos(fecha) - pagosHechos(e.iny.f)) / cuotasDe(e.iny.f))) : 0);
// `gan` = lo cobrado por partidos desde el último mercado.
export const saldo = (e, fecha) => e.din + (e.gan || 0) - pagosHechos(fecha) * masaSalarial(e) - devuelto(e, fecha);
// Suma a cada club lo que cobró por los partidos jugados desde la fecha `desde` (15 el que gana y 5 el que pierde en
// Primera). Cuenta todo partido jugado desde entonces (antes pedía una marca que la Liga no ponía y nadie cobraba).
export function cobrarPartidos(eq, peleas, desde = 1) {
	for (const e of eq) delete e.gan;
	for (const m of partidosJugados(peleas.filter((x) => x.f >= desde))) {
		const d = divisionDe(m.a), a = m.wa > m.wb;
		for (const [i, gano] of [[m.a, a], [m.b, !a]]) if (eq[i]) eq[i].gan = (eq[i].gan || 0) + (gano ? GANA : PIERDE)[d];
	}
}
// Los que bajan y los que suben al terminar la temporada (números de club); null si no hubo dos divisiones.
export function ascensos(eq, peleas) {
	if (!eq || eq.length <= 20 || !partidosJugados(peleas).some((m) => m.f === FECHAS)) return null;
	return { bajan: tabla(peleas, 0).slice(-DESCENSOS).map((x) => eq[x.e].n), suben: tabla(peleas, 1).slice(0, DESCENSOS).map((x) => eq[x.e].n) };
}

// ---- sueldos adeudados (pedido del usuario; solo clubes manejados por personas) ----
// Si la caja no alcanza, la falta recae primero en los sueldos más altos. A cada uno se le puede deber hasta 3: con más,
// no va a entrenar (no juega) hasta que se le pague, o sea hasta que entre plata a la caja.
export const MAX_ADEUDADOS = 3;
// [{ j, n }]: a quién se le debe y cuántos sueldos.
export function deudas(e, fecha) {
	if (!pagosHechos(fecha)) return []; // todavía no venció ningún sueldo
	let falta = -saldo(e, fecha);
	const pagos = pagosHechos(fecha), sal = (j) => j.sal ?? sueldo(j.p), n = new Map();
	const orden = e.c.slice().sort((a, b) => sal(b) - sal(a) || a.k.localeCompare(b.k));
	// (lo que arrastra de otras temporadas se reparte en vueltas siguientes)
	for (let tope = pagos; falta > 0 && orden.length; tope += pagos) for (const j of orden) {
		if (falta <= 0) break;
		const m = Math.min(tope - (n.get(j) || 0), Math.ceil(falta / sal(j)));
		n.set(j, (n.get(j) || 0) + m);
		falta -= m * sal(j);
	}
	return [...n].map(([j, c]) => ({ j, n: c }));
}
export const impagos = (e, fecha) => deudas(e, fecha).filter((x) => x.n > MAX_ADEUDADOS).map((x) => x.j);

// Premios en ShonenCoin según hasta dónde llegó; se suman al presupuesto de la edición siguiente.
export const PREMIOS_LIGA = { campeon: 300, sub: 200, tercero: 150, semi: 120, cuartos: 80, octavos: 50 };
// { club: monedas } de una edición terminada, por puesto en la tabla (vacío si no se jugaron las 38 fechas).
export function premiosLiga(eq, peleas) {
	const out = {};
	if (!eq || !partidosJugados(peleas).some((m) => m.f === FECHAS)) return out;
	// la segunda división cobra la mitad
	for (const d of eq.length > 20 ? [0, 1] : [0]) tabla(peleas, d).slice(0, 16).forEach((x, i) => {
		out[eq[x.e].n] = PREMIOS_LIGA[i === 0 ? "campeon" : i === 1 ? "sub" : i === 2 ? "tercero" : i < 4 ? "semi" : i < 8 ? "cuartos" : "octavos"] / (d + 1);
	});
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
export function bombas(torneos, premios = null, tierDe = () => null) {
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
	// los premiados de la última temporada de la Liga Shonen
	let e = 0;
	while (torneos?.[`liga${e + 1}f${FECHAS}`]) e++;
	if (e) {
		const peleas = Array.from({ length: FECHAS }, (_, i) => leer(torneos[`liga${e}f${i + 1}`]?.lp, [])).flat();
		const g = galardones(peleas, FECHAS, tierDe).final;
		dar(g?.beast?.k, "🦍 The Beast"); dar(g?.rounds?.k, "🥊 Más rounds ganados"); dar(g?.participa?.k, "📋 Más partidos en la Liga");
	}
	return out;
}

// ---- premios de la liga (pedido del usuario) ----
// Personaje de la fecha, del mes (cada 4 fechas; las dos últimas cierran el último) y, al terminar la segunda vuelta,
// THE BEAST (el mejor de la temporada), el que más rounds ganó, el que más jugó y el equipo que menos rounds perdió.
export const FECHAS_MES = 4;
const ORDEN_T = ["S", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10"];
// Rendimiento de una pelea: ganar 3 (+1 si es 2-0, y +1 por cada tier que el rival tenía de más, hasta 3); perder 2-1, 1.
function rendimiento(w, l, yo, rival) {
	if (w <= l) return w ? 1 : 0;
	const a = ORDEN_T.indexOf(String(yo)), b = ORDEN_T.indexOf(String(rival));
	return 3 + (l ? 0 : 1) + (a < 0 || b < 0 ? 0 : Math.min(3, Math.max(0, a - b)));
}
function sumar(peleas, tierDe) {
	const st = new Map();
	for (const x of peleas) for (const [k, e, w, l, rival] of [[x.ka, x.ea, x.wa, x.wb, x.kb], [x.kb, x.eb, x.wb, x.wa, x.ka]]) {
		const s = st.get(k) || { k, e, pts: 0, pj: 0, g: 0, rg: 0, rp: 0, fechas: new Set() };
		s.e = e; s.pj++; s.fechas.add(x.f); s.g += w > l ? 1 : 0; s.rg += w; s.rp += l; s.pts += rendimiento(w, l, tierDe(k), tierDe(rival));
		st.set(k, s);
	}
	return [...st.values()];
}
const primero = (lista, ...campos) => lista.slice().sort((a, b) => { for (const c of campos) { const d = c(b) - c(a); if (d) return d; } return a.k.localeCompare(b.k); })[0] || null;
const PTS = (s) => s.pts, DIF = (s) => s.rg - s.rp, RG_ = (s) => s.rg, PJ = (s) => s.fechas.size, GAN = (s) => s.g;
// `hasta` = última fecha terminada.
export function galardones(todas, hasta, tierDe = () => null) {
	const peleas = todas.filter((x) => !(x.ea >= 20)); // los premios individuales son de Primera
	const mejor = (desde, fin) => primero(sumar(peleas.filter((x) => x.f >= desde && x.f <= fin), tierDe), PTS, DIF, RG_, GAN);
	const fechas = Array.from({ length: hasta }, (_, i) => ({ f: i + 1, mejor: mejor(i + 1, i + 1) }));
	const meses = [];
	for (let desde = 1; desde <= hasta; desde += FECHAS_MES) {
		const fin = Math.min(FECHAS, desde + FECHAS_MES - 1);
		meses.push({ m: meses.length + 1, desde, hasta: fin, cerrado: hasta >= fin, mejor: mejor(desde, Math.min(fin, hasta)) });
	}
	let final = null;
	if (hasta >= FECHAS) {
		const todos = sumar(peleas, tierDe), equipos = new Map();
		for (const x of peleas) for (const [e, w, l] of [[x.ea, x.wa, x.wb], [x.eb, x.wb, x.wa]]) {
			const s = equipos.get(e) || { e, k: String(e).padStart(2, "0"), rg: 0, rp: 0 };
			s.rg += w; s.rp += l; equipos.set(e, s);
		}
		final = { beast: primero(todos, PTS, DIF, RG_, GAN), rounds: primero(todos, RG_, DIF, PTS), participa: primero(todos, PJ, RG_, PTS), defensa: primero([...equipos.values()], (s) => -s.rp, RG_) };
	}
	return { fechas, meses, final };
}

// Lo que los premios de todas las temporadas suman al ranking: { clave: { lfecha, lmes, beast, lrounds, lpart } }.
export function premiosRanking(torneos, tierDe = () => null) {
	const out = {};
	const dar = (s, campo) => { if (!s) return; const o = (out[baseClave(s.k)] ||= {}); o[campo] = (o[campo] || 0) + 1; };
	for (let e = 1; torneos?.[`liga${e}f1`]; e++) {
		let hasta = 0;
		while (hasta < FECHAS && torneos[`liga${e}f${hasta + 1}`]) hasta++;
		const g = galardones(Array.from({ length: hasta }, (_, i) => leer(torneos[`liga${e}f${i + 1}`].lp, [])).flat(), hasta, tierDe);
		for (const x of g.fechas) dar(x.mejor, "lfecha");
		for (const x of g.meses) if (x.cerrado) dar(x.mejor, "lmes");
		if (g.final) { dar(g.final.beast, "beast"); dar(g.final.rounds, "lrounds"); dar(g.final.participa, "lpart"); }
	}
	return out;
}

// ---- planteles y mercado ----
// `stats` = { clave: { indice, pos, grados } } (grados = rounds ganados con E, D, C, B, A, S, Z). Jugador: { k, id, t, p, sal, r, s, pct?: { n, v }, prest?: { de, opc } }.
export function fichas(chars, clave, stats = {}, rng = Math.random, estrellas = {}) {
	const porClave = new Map();
	for (const c of chars) { const k = clave(c); if (!porClave.has(k)) porClave.set(k, []); porClave.get(k).push(c); }
	const total = Object.keys(stats).length;
	return new Map([...porClave].map(([k, vs]) => {
		const c = uno(vs, () => rng(k)), st = stats[k] || {}, b = estrellas[k], nota = notaDe(st.grados), p = Math.max(c.z ? BASE_Z : 10, Math.round((precio(c.tier, st.indice, st.pos, c.z) + plusNota(nota)) * factorPuesto(st.pos, total) * (b ? 1 + PLUS_BOMBA : 1)));
		return [k, { k, id: c.id, t: String(c.tier ?? "3"), p, sal: topeSueldo(c, sueldo(p)), ...(c.z ? { z: 1 } : {}), r: Math.max(0, st.indice || 0), s: c.serie || "", ...(nota == null ? {} : { n: nota }), ...(st.pos && total >= 20 && st.pos / total > 0.75 ? { cola: 1 } : {}), ...(b ? { b } : {}) }];
	}));
}
// Cada versión es un jugador aparte (pedido del usuario: que en el mercado aparezcan todos). La primera usa la clave del
// personaje y las demás le agregan la versión. `fijas` = Map id → clave de los que ya tienen una (contratados o en trato).
export function fichasVersiones(chars, clave, stats = {}, estrellas = {}, fijas = new Map()) {
	const usadas = new Set(fijas.values()), primera = new Set(), out = [];
	for (const c of chars) {
		const base = clave(c), ya = fijas.get(c.id);
		const k = ya || (!primera.has(base) && !usadas.has(base) ? base : `${base}--${String(c.id).toLowerCase()}`);
		primera.add(base);
		const f = fichas([c], clave, stats, () => 0, estrellas).get(base);
		out.push({ ...f, k });
	}
	return out;
}
const perfilDe = (e) => PERFILES[CLUBES[e.n][3]];
const porNumero = (eq, n) => eq.findIndex((e) => e.n === n);
// Los ídolos: el club se encariñó y no los vende, no los presta ni los libera.
export const MAX_IDOLOS = 3, VENTAS_POR_CLUB = 2;
export const esIdolo = (e, k) => !!e.idolos?.includes(k);
// Lista de «en venta» de la liga con amigos (pedido del usuario): cada persona marca los suyos (`mk.venta`, por número
// de club) y los clubes del juego arman la suya: casi todos los suplentes y algún titular; nunca un ídolo.
export const hayLista = (mk) => !!mk.mios?.length;
export function enVenta(mk, o, k) {
	const e = mk.eq[o], j = e?.c.find((x) => x.k === k);
	if (!j || j.prest) return false;
	if (mk.mios?.includes(o)) return !!mk.venta?.[e.n]?.includes(k);
	if (esIdolo(e, k) || e.c.length <= MINIMO) return false;
	if (j.cola) return true;
	const titular = e.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).indexOf(j) < TITULARES;
	return azarFijo(k + "|venta|" + mk.edicion) < (titular ? 0.15 : 0.75); // la clave va adelante para que se mezcle
}
export function marcarVenta(mk, yo, k) {
	const e = mk.eq[yo], j = e.c.find((x) => x.k === k);
	if (!j || j.prest) return { ok: false, texto: "A ese no lo podés poner en venta." };
	const lista = ((mk.venta ||= {})[e.n] ||= []), i = lista.indexOf(k);
	if (i >= 0) lista.splice(i, 1); else lista.push(k);
	return { ok: true, texto: i >= 0 ? "Sacado de la lista de venta." : "Puesto en venta." };
}
// Un club del juego no se sienta a hablar por uno que no puso en venta (por un ídolo se puede probar a ciegas).
const cerrado = (mk, o, k) => hayLista(mk) && !mk.mios.includes(o) && !enVenta(mk, o, k) && !esIdolo(mk.eq[o], k);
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
export function abrirMercado({ chars, clave, stats = {}, previo = null, premios = {}, triunfos = {}, flojos = [], bajos = [], edicion = 1, estrellas = {}, mitad = 0, mios = null, dias = DIAS, sube = null, rng = Math.random }) {
	const todas = fichas(chars, clave, stats, rng, estrellas);
	// los ya contratados se actualizan por SU versión
	const porId = new Map(chars.map((c) => [c.id, fichas([c], clave, stats, () => 0, estrellas).get(clave(c))]));
	const fichaDe = (j) => porId.get(j.id) || todas.get(baseClave(j.k));
	let eq;
	const cola = [];
	// Hay segunda división si alcanzan los personajes. Sus planteles salen al azar entre los que no son tier S, 1 ni Z.
	const hayB = todas.size >= EQUIPOS * (PLANTEL + PLANTEL_B);
	const humildes = (lista) => [...lista].sort((a, b) => ["S", "1"].includes(a.t) - ["S", "1"].includes(b.t));
	const presu = (e, i) => Math.round(presupuesto(e.c.filter((j) => j.t === "S" && !j.prest).length) / (divisionDe(i) + 1));
	const fundarB = (libres) => {
		const lista = humildes(azar(libres, rng));
		return azar(CLUBES.map((_, n) => n).slice(EQUIPOS), rng).map((n, i) => ({ n, c: lista.slice(i * PLANTEL_B, (i + 1) * PLANTEL_B) }));
	};
	if (!previo) {
		if (todas.size < EQUIPOS * PLANTEL) throw new Error("No hay suficientes personajes para la " + NOMBRE_LIGA);
		const segunda = hayB ? fundarB([...todas.values()]) : [], usados = new Set(segunda.flatMap((e) => e.c.map((j) => j.k)));
		const lista = azar([...todas.values()].filter((j) => !usados.has(j.k)), rng);
		eq = [...azar(CLUBES.map((_, n) => n).slice(0, EQUIPOS), rng).map((n, i) => ({ n, c: lista.slice(i * PLANTEL, (i + 1) * PLANTEL) })), ...segunda];
		eq.forEach((e, i) => { e.pre = 0; e.din = e.ini = presu(e, i); });
	} else {
		// a mitad de temporada (`mitad` = fecha) no cambia el orden de la tabla, ni hay presupuesto, premios ni préstamos que vencen
		// al empezar la temporada: ascensos y descensos, y se mezcla cada división por separado
		let orden = previo;
		if (!mitad) {
			const a = previo.slice(0, EQUIPOS), b = previo.slice(EQUIPOS);
			sube?.bajan.forEach((n, i) => {
				const x = porNumero(a, n), y = porNumero(b, sube.suben[i]);
				if (x >= 0 && y >= 0) [a[x], b[y]] = [b[y], a[x]];
			});
			orden = [...azar(a, rng), ...azar(b, rng)];
		}
		eq = orden.map((e) => ({
			n: e.n,
			// cada temporada se actualizan el precio y el sueldo según lo que rindió
			c: e.c.map((j) => { const f = fichaDe(j); return { ...j, b: f?.b, z: f ? f.z : j.z, ...(f ? { id: f.id === j.id ? f.id : j.id, p: f.p, sal: f.sal, r: f.r, n: f.n, cola: f.cola, t: f.t, s: f.s } : {}) }; }),
			din: saldo(e, mitad || FECHAS), pre: mitad ? e.pre : premios[e.n] || 0, ...(mitad ? { ini: e.ini, ...(e.iny ? { iny: e.iny } : {}) } : {}), idolos: [...(e.idolos || [])],
		}));
		// la liga que no tenía segunda división la estrena en la temporada nueva
		if (!mitad && eq.length === EQUIPOS && hayB) {
			const usados = new Set(eq.flatMap((e) => e.c.map((j) => baseClave(j.k))));
			const nueva = fundarB([...todas.values()].filter((j) => !usados.has(j.k)));
			if (nueva.every((e) => e.c.length >= MINIMO)) eq.push(...nueva.map((e) => ({ ...e, din: 0, pre: 0, idolos: [] })));
		}
		if (!mitad) eq.forEach((e, i) => { e.din += presu(e, i) + e.pre; e.ini = e.din; });
		if (!mitad) for (const e of eq) for (const j of e.c.filter((x) => x.prest)) {
			if (j.prest.opc) cola.push({ d: 1, tipo: "ejercer", e: eq.indexOf(e), o: porNumero(eq, j.prest.de), k: j.k, id: j.id, m: j.prest.opc });
			else volver(eq, e, j);
		}
	}
	// contratos firmados por un plazo: al terminar la temporada el jugador queda libre
	if (previo && !mitad) for (const e of eq) for (const j of e.c.filter((x) => x.hasta && x.hasta < edicion && !x.prest)) if (e.c.length > MINIMO) e.c.splice(e.c.indexOf(j), 1);
	for (const e of eq) encariñar(e, triunfos);
	// al que está en mal momento el club no lo retiene: se puede negociar como a cualquiera (pedido del usuario)
	for (const e of eq) e.idolos = e.idolos.filter((k) => !bajos.includes(k));
	for (const n of mios || []) eq[porNumero(eq, n)].idolos = []; // en esos clubes decide la persona quién se va
	// los que rindieron muy mal: el club puede rescindirles el contrato (lo autoriza el dueño)
	eq.forEach((e, i) => {
		let n = 0;
		for (const j of e.c.filter((x) => flojos.includes(x.k) && !x.prest && !esIdolo(e, x.k))) {
			if (n >= 2 || e.c.length - n <= MINIMO || rng() < 0.25) continue;
			cola.push({ d: 1, tipo: "rescision", e: i, o: null, k: j.k, id: j.id, m: 0, por: mitad ? "Viene rindiendo muy mal." : "Rindió muy mal la temporada pasada." });
			n++;
		}
	});
	const turnos = [];
	for (let d = 1; d <= dias; d++) for (const i of azar(eq.map((_, i) => i), rng)) if (rng() < (perfilDe(eq[i]).ganas * DIAS) / dias / (divisionDe(i) + 1)) turnos.push([d, i]);
	return { eq, turnos, cola, pend: null, mov: [], tocados: [], triunfos, ventas: {}, edicion, ...(dias !== DIAS ? { dias } : {}), ...(mitad ? { mitad } : {}), ...(mios ? { mios: mios.map((n) => porNumero(eq, n)) } : {}) };
}

// Las normas que el dueño chequea antes de autorizar.
// El que llegó en este mercado no se vuelve a transferir hasta el próximo (pedido del usuario).
export const recienLlegado = (mk, k) => !!mk.mov?.some((m) => m.k === k && m.res === "ok" && ["libre", "compra", "prestamo"].includes(m.tipo));
const RECIEN = "Llegó en este mercado: no se puede transferir hasta el próximo.";
export function normas(mk, op) {
	const e = mk.eq[op.e], o = op.o == null ? null : mk.eq[op.o], out = [];
	const sale = op.tipo === "rescision" ? op.k : op.baja, finiquito = sale ? rescision(e.c.find((x) => x.k === sale)) : 0;
	if (op.tipo === "rescision") return [{ ok: e.c.length - 1 >= MINIMO, texto: `Queda con ${e.c.length - 1} (mínimo ${MINIMO})` }, { ok: e.din >= finiquito || excedido(e), texto: `Paga la rescisión: ${finiquito} (${e.din} en caja)` }];
	out.push({ ok: e.din >= op.m + finiquito, texto: `Tiene la plata: ${e.din} en caja, paga ${op.m}${finiquito ? ` y ${finiquito} de rescisión` : ""}` });
	if (op.tipo !== "ejercer") out.push({ ok: e.c.length < CUPO || !!op.baja, texto: e.c.length < CUPO ? `Hay cupo: tiene ${e.c.length} de ${CUPO}` : op.baja ? `Plantel completo: libera a uno para hacer lugar` : `Plantel completo (${CUPO}) y no libera a nadie` });
	if (o && (op.tipo === "compra" || op.tipo === "prestamo")) out.push({ ok: o.c.length - 1 >= MINIMO, texto: `El que vende queda con ${o.c.length - 1} (mínimo ${MINIMO})` });
	const j = (op.tipo === "ejercer" ? e : o)?.c.find((x) => x.k === op.k);
	const nuevo = op.tipo === "ejercer" ? null : j || op.j;
	if (nuevo) {
		const baja = sale ? salarioDe(e.c.find((x) => x.k === sale) || {}) : 0, queda = masaSalarial(e) - baja + salarioDe(nuevo);
		out.push({ ok: queda <= TOPE_SALARIOS, texto: `Tope de salarios: quedaría en ${queda} de ${TOPE_SALARIOS}` });
	}
	if ((op.tipo === "compra" || op.tipo === "prestamo") && recienLlegado(mk, op.k)) out.push({ ok: false, texto: RECIEN });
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

// La tienda del mercado (pedido del usuario): cada día aparecen 20 libres al azar, sin repetir mientras alcancen;
// los libres solo se pueden fichar el día que están.
export const TIENDA = 20, TIENDA_DUO = 20; // pedido del usuario: 20 libres por día
export function tiendaDe(mk, libres, rng = Math.random) {
	mk.dia ||= mk.mov.at(-1)?.d || 1;
	const porDia = mk.mios ? TIENDA_DUO : TIENDA;
	const repartir = (pozo) => Array.from({ length: mk.dias || DIAS }, (_, d) => Array.from({ length: Math.min(porDia, pozo.length) }, (_, i) => pozo[(d * porDia + i) % pozo.length]));
	if (!mk.tienda || mk.tv !== 2) {
		const con = new Set(mk.eq.flatMap((e) => e.c.map((j) => j.k))), pozo = libres.map((j) => j.k).filter((k) => !con.has(k));
		// un mercado que ya estaba abierto se rearma sin azar: tiene que dar igual en todos los celulares
		const orden = mk.tienda ? [...pozo].sort((a, b) => azarFijo(a + "|t|" + mk.edicion) - azarFijo(b + "|t|" + mk.edicion)) : azar(pozo, rng);
		mk.tienda = repartir(orden);
		mk.tv = 2;
	}
	return mk.tienda;
}
// Jugando a mano (`porDias`) los días pasan con el botón, así se ve la tienda de cada uno.
export function pasarDia(mk) { if (!mk.pend && (mk.dia || 1) < (mk.dias || DIAS)) mk.dia = (mk.dia || 1) + 1; }

// Cómo mira jugadores cada club. Es el mismo criterio con el que contesta en la tienda y con el que después compra.
const azarFijo = (s) => { let h = 2166136261; for (const c of s) h = Math.imul(h ^ c.charCodeAt(0), 16777619); return (h >>> 0) / 4294967296; };
function mirada(e) {
	const tipo = CLUBES[e.n][3];
	const base = (j) => {
		if (tipo === "galactico") return fuerza(j) + j.p * 3;
		if (tipo === "cantera") return fuerza(j) + j.r * 8 - j.p * 4;
		if (tipo === "analista") return j.r * 10 + fuerza(j) / 2;
		if (tipo === "apostador") return fuerza(j) / 2 + azarFijo(e.n + j.k) * 900;
		if (tipo === "hincha") return fuerza(j) + 400 * e.c.filter((x) => x !== j && x.s && x.s === j.s).length;
		return fuerza(j);
	};
	// también cómo gana: muchas Z atraen, muchas E espantan
	const gusto = (j) => base(j) + (j.b ? 700 : 0) + (j.n == null ? 0 : (j.n - 3) * 50);
	const flojo = peor(e);
	// un jugador le sirve si es mejor que su quinto titular
	const quinto = e.c.map(gusto).sort((a, b) => b - a)[TITULARES - 1] ?? 0;
	const piso = !flojo ? Infinity : e.c.length < 12 ? -Infinity : Math.max(gusto(flojo), tipo === "apostador" ? 0 : quinto);
	const tope = Math.floor(Math.max(0, e.din - masaSalarial(e)) * (0.4 + 0.6 * perfilDe(e).gasto));
	// hasta dónde le conviene pagar por él: más cuanto a más del plantel supera (y según lo gastador que es el presidente)
	const notas = e.c.map(gusto);
	const vale = (j) => {
		const g = gusto(j);
		if (!(g > piso)) return 0;
		const supera = notas.filter((x) => g > x).length / Math.max(1, notas.length);
		return Math.max(1, Math.round(j.p * (0.6 + 0.9 * supera + 0.3 * (perfilDe(e).gasto - 0.5))));
	};
	return { gusto, flojo, piso, tope, vale };
}
const motivo = (e, j) => e.c.length < 12 ? "Nos falta gente en el plantel." : CLUBES[e.n][3] === "hincha" && e.c.some((x) => x.s === j.s) ? `Ya tenemos gente de ${j.s}: con él cierra el grupo.` : CLUBES[e.n][3] === "cantera" && j.p <= 70 ? "Es barato y rinde: justo lo nuestro." : "Mejora a nuestros titulares, nos sirve.";
// Lo que contesta cada presidente por un libre de la tienda: [{ i, si, texto }].
export function opiniones(mk, j) {
	return mk.eq.map((e, i) => {
		const m = mirada(e);
		const vale = m.vale(j), hasta = Math.min(vale, m.tope);
		if (!vale) return { i, si: false, hasta: 0, texto: "No mejora lo que ya tenemos." };
		if (j.p > vale) return { i, si: false, hasta, texto: `Para nosotros no vale más de ${vale} 🪙.` };
		if (j.p > m.tope) return { i, si: false, hasta, texto: `Nos gusta, pero solo podemos gastar ${m.tope} 🪙.` };
		return { i, si: true, hasta, texto: `${motivo(e, j)} Pagamos hasta ${hasta} 🪙.` };
	});
}

// A quién pueden ir a buscar los clubes del juego: a los que están en venta; a una persona que no marcó ninguno, a cualquiera.
const disponible = (mk, o, k) => !hayLista(mk) || (mk.mios.includes(o) && !mk.venta?.[mk.eq[o].n]?.length) || enVenta(mk, o, k);
// Ofertas por los jugadores de las personas (pedido del usuario: de vez en cuando): cada día, por club de persona,
// una chance de que otro club venga a comprar. No depende de los turnos, que casi nunca caían en sus planteles.
export const CHANCE_OFERTA = 0.25;
function ofertaSorpresa(mk, rng) {
	const d = mk.dia || 1;
	for (const yo of mk.mios || []) {
		const marca = `${d}:${yo}`;
		if ((mk.tanteos ||= []).includes(marca)) continue;
		mk.tanteos.push(marca);
		const mio = mk.eq[yo];
		if (rng() >= CHANCE_OFERTA || mio.c.length <= MINIMO) continue;
		const suyos = azar(mio.c.filter((j) => !j.prest && disponible(mk, yo, j.k) && !recienLlegado(mk, j.k) && !mk.tocados.includes(j.k) && mk.reservados?.[j.k] == null), rng);
		for (const i of azar(mk.eq.map((_, i) => i), rng)) {
			const e = mk.eq[i];
			if (mk.mios.includes(i) || esClasicoClub(e.n, mio.n)) continue;
			const { gusto, flojo, tope, baja } = (({ gusto, flojo, tope }) => ({ gusto, flojo, tope, baja: flojo && e.c.length >= CUPO ? { baja: flojo.k, bajaId: flojo.id } : {} }))(mirada(e));
			if (!flojo) continue;
			const sirve = suyos.filter((j) => {
				const fijado = precioFijado(mk, yo, j.k);
				return gusto(j) >= gusto(flojo) && (fijado || j.p) <= tope;
			});
			if (!sirve.length) continue;
			const j = sirve[0], fijado = precioFijado(mk, yo, j.k);
			const titular = mio.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).indexOf(j) < TITULARES;
			const m = fijado || Math.max(1, Math.round(Math.min(tope, j.p * (1 + rng() * 0.2) * (titular ? 1.15 : 1))));
			const max = fijado || Math.round(Math.min(tope, m * 1.2));
			const nombre = (mk.nombres || ((k) => k))(j.k);
			mk.tocados.push(j.k);
			return { d, tipo: "compra", e: i, o: yo, para: yo, tuyo: "vende", k: j.k, id: j.id, m, max, por: motivo(e, j), ...baja, ...(j.b ? { bomba: j.b } : {}), charla: [{ q: i, t: `Nos interesa ${nombre}. Ofrecemos ${m} 🪙.` }] };
		}
	}
	return null;
}
// La próxima operación para autorizar (queda en mk.pend); null = no queda nada para hoy.
export function proponer(mk, libres, rng = Math.random) {
	const tienda = tiendaDe(mk, libres, rng);
	if (mk.pend) return mk.pend;
	if (mk.cola.length) {
		const op = mk.cola.shift();
		return (mk.pend = mk.mios?.includes(op.e) ? { ...op, para: op.e } : op);
	}
	const eq = mk.eq, ocupados = new Set([...eq.flatMap((e) => e.c.map((j) => j.k)), ...Object.keys(mk.reservados || {})]);
	const nombre = mk.nombres || ((k) => k);
	const sorpresa = ofertaSorpresa(mk, rng);
	if (sorpresa) return (mk.pend = sorpresa);
	while (mk.turnos.length && (!mk.porDias || mk.turnos[0][0] <= mk.dia)) {
		const [d, i] = mk.turnos.shift(), e = eq[i], P = perfilDe(e);
		if (mk.mios?.includes(i)) continue; // esos clubes no compran solos
		const { gusto, flojo, piso, tope: alcanza, vale } = mirada(e);
		if (!flojo) continue;
		const baja = e.c.length >= CUPO ? { baja: flojo.k, bajaId: flojo.id } : {};
		// de vez en cuando un presidente se manda una fuera de norma: el dueño tiene que frenarla
		const trampa = rng() < 0.07;
		const tope = trampa ? Infinity : alcanza;
		const elegir = (lista, costo) => azar(lista, rng).slice(0, 40).filter((x) => !mk.tocados.includes((x.j || x).k) && (trampa || costo(x) <= tope))
			.map((x) => [gusto(x.j || x), x]).filter(([g]) => g > piso).sort((a, b) => b[0] - a[0])[0]?.[1];
		if (rng() < P.roba + 0.25) {
			// va a buscar a un jugador de otro club: compra, préstamo o préstamo con opción
			const forma = rng();
			const tipo = forma < 0.55 ? "compra" : "prestamo";
			const conOpcion = tipo === "prestamo" && forma < 0.8;
			const pct = tipo === "compra" && rng() < 0.45 ? uno([10, 20, 30, 40, 50], rng) : 0;
			const parte = tipo === "compra" ? 1 - (pct / 100) * 0.8 : 0.15;
			const otros = eq.flatMap((o, oi) => (oi === i || (!trampa && (o.c.length <= MINIMO || (mk.ventas[oi] || 0) >= VENTAS_POR_CLUB)) ? [] : o.c.filter((j) => !j.prest && !recienLlegado(mk, j.k) && mk.reservados?.[j.k] == null && disponible(mk, oi, j.k)).map((j) => ({ j, o: oi }))));
			const x = elegir(otros, (x) => Math.round(x.j.p * parte));
			if (!x) continue;
			if (mk.mios) mk.mov.push({ d, tipo: "consulta", e: i, o: x.o, k: x.j.k, id: x.j.id, m: 0, res: "info", ...(x.j.b ? { bomba: x.j.b } : {}) });
			const o = eq[x.o], op = { d, tipo, e: i, o: x.o, k: x.j.k, id: x.j.id, ...(x.j.b ? { bomba: x.j.b } : {}), por: motivo(e, x.j), ...baja, ...(pct ? { pct } : {}) };
			mk.tocados.push(x.j.k);
			if (esIdolo(o, x.j.k)) {
				mk.mov.push({ ...op, m: 0, res: "no", charla: [{ q: i, t: `¿Cuánto por ${nombre(x.j.k)}?` }, { q: x.o, t: uno(["Ni lo sueñes: es intransferible.", "Ese no se vende. Es el alma del club.", "Ni por todo el oro del mundo."], rng) }] });
				continue;
			}
			// lo que pide el dueño del pase: más si es titular o ya le ganó peleas, menos si le sobra
			const titular = o.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).indexOf(x.j) < TITULARES;
			const apego = (titular ? 1.2 : 0.75) + (x.j.b ? 0.3 : 0) + Math.min(0.5, (mk.triunfos[x.j.k] || 0) * 0.07);
			const rival = esClasicoClub(e.n, o.n);
			if (rival && !mk.mios?.includes(x.o) && (tipo !== "compra" || rng() < CIERRA_CLASICO)) {
				mk.mov.push({ ...op, m: 0, res: "no", charla: [{ q: i, t: `¿Cuánto por ${nombre(x.j.k)}?` }, { q: x.o, t: "¿Al clásico? No le vendemos a nadie de enfrente." }] });
				continue;
			}
			const techo = x.j.cola && !rival ? Math.max(1, Math.round(x.j.p * parte * TOPE_COLA)) : Infinity;
			const minimo = Math.min(techo, Math.max(1, Math.round(x.j.p * (1 + (perfilDe(o).pide - 1) * 0.5) * apego * parte * 0.85 * (rival ? RECARGO_CLASICO : 1))));
			const maximo = Math.min(techo, Math.max(1, Math.round(Math.min(tope, vale(x.j) * parte * (1 + rng() * 0.3)))));
			if (mk.mios?.includes(x.o)) {
				// quieren a uno de una persona: llega la oferta y decide ella
				// ofertas razonables (pedido del usuario): desde lo que vale, más por un titular; si no les da, no molestan
				const valor = Math.max(1, Math.round(x.j.p * parte)), bolsillo = Math.min(techo, alcanza);
				// si la persona le puso precio, por menos no ofrecen (un préstamo no es una venta)
				const fijado = tipo === "compra" ? precioFijado(mk, x.o, x.j.k) : 0, pedido = Math.max(1, Math.round(fijado * parte));
				if (fijado && pedido > alcanza) { mk.mov.push({ ...op, m: 0, res: "no", charla: [{ q: i, t: `¿Cuánto por ${nombre(x.j.k)}?` }, { q: x.o, t: `${pedido} 🪙.` }, { q: i, t: "Es demasiado para nosotros." }] }); continue; }
				if (!fijado && bolsillo < valor) continue;
				const oferta = fijado ? pedido : Math.round(Math.min(bolsillo, valor * (1 + rng() * 0.2) * (titular ? 1.15 : 1)));
				const maximo2 = fijado ? pedido : Math.round(Math.min(bolsillo, oferta * 1.2));
				return (mk.pend = { ...op, para: x.o, tuyo: "vende", m: oferta, max: maximo2, charla: [{ q: i, t: `Nos interesa ${nombre(x.j.k)}. Ofrecemos ${oferta} 🪙.` }], ...(conOpcion ? { opc: Math.round(x.j.p * (x.j.cola ? TOPE_COLA : 1.3)) } : {}) });
			}
			const n = negociar({ e: i, o: x.o, nombre: nombre(x.j.k), precio: x.j.p * parte, minimo, maximo: trampa && !x.j.cola ? Math.max(maximo, minimo, e.din + 20) : maximo, rng });
			if (rival) n.charla.splice(1, 0, { q: x.o, t: "¿Al clásico? Te va a salir bastante más caro." });
			Object.assign(op, { m: n.monto, charla: n.charla, ...(conOpcion ? { opc: Math.round(x.j.p * (x.j.cola ? TOPE_COLA : perfilDe(o).pide * apego)) } : {}) });
			if (!n.trato) { mk.mov.push({ ...op, res: "no" }); continue; }
			return (mk.pend = op);
		}
		const hoy = new Set(tienda[d - 1]);
		const x = elegir(libres.filter((j) => hoy.has(j.k) && !ocupados.has(j.k) && (trampa || j.p <= vale(j))), (j) => j.p);
		if (!x) continue;
		if (mk.mios) mk.mov.push({ d, tipo: "consulta", e: i, o: null, k: x.k, id: x.id, m: 0, res: "info", ...(x.b ? { bomba: x.b } : {}) });
		return (mk.pend = { ...(x.b ? { bomba: x.b } : {}), d, tipo: "libre", e: i, o: null, k: x.k, id: x.id, m: x.p, j: x, por: motivo(e, x), ...baja });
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
	const echar = (k) => { const i = e.c.findIndex((x) => x.k === k); if (i >= 0) e.din -= rescision(e.c.splice(i, 1)[0]); };
	if (op.tipo === "rescision") { echar(op.k); return true; }
	if (op.baja) echar(op.baja);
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
// ---- clubes de personas (liga de a dos): `yo` = índice del club en mk.eq ----
// Pedir por uno tuyo el número que quieras (`monto`; sin número, un 20 % más). Pedido del usuario: si lo pueden pagar no
// es siempre que no, sin dejar abusar: llegan entre 20 % y 40 % por encima de la primera oferta (lo que tengan en caja);
// si pedís más, contestan con su tope y la oferta sigue en pie; recién a la tercera (o segunda, si es un disparate) se bajan.
export function pedirMas(mk, monto) {
	const op = mk.pend;
	if (op?.tuyo !== "vende") return { ok: false, texto: "" };
	const pide = monto == null ? Math.max(op.m + 1, Math.round(op.m * 1.2)) : Math.round(Number(monto));
	if (!(pide > op.m)) return { ok: false, texto: `Poné un número mayor que la oferta (${op.m}).` };
	const e = mk.eq[op.e], finiquito = op.baja ? rescision(e.c.find((x) => x.k === op.baja)) : 0;
	op.limite ??= Math.max(op.m, op.max || 0, Math.min(e.din - finiquito, Math.round(op.m * (1.2 + 0.2 * azarFijo(op.k + "|sube|" + mk.edicion)))));
	op.charla.push({ q: op.o, t: `Por menos de ${pide} 🪙 no sale.` });
	if (pide <= op.limite) { op.m = pide; op.charla.push({ q: op.e, t: `Está bien: ${pide} 🪙.` }); return { ok: true, texto: `Aceptan pagar ${pide} 🪙. Confirmá la venta.` }; }
	op.veces = (op.veces || 0) + 1;
	if (op.veces < (pide > op.limite * 1.6 ? 2 : 3)) {
		op.m = op.limite;
		op.charla.push({ q: op.e, t: `Hasta ${op.limite} 🪙 llegamos, ni uno más.` });
		return { ok: true, texto: `Ofrecen ${op.limite} 🪙: es lo máximo. La oferta sigue en pie.` };
	}
	op.charla.push({ q: op.e, t: "Así no llegamos. Lo dejamos acá." });
	const { max, tuyo, limite, veces, ...limpia } = op;
	mk.mov.push({ ...limpia, res: "no" });
	mk.tocados.push(op.k);
	mk.pend = null;
	return { ok: false, texto: "Era demasiado: se bajaron." };
}
const hacer = (mk, op) => { const antes = mk.pend; mk.pend = op; const ok = resolver(mk, true); mk.pend = antes; return ok; };
// Tu oferta por un jugador (`tipo`: "compra", "prestamo" o "libre"). Devuelve { ok, texto }.
export function ofertar(mk, libres, yo, { k, tipo, monto, opcion, queda }) {
	const e = mk.eq[yo], i = mk.eq.findIndex((c) => c.c.some((j) => j.k === k));
	const no = (texto) => ({ ok: false, texto });
	if (mk.pend?.k === k) return no("Primero respondé la operación que está esperando.");
	if (i === yo) return no("Ya es de tu club.");
	if (comprometido(mk, yo, k)) return no(DIO_PALABRA);
	if (e.c.length >= CUPO) return no(`Plantel completo (${CUPO}): liberá a uno primero.`);
	const d = mk.mov.at(-1)?.d || 1;
	if (i < 0) {
		const j = libres.find((x) => x.k === k);
		if (!j) return no("No está disponible.");
		if (j.p > e.din) return no(`No alcanza: pide ${j.p} y tenés ${e.din}.`);
		hacer(mk, { d, tipo: "libre", e: yo, o: null, k, id: j.id, m: j.p, j });
		return { ok: true, texto: `Fichado por ${j.p} 🪙.` };
	}
	const o = mk.eq[i], j = o.c.find((x) => x.k === k);
	if (recienLlegado(mk, k)) return no(RECIEN);
	if (mk.mios?.includes(i)) {
		if (j.prest) return no("Está a préstamo en ese club.");
		const m2 = Math.floor(+monto || 0);
		if (m2 < 1 || m2 > e.din) return no(`Poné un monto entre 1 y ${e.din}.`);
		const opc = tipo === "prestamo" ? Math.max(0, Math.floor(+opcion || 0)) : 0;
		const pct = tipo === "compra" ? quedaValida(queda) : 0;
		(mk.ofertas ||= []).push({ d, tipo, e: yo, o: i, k, id: j.id, m: m2, ...(opc ? { opc } : {}), ...(pct ? { pct } : {}), charla: [{ q: yo, t: pct ? `Ofrecemos ${m2} 🪙 por el ${100 - pct}% del pase.` : `Ofrecemos ${m2} 🪙.` }] });
		return { ok: true, texto: "Oferta enviada: decide el otro presidente." };
	}
	if (esIdolo(o, k)) return no("Es intransferible: no lo venden.");
	if (j.prest) return no("Está a préstamo en ese club.");
	if (o.c.length <= MINIMO) return no("Ese club se quedaría sin los 5: no lo suelta.");
	const m = Math.floor(+monto || 0);
	if (m < 1) return no("Poné cuánto ofrecés.");
	if (m > e.din) return no(`No tenés esa plata: hay ${e.din} en caja.`);
	const parte = tipo === "prestamo" ? 0.15 : 1;
	const titular = o.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).indexOf(j) < TITULARES;
	const apego = (titular ? 1.2 : 0.75) + (j.b ? 0.3 : 0) + Math.min(0.5, (mk.triunfos[k] || 0) * 0.07);
	const rival = esClasicoClub(e.n, o.n);
	const techo = j.cola && !rival ? Math.max(1, Math.round(j.p * parte * TOPE_COLA)) : Infinity;
	const minimo = Math.min(techo, Math.max(1, Math.round(j.p * (1 + (perfilDe(o).pide - 1) * 0.5) * apego * parte * 0.85 * (rival ? RECARGO_CLASICO : 1))));
	const charla = [{ q: yo, t: `Ofrecemos ${m} 🪙.` }];
	if (m < minimo) {
		const pide = Math.round(minimo * 1.05);
		charla.push({ q: i, t: `Es poco. Queremos ${pide} 🪙.` });
		mk.mov.push({ d, tipo, e: yo, o: i, k, id: j.id, m, res: "no", charla });
		return no(`No aceptan: piden ${pide} 🪙.`);
	}
	charla.push({ q: i, t: `Trato hecho por ${m} 🪙.` });
	const ok = hacer(mk, { d, tipo, e: yo, o: i, k, id: j.id, m, charla });
	return ok ? { ok: true, texto: `Hecho por ${m} 🪙.` } : no("No está en norma.");
}
export function liberar(mk, yo, k) {
	const j = mk.eq[yo].c.find((x) => x.k === k);
	if (!j || mk.pend?.k === k) return { ok: false, texto: "Primero respondé la operación que está esperando." };
	if (j.prest) return { ok: false, texto: "Está a préstamo: no lo podés liberar." };
	const d = mk.mov.at(-1)?.d || 1;
	const paga = rescision(j);
	if (mk.eq[yo].c.length - 1 < MINIMO) return { ok: false, texto: `No podés quedarte con menos de ${MINIMO}.` };
	if (mk.eq[yo].din < paga && !excedido(mk.eq[yo])) return { ok: false, texto: `Para rescindir hay que pagar ${paga} y hay ${mk.eq[yo].din} en caja.` };
	return hacer(mk, { d, tipo: "rescision", e: yo, o: null, k, id: j.id, m: 0 }) ? { ok: true, texto: `Contrato rescindido: se pagaron ${paga} 🪙.` } : { ok: false, texto: "No está en norma." };
}
// El precio que la persona le puso a uno de los suyos (0 = lo calcula el juego).
export const precioFijado = (mk, o, k) => (mk.precios?.[k]?.o === o ? mk.precios[k].m : 0);
export function fijarPrecio(mk, yo, k, monto) {
	const j = mk.eq[yo].c.find((x) => x.k === k), m = Math.floor(+monto || 0);
	if (!j || j.prest) return { ok: false, texto: "A ese no le podés poner precio." };
	if (m < 0 || m > 99999) return { ok: false, texto: "Poné un precio válido." };
	if (!m) { delete mk.precios?.[k]; return { ok: true, texto: "Sin precio fijo." }; }
	(mk.precios ||= {})[k] = { o: yo, m };
	return { ok: true, texto: `Precio puesto: ${m} 🪙.` };
}

// Contestar la oferta de la otra persona. Contesta `para`: al principio el dueño del jugador y, si hubo
// contraoferta, el que quedó con la palabra.
export function contestarOferta(mk, yo, n, si) {
	const op = mk.ofertas?.[n];
	if (!op || (op.para ?? op.o) !== yo) return { ok: false, texto: "" };
	const { para, ...base } = op;
	if (!si) { mk.ofertas.splice(n, 1); mk.mov.push({ ...base, res: "rechazado" }); return { ok: true, texto: "Rechazada." }; }
	if (!mk.eq[op.o].c.some((j) => j.k === op.k)) { mk.ofertas.splice(n, 1); return { ok: true, texto: "Llegó tarde: ya no está en ese club." }; }
	const trato = { ...base, charla: [...op.charla, { q: yo, t: "Trato hecho." }] };
	const falla = normas(mk, trato).find((x) => !x.ok);
	// si no se puede, la oferta queda: todavía se puede pedir otra cifra o rechazar
	if (falla || !hacer(mk, trato)) return { ok: false, texto: `No se puede: ${falla?.texto || "no está en norma"}.` };
	mk.ofertas.splice(n, 1);
	return { ok: true, texto: yo === op.o ? "Vendido." : "Comprado." };
}
// Proponer otra cifra: la palabra pasa al otro, las veces que haga falta.
export function contraofertar(mk, yo, n, monto) {
	const op = mk.ofertas?.[n], m = Math.floor(+monto || 0), no = (texto) => ({ ok: false, texto });
	if (!op || (op.para ?? op.o) !== yo) return no("");
	if (m < 1) return no("Poné un monto.");
	if (m === op.m) return no("Es la misma cifra: aceptala o poné otra.");
	if (yo === op.e && m > mk.eq[yo].din) return no(`No tenés esa plata: hay ${mk.eq[yo].din} en caja.`);
	op.charla.push({ q: yo, t: yo === op.o ? `Queremos ${m} 🪙.` : `Te ofrecemos ${m} 🪙.` });
	op.m = m;
	op.para = yo === op.o ? op.e : op.o;
	return { ok: true, texto: "Contraoferta enviada: decide el otro presidente." };
}

// El capitán: el más longevo del club; a igual antigüedad, el ídolo; después el más regular (más peleas ganadas).
export function capitan(e, triunfos = {}) {
	return e.c.filter((j) => !j.prest).sort((a, b) => (a.desde || 1) - (b.desde || 1) || esIdolo(e, b.k) - esIdolo(e, a.k) || (triunfos[b.k] || 0) - (triunfos[a.k] || 0) || fuerza(b) - fuerza(a))[0]?.k || null;
}
export const ponerCapitanes = (eq, triunfos) => { for (const e of eq) e.cap = capitan(e, triunfos); };
export const ordenarPlanteles = (eq) => { for (const e of eq) e.c.sort((a, b) => fuerza(b) - fuerza(a)); };

// Al cerrar el mercado, los clubes del juego que se pasan del tope venden al mercado libre (cobran la mitad de lo que
// vale). Primero salen los que no son ídolos ni de sus 3 mejores, empezando por el que más cobra.
// Ningún club puede salir a jugar sin equipo (por préstamos que vuelven puede quedar corto): se completa con libres
// al azar, sin costo, hasta PLANTEL_B.
export function completarPlanteles(mk, libres, rng = Math.random) {
	if (mk.eq.every((e) => e.c.length >= MINIMO)) return;
	const con = new Set(mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	const pozo = azar(libres.filter((j) => !con.has(j.k)), rng).sort((a, b) => ["S", "1"].includes(a.t) - ["S", "1"].includes(b.t) || !!a.z - !!b.z);
	mk.eq.forEach((e, i) => {
		if (e.c.length >= MINIMO) return;
		while (e.c.length < PLANTEL_B && pozo.length) {
			const j = pozo.shift();
			e.c.push({ ...j });
			mk.mov.push({ d: mk.dia || 1, tipo: "libre", e: i, o: null, k: j.k, id: j.id, m: 0, res: "ok" });
		}
	});
}
export function venderExcedentes(mk, humanos = [], tope = TOPE_SALARIOS) {
	mk.eq.forEach((e, i) => {
		if (humanos.includes(e.n)) return;
		while (e.c.length > MINIMO && masaSalarial(e) > tope) {
			const mejores = new Set(e.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).slice(0, 3).map((j) => j.k));
			const j = e.c.slice().sort((a, b) => !!a.prest - !!b.prest || esIdolo(e, a.k) - esIdolo(e, b.k) || mejores.has(a.k) - mejores.has(b.k) || salarioDe(b) - salarioDe(a))[0];
			const m = j.prest ? 0 : Math.round(j.p / 2);
			e.c.splice(e.c.indexOf(j), 1);
			e.din += m;
			mk.mov.push({ d: mk.dia || 1, tipo: "tope", e: i, o: null, k: j.k, id: j.id, m, res: "ok" });
		}
	});
}

// ---- calendario ----
// Fechas 1 a 19: la ida (método del círculo, pares de posiciones 0..19). Fechas 20 a 38: la vuelta, al revés.
export function cruzarTodos(fecha, total = EQUIPOS) {
	const resto = Array.from({ length: EQUIPOS - 1 }, (_, i) => i + 1), j = (fecha - 1) % (EQUIPOS - 1);
	const o = [0, ...resto.slice(j), ...resto.slice(0, j)];
	const ida = Array.from({ length: EQUIPOS / 2 }, (_, i) => (j % 2 ? [o[EQUIPOS - 1 - i], o[i]] : [o[i], o[EQUIPOS - 1 - i]]));
	const dia = fecha > FECHAS_IDA ? ida.map(([a, b]) => [b, a]) : ida;
	return total > EQUIPOS ? [...dia, ...dia.map(([a, b]) => [a + EQUIPOS, b + EQUIPOS])] : dia;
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

// La tabla única: 3 puntos por partido ganado; después peleas y rounds de diferencia.
export function tabla(peleas, div = 0) {
	const filas = Array.from({ length: EQUIPOS }, (_, i) => ({ e: i + div * EQUIPOS, pj: 0, g: 0, p: 0, gf: 0, gc: 0, rf: 0, rc: 0, pts: 0 }));
	for (const m of partidosJugados(peleas).filter((x) => divisionDe(x.a) === div)) {
		for (const [e, w, l, rw, rl, cap] of [[m.a, m.wa, m.wb, m.ra, m.rb, m.ca], [m.b, m.wb, m.wa, m.rb, m.ra, m.cb]]) {
			const f = filas[e - div * EQUIPOS];
			f.pj++; f.gf += w; f.gc += l; f.rf += rw; f.rc += rl;
			if (w > l) { f.g++; f.pts += 3; } else f.p++;
			if (cap) f.pts += 1;
		}
	}
	return filas.sort((x, y) => y.pts - x.pts || (y.gf - y.gc) - (x.gf - x.gc) || (y.rf - y.rc) - (x.rf - x.rc) || y.rf - x.rf || x.e - y.e);
}

// Los partidos de una fecha: [[equipo, equipo]] (índices 0..19).
export const cruces = (fecha, total) => cruzarTodos(fecha, total);

// ---- cansancio, lesiones y rendimiento (reglas del usuario) ----
// Cada partido seguido es un tier menos (con una fecha de descanso queda nuevo) y más riesgo de lesión; la lesión de
// gravedad g (1 a 5) deja afuera 2·g fechas. El que perdió 2 de cada 3 (con 5 peleas o más) baja un tier el resto de la
// temporada; si perdió 4 de cada 5, el club lo puede rescindir en el próximo mercado.
export const TIER_ORDEN = ["S", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10"];
export const MIN_PELEAS_FORMA = 5, PENA_INFILTRADO = 3;
export const MAX_SEGUIDOS = 3; // con 3 partidos encima, el que vuelve a jugar se lesiona seguro
export const riesgoLesion = (cansancio) => Math.min(0.4, 0.03 + 0.05 * cansancio);
export const PROB_GRAVEDAD = [0.45, 0.28, 0.15, 0.08, 0.04];
export function gravedad(rng = Math.random) {
	let x = rng();
	const g = PROB_GRAVEDAD.findIndex((p) => (x -= p) < 0);
	return g < 0 ? 5 : g + 1;
}
export const fechasFuera = (g) => 2 * g;

// Descanso obligatorio (pedido del usuario): como mucho 3 fechas seguidas (tier Z: 1, nunca dos pegadas). El que juega
// igual queda suspendido 3 fechas por cada rival que haya volteado en esa pelea. Cuenta solo si llegó a entrar.
export const SEGUIDAS = 3, SEGUIDAS_Z = 1, FECHAS_POR_BAJA = 3;
export const sinDescanso = (j, s) => (s?.racha || 0) >= (esZ(j) ? SEGUIDAS_Z : SEGUIDAS);
// Cómo llega cada uno después de las primeras `hasta` fechas: Map k → { c, pj, pg, mal, muyMal, fuera, g }.
export function estadoJugadores(peleas, hasta) {
	const out = new Map();
	for (let f = 1; f <= hasta; f++) {
		const jugo = new Map();
		// en el 5 contra 5 uno puede pelear varias veces en la fecha: cansa como un solo partido
		for (const x of peleas) if (x.f === f) for (const [k, gano, les, san] of [[x.ka, x.wa > x.wb, x.la, x.sa], [x.kb, x.wb > x.wa, x.lb, x.sb]]) {
			const u = jugo.get(k) || { pj: 0, pg: 0, les: 0, san: 0 };
			u.pj++; u.pg += gano ? 1 : 0; u.les ||= les || 0; u.san ||= san || 0;
			jugo.set(k, u);
		}
		for (const k of jugo.keys()) if (!out.has(k)) out.set(k, { c: 0, racha: 0, pj: 0, pg: 0, mal: false, bien: false, vuelve: 0, hasta: 0, g: 0 });
		for (const [k, s] of out) {
			if (!jugo.has(k)) { s.c = Math.max(0, s.c - 1); s.racha = 0; continue; } // cada fecha de descanso saca un partido de encima
			const { pj, pg, les, san } = jugo.get(k);
			s.c++; s.racha++; s.pj += pj; s.pg += pg;
			if (san) s.hasta = Math.max(s.hasta, f) + san;
			if (les && f + fechasFuera(les) > s.vuelve) { s.vuelve = f + fechasFuera(les); s.g = les; }
			if (s.pj >= MIN_PELEAS_FORMA && (s.pj - s.pg) * 3 >= s.pj * 2) s.mal = true;
			if (s.pj >= MIN_PELEAS_FORMA && s.pg * 5 >= s.pj * 4) s.bien = true; // gana 4 de cada 5: sube un tier (pedido del usuario)
		}
	}
	for (const s of out.values()) { s.susp = Math.max(0, s.hasta - hasta); s.fuera = Math.max(s.susp, s.vuelve - hasta); s.muyMal = s.pj >= MIN_PELEAS_FORMA && (s.pj - s.pg) * 5 >= s.pj * 4; }
	return out;
}
// Cuántos tiers abajo pelea (sin contar lo que no puede bajar más).
export const penaDe = (s) => s?.c || 0; // solo el cansancio: subir o bajar por rendimiento es permanente (niveles.js)
export const tierCon = (tier, pena) => { const n = TIER_ORDEN.indexOf(tier); return n < 0 ? tier : TIER_ORDEN[Math.max(0, Math.min(TIER_ORDEN.length - 1, n + pena))]; };
const nivel = (j, s) => Math.max(0, TIER_ORDEN.indexOf(tierCon(j.t, penaDe(s))));

// Qué partidos pesan: clásico, pelea directa en la tabla o, al final, los de la punta.
export function importancia(fecha, ea, eb, eq, peleas) {
	if (esClasicoClub(eq[ea].n, eq[eb].n)) return true;
	if (fecha < 6) return false;
	const orden = tabla(peleas, divisionDe(ea)).map((x) => x.e), a = orden.indexOf(ea), b = orden.indexOf(eb);
	return (Math.abs(a - b) <= 3 && Math.min(a, b) < 10) || (fecha >= 30 && Math.min(a, b) < 4);
}

// Los 5 que manda un club a un partido (5 distintos), de mejor a peor. Pedido del usuario: que no revienten a sus
// jugadores. En un partido importante van los titulares e indiscutidos aunque tengan algo de cansancio (nunca si se
// lesionaría seguro); si no, descansa el que viene jugando. `facil`: además guarda a las 2 figuras. `guardar` (rival muy
// superior o clásico a la vista): guarda a todos los S y 1. Un lesionado solo entra (infiltrado) si no llega a 5 sanos.
export function alineacion(equipo, st, { importante = true, guardar = false, facil = false } = {}) {
	const s = (j) => st?.get(j.k), c = (j) => s(j)?.c || 0;
	const base = (j) => -10 * nivel(j, s(j)) + fuerza(j) / 1000;
	const reservados = new Set(facil ? equipo.c.filter((j) => !s(j)?.fuera).sort((a, b) => base(b) - base(a)).slice(0, 2).map((j) => j.k) : []);
	const fijo = (j) => (equipo.cap === j.k ? 4 : 0) + (esIdolo(equipo, j.k) || j.rol === "figura" || j.rol === "titular" ? 6 : 0);
	const puntaje = (j) => base(j) + (importante ? fijo(j) : 0)
		- (importante ? 4 : 40) * c(j)
		- (guardar && ["S", "1"].includes(j.t) ? 25 : 0) - (reservados.has(j.k) ? 25 : 0) - (c(j) >= MAX_SEGUIDOS ? 1000 : 0);
	// primero los que pueden jugar; si no alcanza: lesionados infiltrados, sin descanso y, recién al final, suspendidos
	const mejor = (a, b) => puntaje(b) - puntaje(a), vuelta = (a, b) => s(a).fuera - s(b).fuera;
	const sanos = equipo.c.filter((j) => !s(j)?.fuera && !sinDescanso(j, s(j))).sort(mejor).slice(0, TITULARES);
	const resto = [
		...equipo.c.filter((j) => s(j)?.fuera && !s(j).susp).sort(vuelta).map((j) => ({ j, infiltrado: true })),
		...equipo.c.filter((j) => !s(j)?.fuera && sinDescanso(j, s(j))).sort(mejor).map((j) => ({ j, infiltrado: false })),
		...equipo.c.filter((j) => s(j)?.susp).sort(vuelta).map((j) => ({ j, infiltrado: true })),
	].slice(0, TITULARES - sanos.length);
	return [...sanos.map((j) => ({ j, infiltrado: false })), ...resto]
		.sort((a, b) => nivel(a.j, s(a.j)) - nivel(b.j, s(b.j)) || fuerza(b.j) - fuerza(a.j));
}
// El nivel medio de sus 5 mejores de hoy (menor = más fuerte; es la posición en TIER_ORDEN).
export const poderDe = (equipo, st) => alineacion(equipo, st).reduce((n, x) => n + nivel(x.j, st.get(x.j.k)), 0) / TITULARES;
// Las dos alineaciones de un partido.
export function alineaciones(fecha, ea, eb, eq, peleas, st = estadoJugadores(peleas, fecha - 1)) {
	const importante = importancia(fecha, ea, eb, eq, peleas);
	const poder = (i) => poderDe(eq[i], st);
	return [[ea, eb], [eb, ea]].map(([yo, rival]) => {
		const sigue = fecha < FECHAS && cruces(fecha + 1, eq.length).find((c) => c.includes(yo))?.find((i) => i !== yo);
		const guardar = !importante && (poder(rival) - poder(yo) <= -1.5 || (sigue !== false && sigue !== undefined && esClasicoClub(eq[yo].n, eq[sigue].n)));
		const facil = !importante && poder(rival) - poder(yo) >= 1;
		return alineacion(eq[yo], st, { importante, guardar, facil });
	});
}

// Pone al día los planteles guardados en el último mercado: sueldos ya pagados y plata de los partidos desde entonces.
function preparar(eq, fechas, peleas) {
	let f = 0;
	fechas.forEach((x, i) => { if (x?.mer) f = i + 1; });
	for (const e of eq) for (const j of e.c) if (j.sal != null) j.sal = topeSueldo(j, j.sal);
	// un mercado guardado sin `pg` es de cuando no se cobraban los partidos: se paga todo lo de la temporada, una vez
	cobrarPartidos(eq, peleas, f && leer(fechas[f - 1].mer, {}).pg ? f : 1);
}
const leer = (x, def) => { try { return JSON.parse(x) ?? def; } catch { return def; } };

// Lo próximo de la Liga: { edicion, fecha, eq, mov, peleas }. Se juega cuando el usuario quiere (pedido suyo).
// Los que están en alza en la Liga (la temporada en curso; si la nueva no arrancó, la última): suben un tier también
// en la Liga Regional.
export function enAlza(torneos) {
	let e = 0;
	while (torneos?.[`liga${e + 1}f1`]) e++;
	if (!e) return [];
	const peleas = Array.from({ length: FECHAS }, (_, i) => leer(torneos[`liga${e}f${i + 1}`]?.lp, [])).flat();
	return [...new Set([...estadoJugadores(peleas, FECHAS)].filter(([, s]) => s.bien).map(([k]) => baseClave(k)))];
}
export function estadoLiga(torneos) {
	const todos = torneos || {};
	let edicion = 1;
	while (todos[`liga${edicion}f${FECHAS}`]) edicion++;
	let fecha = 1;
	while (todos[`liga${edicion}f${fecha}`]) fecha++;
	const hechas = Array.from({ length: fecha - 1 }, (_, i) => todos[`liga${edicion}f${i + 1}`]);
	// el último mercado de la temporada es el que vale
	const mer = leer([...hechas].reverse().find((x) => x?.mer)?.mer, {});
	let premios = {}, previo = null, flojos = [], bajos = [], sube = null;
	const triunfos = {};
	if (fecha === 1 && edicion > 1) {
		const antes = Array.from({ length: FECHAS }, (_, i) => todos[`liga${edicion - 1}f${i + 1}`]);
		previo = leer([...antes].reverse().find((x) => x?.mer)?.mer, {}).eq || null;
		const jugadas = antes.flatMap((t) => leer(t?.lp, []));
		premios = premiosLiga(previo, jugadas);
		sube = ascensos(previo, jugadas);
		if (previo) preparar(previo, antes, jugadas);
		flojos = [...estadoJugadores(jugadas, FECHAS)].filter(([, s]) => s.muyMal).map(([k]) => k);
		bajos = [...estadoJugadores(jugadas, FECHAS)].filter(([, s]) => s.mal).map(([k]) => k);
		for (const x of jugadas) { const k = x.wa > x.wb ? x.ka : x.kb; triunfos[k] = (triunfos[k] || 0) + 1; }
	}
	if (mer.eq) preparar(mer.eq, hechas, hechas.flatMap((x) => leer(x.lp, [])));
	// durante la temporada el mercado vuelve a abrirse (tras 10 fechas y al terminar la primera vuelta)
	if (fecha > 1 && FECHAS_MERCADO.includes(fecha)) {
		const jugadas = hechas.flatMap((x) => leer(x.lp, []));
		previo = mer.eq || null;
		for (const x of jugadas) { const k = x.wa > x.wb ? x.ka : x.kb; triunfos[k] = (triunfos[k] || 0) + 1; }
		flojos = [...estadoJugadores(jugadas, fecha - 1)].filter(([, s]) => s.muyMal).map(([k]) => k);
		bajos = [...estadoJugadores(jugadas, fecha - 1)].filter(([, s]) => s.mal).map(([k]) => k);
	}
	return { edicion, fecha, premios, previo, triunfos, flojos, bajos, sube, eq: mer.eq || null, mov: mer.mov || [], peleas: hechas.flatMap((t) => leer(t.lp, [])) };
}

// ---- pases de los clubes con persona (pedido del usuario) ----
// Investigar → al día siguiente el club cuenta cómo está el jugador → al segundo día llega el precio → se negocia →
// se arma el contrato con el jugador. El valor que le puso cada presidente no lo sabe nadie.
export const ROLES_CONTRATO = { figura: ["Figura del equipo", 1], titular: ["Titular", 1.07], rotacion: ["Rotación", 1.15], suplente: ["Suplente", 1.35] };
export const clavePase = (yo, k) => `${yo}:${k}`;
// Renovar (pedido del usuario): al que está en su última temporada de contrato se le puede firmar uno nuevo; si no,
// al terminar la temporada queda libre. `anios` = temporadas además de esta.
export const porVencer = (mk, j) => !j.prest && j.hasta != null && j.hasta <= mk.edicion;
export function renovar(mk, yo, k, { sueldo: paga, rol, anios }) {
	const e = mk.eq[yo], j = e.c.find((x) => x.k === k), no = (texto) => ({ ok: false, texto });
	if (!j || !porVencer(mk, j)) return no("A ese todavía no le vence el contrato.");
	const s = Math.floor(+paga || 0), a = Math.floor(+anios || 0);
	if (s < 1) return no("Poné cuánto va a cobrar.");
	if (!ROLES_CONTRATO[rol] || a < 1 || a > 3) return no("Elegí el lugar en el plantel y las temporadas.");
	const max = esZ(j) ? SUELDO_MAX_Z : SUELDO_MAX;
	if (s > max) return no(`El sueldo máximo es ${max}.`);
	if (masaSalarial(e) - salarioDe(j) + topeSueldo(j, s) > TOPE_SALARIOS) return no(`Te pasás del tope de salarios (${TOPE_SALARIOS}).`);
	const marca = `${mk.dia || 1}:${k}`, intentos = ((mk.renov ||= {})[k] ||= []);
	if (intentos.filter((x) => x === marca).length >= 3) return no("Por hoy no quiere hablar más: probá mañana.");
	const pide = pretension(mk, k, j, rol, a), quinto = e.c.map(fuerza).sort((x, y) => y - x)[TITULARES - 1] ?? 0;
	if (rol === "suplente" && fuerza(j) > quinto) { intentos.push(marca); return { ok: true, texto: "No acepta ser suplente." }; }
	if (s < pide) { intentos.push(marca); return { ok: true, texto: `Pide ${pide} 🪙 de sueldo para renovar.` }; }
	Object.assign(j, { sal: topeSueldo(j, s), rol, hasta: mk.edicion + a });
	return { ok: true, texto: `¡Renovó por ${a} temporada${a > 1 ? "s" : ""} más!` };
}
const duenioDe = (mk, k) => mk.eq.findIndex((e) => e.c.some((j) => j.k === k));
function valorSecreto(mk, o, j, yo) {
	const e = mk.eq[o], titular = e.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).indexOf(j) < TITULARES;
	const apego = (titular ? 1.2 : 0.75) + (j.b ? 0.3 : 0) + Math.min(0.5, (mk.triunfos[j.k] || 0) * 0.07) + (azarFijo(mk.edicion + e.n + j.k) - 0.5) * 0.3;
	const rival = esClasicoClub(mk.eq[yo].n, e.n);
	const v = j.p * (1 + (perfilDe(e).pide - 1) * 0.5) * apego * (rival ? RECARGO_CLASICO : 1);
	return Math.max(1, Math.round(j.cola ? Math.min(v, j.p * TOPE_COLA) : v));
}
// ---- acuerdos de palabra (antes del mercado) ----
export const MAX_PALABRAS = 3;
const DIO_PALABRA = "Ya le dio su palabra a otro club.";
const comprometido = (mk, yo, k) => mk.reservados?.[k] != null && mk.reservados[k] !== mk.eq[yo].n;
// Al abrir el mercado, el acuerdo aparece como un negocio ya adelantado: con un libre solo falta firmar;
// con uno de otro club ya se sabe el precio y hay que arreglar el pase.
export function abrirPalabra(mk, libres, yo, k, palabra) {
	const o = duenioDe(mk, k), d = mk.dia || 1;
	if (o === yo || mk.mios?.includes(o)) return false;
	const j = o >= 0 ? mk.eq[o].c.find((x) => x.k === k) : libres.find((x) => x.k === k);
	if (!j) return false;
	const { sueldo: paga, rol, anios } = palabra;
	(mk.neg ||= {})[clavePase(yo, k)] = { yo, k, id: j.id, o: o < 0 ? null : o, intentos: 0, palabra: { sueldo: paga, rol, anios }, ...(o < 0 ? { d, estado: "contrato", ficha: j, acordado: j.p } : { d: d - 2, estado: "investigando", precio: valorSecreto(mk, o, j, yo) }) };
	return true;
}
export function investigar(mk, libres, yo, k) {
	const no = (texto) => ({ ok: false, texto }), id = clavePase(yo, k), antes = mk.neg?.[id];
	if (antes && !["roto", "hecho", "cancelado"].includes(antes.estado)) return no("Ya lo estás averiguando.");
	if (antes?.estado === "cancelado" && antes.d === mk.dia) return no("La cancelaste hoy: probá otro día.");
	if (antes?.estado === "roto" && antes.d === mk.dia) return no("La negociación se cayó hoy: probá otro día.");
	const o = duenioDe(mk, k), d = mk.dia || 1, disputado = mk.pujas?.[k] && mk.pujas[k].yo !== yo ? mk.pujas[k] : null;
	if (o === yo) return no("Ya es de tu club.");
	if (comprometido(mk, yo, k)) return no(DIO_PALABRA);
	if (mk.mios?.includes(o)) return no("Es del club de tu amigo: hacele una oferta.");
	let j, precio = null;
	if (o >= 0 && cerrado(mk, o, k)) return no("No está en venta.");
	if (o >= 0) {
		j = mk.eq[o].c.find((x) => x.k === k);
		precio = valorSecreto(mk, o, j, yo);
	} else {
		j = libres.find((x) => x.k === k);
		if (!j || (!disputado && !tiendaDe(mk, libres)[d - 1].includes(k))) return no("Hoy no está en la tienda.");
	}
	(mk.neg ||= {})[id] = { yo, k, id: j.id, o: o < 0 ? null : o, d, estado: "investigando", intentos: 0, ...(o < 0 ? { ficha: j, acordado: j.p } : { precio }) };
	// si otra persona ya ofertó, se puede contestar en el momento
	if (disputado) Object.assign(mk.neg[id], o < 0 ? { d: d - 2, acordado: Math.max(j.p, disputado.precio) } : { d: d - 2, estado: "contrato", acordado: disputado.precio });
	mk.mov.push({ d, tipo: "consulta", e: yo, o: o < 0 ? null : o, k, id: j.id, m: 0, res: "info" });
	return { ok: true, texto: "Averiguando: mañana te contestan." };
}
// Al pasar el día, cada jugador disputado se va con la mejor oferta (la única que queda anotada).
export function resolverPujas(mk) {
	for (const [k, p] of Object.entries(mk.pujas || {})) {
		delete mk.pujas[k];
		const n = mk.neg?.[clavePase(p.yo, k)];
		const r = n && contratar(mk, p.yo, k, { sueldo: p.sueldo, rol: p.rol, anios: p.anios, pase: p.precio }, true);
		if (!r || n.estado !== "hecho") mk.mov.push({ d: mk.dia || 1, tipo: p.o == null ? "libre" : "compra", e: p.yo, o: p.o, k, id: p.id, m: p.precio, res: "nofue" });
		else for (const x of Object.values(mk.neg)) if (x.k === k && x.yo !== p.yo && !["hecho", "cancelado"].includes(x.estado)) x.estado = "roto", x.d = (mk.dia || 1) + 1;
	}
}
// Las ofertas de otros que se pueden superar.
export const pujasAjenas = (mk, yo) => Object.entries(mk.pujas || {}).filter(([, p]) => p.yo !== yo).map(([k, p]) => ({ k, ...p }));
// Bajarse de un negocio propio, sin costo. Ese jugador se puede volver a investigar otro día.
export function cancelar(mk, yo, k) {
	const n = mk.neg?.[clavePase(yo, k)];
	if (!n || ["hecho", "cancelado"].includes(n.estado)) return { ok: false, texto: "No hay negociación abierta." };
	n.estado = "cancelado"; n.d = mk.dia || 1;
	if (mk.pujas?.[k]?.yo === yo) delete mk.pujas[k];
	return { ok: true, texto: "Operación cancelada." };
}
// Retirar una oferta entre amigos en la que se está esperando al otro.
export function retirarOferta(mk, yo, n) {
	const op = mk.ofertas?.[n];
	if (!op || (op.o !== yo && op.e !== yo)) return { ok: false, texto: "" };
	mk.ofertas.splice(n, 1);
	const { para, ...base } = op;
	mk.mov.push({ ...base, res: "rechazado" });
	return { ok: true, texto: "Operación cancelada." };
}
// Lo que ya se sabe de un jugador averiguado.
export function informe(mk, n) {
	const dias = (mk.dia || 1) - n.d;
	if (n.o == null) return { dias, listo: dias >= 1, lineas: dias >= 1 ? ["Está libre: solo hay que arreglar el contrato."] : [] };
	const e = mk.eq[n.o], j = e.c.find((x) => x.k === n.k);
	if (!j) return { dias, listo: false, fuera: true, lineas: ["Ya no está en ese club."] };
	if (dias < 1) return { dias, listo: false, lineas: [] };
	const titular = e.c.slice().sort((a, b) => fuerza(b) - fuerza(a)).indexOf(j) < TITULARES;
	const nuevo = recienLlegado(mk, n.k), sinLista = cerrado(mk, n.o, n.k), transferible = !j.prest && !nuevo && !sinLista && e.c.length > MINIMO, idolo = esIdolo(e, n.k);
	const rel = n.precio / Math.max(1, j.p);
	const lineas = [idolo ? "El club lo adora: es ídolo." : titular ? "Le tienen mucho aprecio: es titular." : "Es uno más del plantel.",
		!transferible ? (nuevo ? RECIEN : sinLista ? "No está en venta." : "No es transferible.") : idolo ? "No lo quieren vender: solo una cifra muy elevada podría convencerlos." : "Es transferible.",
		...(transferible && !idolo ? [rel <= 0.95 ? "Va a ser fácil." : rel <= 1.35 ? "Se puede, con una buena oferta." : "Va a ser difícil."] : [])];
	// por un ídolo no ponen precio: se ofrece a ciegas
	const pide = transferible && !idolo && dias >= 2 ? Math.max(n.precio, Math.round(n.precio * 1.15)) : null;
	const prestamo = pide != null && !esClasicoClub(mk.eq[n.yo].n, e.n) ? Math.max(1, Math.round(n.precio * PARTE_PRESTAMO)) : null;
	const opcion = prestamo != null ? Math.max(1, Math.round(n.precio * OPCION_PRESTAMO)) : null;
	// a un ídolo también se le puede pedir el préstamo, a ciegas (pedido del usuario); al clásico, no
	const ciego = idolo && transferible && dias >= 2 && !esClasicoClub(mk.eq[n.yo].n, e.n);
	return { dias, listo: transferible && dias >= 2, transferible, idolo, lineas, pide, prestamo, opcion, ciego };
}
export const minimaOpcion = (mk, k, sugerida) => Math.round(sugerida * (0.8 + 0.15 * azarFijo(k + "|opc|" + mk.edicion)));
// Lo que hace falta para que presten a un ídolo: entre 2 y 3 préstamos comunes (secreto).
export const prestamoIdolo = (mk, n) => Math.max(1, Math.round(n.precio * PARTE_PRESTAMO * (2 + azarFijo(mk.edicion + "presta" + n.k))));
export const PARTE_PRESTAMO = 0.15, OPCION_PRESTAMO = 1.3; // la opción de compra: 1,3 veces lo que vale para el club
// Pedir a préstamo por una temporada a un club del juego: no hay contrato que arreglar, sigue con el suyo.
export function pedirPrestamo(mk, yo, k, monto, opcion) {
	const n = mk.neg?.[clavePase(yo, k)], no = (texto) => ({ ok: false, texto });
	if (!n || n.estado !== "investigando" || n.o == null) return no("No hay negociación abierta.");
	const inf = informe(mk, n);
	if (inf.prestamo == null && !inf.ciego) return no("No lo prestan.");
	const pide = inf.ciego ? prestamoIdolo(mk, n) : inf.prestamo, sugerida = inf.ciego ? Math.round(n.precio * 3) : inf.opcion;
	const opc = opcion == null || opcion === "" ? sugerida : Math.floor(+opcion || 0);
	const e = mk.eq[yo], m = Math.floor(+monto || 0);
	if (m < 1) return no("Poné cuánto ofrecés.");
	if (e.c.length >= CUPO) return no(`Plantel completo (${CUPO}): rescindí o vendé a uno primero.`);
	if (m > e.din) return no(`No tenés esa plata: hay ${e.din} en caja.`);
	if (opc < 1) return no("Poné la opción de compra.");
	// la opción de compra la propone la persona pero tiene que ser razonable (pedido del usuario): mínimo secreto
	if (m >= pide && opc < minimaOpcion(mk, n.k, sugerida)) {
		n.intentos++;
		if (n.intentos >= 3) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: "Con esa opción de compra no: la negociación se cayó." }; }
		return { ok: true, texto: `La opción de compra de ${opc} 🪙 es muy baja: proponé más.` };
	}
	if (m < pide) {
		n.intentos++;
		if ((!inf.ciego && m < pide * 0.6) || n.intentos >= 3) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: "Se ofendieron: la negociación se cayó." }; }
		return { ok: true, texto: inf.ciego ? (m >= pide * 0.8 ? "Lo están pensando… pero no alcanza." : "Por él hace falta mucho más.") : `Es poco: por el préstamo piden ${pide} 🪙.` };
	}
	const op = { d: mk.dia || 1, tipo: "prestamo", e: yo, o: n.o, k, id: n.id, m, opc, charla: [{ q: yo, t: `¿Nos lo prestan por ${m} 🪙?` }, { q: n.o, t: "Trato hecho: vuelve al terminar la temporada." }] };
	if (!hacer(mk, op)) return no(`No se puede: ${normas(mk, op).find((x) => !x.ok)?.texto || "no está en norma"}.`);
	n.estado = "hecho";
	return { ok: true, texto: `¡Llega a préstamo! Se pagan ${m} 🪙.` };
}
// Lo que hace falta para que suelten a un ídolo: entre 2 y 3 veces lo que pedirían por él (secreto).
export const precioIdolo = (mk, n) => Math.round(n.precio * (2 + azarFijo(mk.edicion + "idolo" + n.k)));
// Comprar por porcentaje: `queda` es la parte que se guarda el vendedor (la cobra en la próxima venta).
export const QUEDA = [0, 10, 20, 30, 40, 50];
export const quedaValida = (q) => (QUEDA.includes(+q) ? +q : 0);
export const precioParte = (total, queda) => Math.max(1, Math.round(total * (1 - (quedaValida(queda) / 100) * 0.8)));
export function ofrecerPase(mk, yo, k, monto, queda = 0) {
	const n = mk.neg?.[clavePase(yo, k)], no = (texto) => ({ ok: false, texto });
	if (!n || n.estado !== "investigando" || n.o == null) return no("No hay negociación abierta.");
	const inf = informe(mk, n);
	if (!inf.listo) return no("Todavía no llegó el precio.");
	const m = Math.floor(+monto || 0);
	if (m < 1) return no("Poné cuánto ofrecés.");
	if (m > mk.eq[yo].din) return no(`No tenés esa plata: hay ${mk.eq[yo].din} en caja.`);
	const vale = precioParte(inf.idolo ? precioIdolo(mk, n) : n.precio, queda);
	if (m >= vale) { n.estado = "contrato"; n.acordado = m; n.pct = quedaValida(queda); return { ok: true, texto: inf.idolo ? `¡Los convenciste! Lo sueltan por ${m} 🪙. Ahora arreglá el contrato con el jugador.` : `El club acepta ${m} 🪙. Ahora arreglá el contrato con el jugador.` }; }
	n.intentos++;
	if (inf.idolo) {
		if (n.intentos >= 3) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: "Se cansaron: no lo venden. La negociación se cayó." }; }
		return { ok: true, texto: m >= vale * 0.8 ? "Lo están pensando… pero no alcanza." : "Ni lo discuten: por él hace falta mucho más." };
	}
	if (m < n.precio * 0.6 || n.intentos >= 3) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: "Se ofendieron: la negociación se cayó." }; }
	return { ok: true, texto: `Es poco: siguen pidiendo ${inf.pide} 🪙.` };
}
// Lo que pide el jugador (tampoco se sabe hasta que lo dice).
export function pretension(mk, k, j, rol, anios) {
	const quiere = 1 + Math.floor(azarFijo("anios" + k) * 3), base = salarioDe(j) * (0.9 + 0.4 * azarFijo(mk.edicion + "sal" + k));
	return topeSueldo(j, Math.max(1, Math.round(base * ROLES_CONTRATO[rol][1] * (1 + 0.08 * Math.abs(anios - quiere)))));
}
// Por un libre se puede ofrecer menos de lo que sale (pedido del usuario): hay un mínimo secreto, entre 75 % y 95 %.
export const minimoLibre = (mk, k, precio) => Math.max(1, Math.ceil(precio * (0.75 + 0.2 * azarFijo(mk.edicion + "libre" + k))));
export function contratar(mk, yo, k, { sueldo: paga, rol, anios, pase }, cierre = false) {
	const n = mk.neg?.[clavePase(yo, k)], no = (texto) => ({ ok: false, texto });
	const listo = n && (n.estado === "contrato" || (n.estado === "investigando" && n.o == null && informe(mk, n).listo));
	if (!listo) return no("Primero hay que arreglar el pase.");
	const e = mk.eq[yo], o = n.o == null ? null : mk.eq[n.o], a = Math.floor(+anios || 0), s = Math.floor(+paga || 0);
	if (!ROLES_CONTRATO[rol] || a < 1 || a > 3 || s < 1) return no("Completá sueldo, lugar en el plantel y temporadas.");
	const j = o ? o.c.find((x) => x.k === k) : n.ficha;
	if (o && recienLlegado(mk, k)) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: RECIEN }; }
	if (!j || (o && o.c.length <= MINIMO) || (!o && duenioDe(mk, k) >= 0)) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: "Llegaste tarde: ya no está disponible." }; }
	if (e.c.length >= CUPO) return no(`Plantel completo (${CUPO}): liberá a uno primero.`);
	let precio = n.acordado;
	if (!o && pase != null && pase !== "") {
		const m = Math.floor(+pase || 0);
		if (m < 1) return no("Poné cuánto ofrecés por el pase.");
		if (m < minimoLibre(mk, k, n.acordado)) {
			n.intentos++;
			if (n.intentos >= 5) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: "Se cansaron de las ofertas bajas: se cayó." }; }
			return { ok: true, texto: `Por ${m} 🪙 no aceptan: probá con un poco más.` };
		}
		precio = Math.min(m, n.acordado);
	}
	// Otra persona ya ofertó por él (pedido del usuario): para ganarlo hay que superar pase + sueldo.
	const rival = !cierre && mk.pujas?.[k] && mk.pujas[k].yo !== yo ? mk.pujas[k] : null;
	if (rival) precio = Math.max(precio, Math.floor(+pase || 0));
	if (cierre) precio = Math.max(precio, Math.floor(+pase || 0));
	if (rival && precio + s <= rival.total) return no(`${mk.eq[rival.yo].n} ya ofreció ${rival.precio} por el pase y ${rival.sueldo} de sueldo: para ganarlo, pase + sueldo tienen que sumar más de ${rival.total}.`);
	if (e.din < precio) return no(`No alcanza: el pase es ${precio} y tenés ${e.din}.`);
	if (s > (esZ(j) ? SUELDO_MAX_Z : SUELDO_MAX)) return no(`El sueldo máximo es ${esZ(j) ? SUELDO_MAX_Z : SUELDO_MAX}.`);
	if (masaSalarial(e) + topeSueldo(j, s) > TOPE_SALARIOS) return no(`Te pasás del tope de salarios (${TOPE_SALARIOS}): hoy pagás ${masaSalarial(e)}. Vendé o rescindí a uno primero.`);
	const quinto = e.c.map(fuerza).sort((x, y) => y - x)[TITULARES - 1] ?? 0;
	// quien dio su palabra la cumple: con lo acordado (o más), mismo lugar y mismas temporadas, firma
	const dicho = n.palabra, cumple = dicho && dicho.rol === rol && dicho.anios === a;
	const pide = cumple ? dicho.sueldo : pretension(mk, k, j, rol, a), noSuplente = rol === "suplente" && fuerza(j) > quinto;
	if (noSuplente || s < pide) {
		n.intentos++;
		if (n.intentos >= 5) { n.estado = "roto"; n.d = mk.dia || 1; return { ok: true, texto: "El jugador se cansó y se bajó." }; }
		return { ok: true, texto: noSuplente ? "El jugador: «No voy a un club a ser suplente»." : `El jugador: «Por eso quiero ${pide} 🪙 de contrato».` };
	}
	const tipo = o ? "compra" : "libre";
	// Con amigos no se firma en el acto: queda ofrecido hasta que pase el día, y otro lo puede superar.
	if (mk.subasta && !cierre) {
		(mk.pujas ||= {})[k] = { yo, id: n.id, o: n.o, precio, sueldo: s, total: precio + s, rol, anios: a };
		if (rival) mk.mov.push({ d: mk.dia || 1, tipo, e: rival.yo, o: n.o, k, id: n.id, m: rival.precio, res: "superado" });
		mk.mov.push({ d: mk.dia || 1, tipo, e: yo, o: n.o, k, id: n.id, m: precio, res: "puja" });
		return { ok: true, texto: `Oferta presentada: ${precio} 🪙 de pase y ${s} de sueldo. Si nadie la supera, firma al pasar el día.` };
	}
	const queda = o ? n.pct || 0 : 0;
	let firmado = j;
	if (o) {
		o.c.splice(o.c.indexOf(j), 1);
		// si un club anterior se había quedado con un porcentaje, lo cobra ahora
		const antes = j.pct && j.pct.n !== o.n ? mk.eq.find((x) => x.n === j.pct.n) : null;
		const parte = antes ? Math.round(n.acordado * j.pct.v / 100) : 0;
		if (antes) antes.din += parte;
		o.din += n.acordado - parte;
		if (o.idolos) o.idolos = o.idolos.filter((x) => x !== k);
		firmado = { ...j };
		if (queda) firmado.pct = { n: o.n, v: queda }; else delete firmado.pct;
	}
	e.din -= precio;
	e.c.push({ ...firmado, sal: topeSueldo(j, s), rol, hasta: mk.edicion + a - 1, desde: mk.edicion });
	n.estado = "hecho";
	mk.mov.push({ d: mk.dia || 1, tipo, e: yo, o: n.o, k, id: n.id, m: precio, res: "ok", ...(queda ? { pct: queda } : {}), ...(j.b ? { bomba: j.b } : {}), charla: [{ q: yo, t: `Firmó por ${a} temporada${a > 1 ? "s" : ""} como ${ROLES_CONTRATO[rol][0].toLowerCase()}: ${s} 🪙 de contrato.` }] });
	if (!mk.tocados.includes(k)) mk.tocados.push(k);
	return { ok: true, texto: `¡Fichado! Se paga ${precio} 🪙.` };
}
