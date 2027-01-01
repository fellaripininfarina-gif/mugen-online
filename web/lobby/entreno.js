// El gimnasio (pedido del usuario): peleas de verdad que corren solas en un servidor para medir mejor a los
// personajes. No son de ningún torneo ni liga: solo cuentan para subir o bajar de tier. Lógica pura.
import { ajustar, clavesGim, esperado, rendimiento, revisar, tiersBase, ORDEN, TOPE, tierDe as tierReal } from "./niveles.js";

export const URL_ENTRENO = "https://raw.githubusercontent.com/fellaripininfarina-gif/mugen-online/datos/entreno.json";
export const FALLAS = 3; // con tantas peleas que no terminaron, deja de entrenar
// Es una prueba, no una rutina (pedido del usuario): cuando una tanda confirma su tier, no pelea más.
export const TANDA = 10; // peleas (al mejor de 3 rounds) para decidir
export const VUELTAS = 5; // si desde la quinta tanda sube y baja (cambia de sentido), se deja como está
export const SUBE = 7, MINIMO = 4; // ganadas de una tanda: desde SUBE sube, hasta MINIMO baja (pedido del usuario)

// Los cruces del día: solo los que todavía no tienen su tier confirmado, contra uno de su mismo tier o el de al
// lado, y como mucho hasta completar su tanda (si cambia de tier, la siguiente ya se arma con el nuevo).
export function cruces(chars, clave, estado, cuantos, azar = Math.random, solo = null) {
	const por = new Map();
	for (const c of chars) { const k = clave(c); (por.get(k) || por.set(k, []).get(k)).push(c); }
	const sanas = (k) => por.get(k).filter((c) => (estado.fallas?.[c.id] || 0) < FALLAS);
	const version = (k) => { const v = sanas(k); return v[Math.floor(azar() * v.length)]; };
	const vivos = [...por.keys()].filter((k) => sanas(k).length);
	const faltan = new Map(vivos.filter((k) => !estado.p?.[k]?.listo && (!solo || solo.has(k))).map((k) => [k, TANDA - (estado.p?.[k]?.n || 0)]));
	const cerca = (a, k) => Math.abs(esperado(a.tier, por.get(k)[0].tier) - 0.5) <= 0.15;
	const out = [];
	while (out.length < cuantos && faltan.size) {
		// primero los que están por terminar (pedido del usuario: estaban todos en 9 de 10)
		const libres = [...faltan.keys()].map((k) => [k, faltan.get(k), azar()]).sort((a, b) => a[1] - b[1] || a[2] - b[2]).map((x) => x[0]);
		while (libres.length && out.length < cuantos) {
			const a = version(libres.shift());
			const veces = vecesDe(estado, clave(a));
			const posibles = libres.filter((k) => cerca(a, k)).sort((x, y) => veces(x) - veces(y));
			let kb = posibles.length && !veces(posibles[0]) ? libres.splice(libres.indexOf(posibles[0]), 1)[0] : null;
			// sin otro pendiente de su nivel, hace de rival uno ya confirmado (a él no le cuenta)
			if (kb === null) { const otros = vivos.filter((k) => k !== clave(a) && cerca(a, k));
				const menos = Math.min(...otros.map(veces)), nuevos = otros.filter((k) => veces(k) === menos);
				kb = nuevos[Math.floor(azar() * nuevos.length)] ?? libres.shift() ?? vivos.find((k) => k !== clave(a)); }
			if (kb === undefined) return out;
			const b = version(kb);
			for (const k of [clave(a), clave(b)]) if (faltan.has(k)) { if (faltan.get(k) <= 1) faltan.delete(k); else faltan.set(k, faltan.get(k) - 1); }
			out.push({ a: a.id, b: b.id, ka: clave(a), kb: clave(b), ta: tierReal(a), tb: tierReal(b) });
		}
	}
	return out;
}

// Suma los resultados (`g`: 1 ganó a, 2 ganó b, 0 empate, null no terminó).
// El tier de cada versión sin contar el gimnasio: contra eso se lee en qué tier peleó cada vez.
export function referencias(chars, clave, niveles, clasicos) {
	const copia = chars.map((c) => ({ ...c }));
	ajustar(copia, clave, niveles, clasicos);
	const out = new Map(copia.map((c) => [c.id, tierReal(c)]));
	out.k = clavesGim(chars, clave); // para saber qué versión peleó
	return out;
}
const corrido = (tier, d) => ORDEN[Math.max(0, Math.min(ORDEN.length - 1, ORDEN.indexOf(tier) - d))];

export function juntar(estado, resultados, ref = null) {
	const p = { ...(estado.p || {}) }, fallas = { ...(estado.fallas || {}) };
	let total = estado.total || 0;
	for (let r of resultados) {
		// se cuenta por versión: la que peleó se sabe por su id (lo guardado trae la clave de la tarjeta)
		if (ref?.k) r = { ...r, ka: ref.k.get(r.a) ?? r.ka, kb: ref.k.get(r.b) ?? r.kb };
		// «probar de nuevo» (pedido del usuario): no es una pelea; saca la marca y arranca otra tanda en el mismo tier
		if (r.o) {
			const a = p[r.ka];
			if (a?.listo) { p[r.ka] = { ...a, n: 0, s: 0, gt: 0, v: 1 }; delete p[r.ka].listo; }
			continue;
		}
		if (r.g === null) { for (const id of [r.a, r.b]) fallas[id] = (fallas[id] || 0) + 1; continue; }
		delete fallas[r.a]; delete fallas[r.b];
		if (r.g !== 1 && r.g !== 2) continue;
		total += 1;
		for (const [id, k, mio, suyo, gano] of [[r.a, r.ka, r.ta, r.tb, r.g === 1], [r.b, r.kb, r.tb, r.ta, r.g === 2]]) {
			let antes = p[k];
			// El tier en el que de verdad peleó en el gimnasio manda (el usuario vio que no quedaba el tier calculado):
			// si no es el que sale de las cuentas, se toma ese y la prueba empieza ahí. Así cada tanda es de un solo tier.
			const t0 = !r.r && ref?.get(id);
			const visto = t0 && ORDEN.includes(t0) && ORDEN.includes(mio) ? ORDEN.indexOf(t0) - ORDEN.indexOf(mio) : null;
			if (visto !== null) {
				const distinto = corrido(t0, antes?.d || 0) !== mio;
				// una pelea vieja en el tier de antes de que una regla nueva lo moviera: no cuenta ni lo devuelve
				const vieja = distinto && !!antes?.salio?.includes(visto);
				if (distinto && !vieja) {
					antes = { ...antes, d: visto, n: 0, s: 0, gt: 0, v: Math.min(antes?.v || 1, VUELTAS - 1) };
					delete antes.listo;
				}
				antes = { ...antes, d: antes?.d || 0 };
				p[k] = antes;
				if (vieja) continue;
			}
			if (antes?.listo) continue; // confirmado: su tier queda fijo para siempre (pedido del usuario)
			const nuevo = revisar(antes, { n: 1, s: (gano ? 1 : 0) - esperado(mio, suyo) }, TANDA);
			// gt: ganadas de la tanda en curso (para mostrarla)
			const gt = (antes?.gt ?? (antes?.v ? 0 : antes?.g || 0)) + (gano ? 1 : 0);
			const x = { ...nuevo, ...(antes?.salio ? { salio: antes.salio } : {}), pj: (antes?.pj || 0) + 1, g: (antes?.g || 0) + (gano ? 1 : 0), v: antes?.v || 0, gt };
			if (antes?.ult) x.ult = antes.ult;
			if (antes?.dir) x.dir = antes.dir;
			x.riv = [...(antes?.riv || []), id === r.a ? r.kb : r.ka].slice(-TANDA); // últimos rivales, para rotarlos
			if ((antes?.n || 0) + 1 >= TANDA) { // se cerró una tanda
				const jugadas = (antes?.n || 0) + 1;
				// se decide solo por las ganadas (pedido del usuario): 7 o más sube, 4 o menos baja, 5 y 6 se queda
				let cambio = gt >= SUBE ? 1 : gt <= MINIMO ? -1 : 0;
				x.d = Math.max(-TOPE, Math.min(TOPE, (antes?.d || 0) + cambio));
				cambio = x.d - (antes?.d || 0);
				x.v += 1;
				x.ult = { g: gt, n: jugadas }; // cómo le fue en la prueba que se cerró
				x.gt = 0;
				// ya no hay más arriba (o más abajo): queda ahí
				const tope = (cambio > 0 && mio === "Z") || (cambio < 0 && mio === "6");
				if (tope) x.d = antes?.d || 0;
				// el tope de tandas es solo para el que va y viene: el que sigue bajando (o subiendo) se prueba hasta el final
				if (!cambio || tope || (x.v >= VUELTAS && antes?.dir === -cambio)) x.listo = true;
				if (cambio) x.dir = cambio;
				// el tier que deja: las peleas viejas anotadas ahí ya no lo devuelven
				if (cambio && !tope) x.salio = [...(antes?.salio || []), antes?.d || 0];
			}
			p[k] = x;
		}
	}
	return { ...estado, total, p, fallas };
}

// Las peleas de la compu (modo gimnasio) se guardan sueltas en gimpc/<push>; acá se suman las que todavía no
// entraron. Las claves de push van en orden de tiempo, así que alcanza con recordar la última sumada (`pc`).
export function conPC(estado, peleas, ref = null) {
	const nuevas = Object.keys(peleas || {}).filter((k) => !estado.pc || k > estado.pc).sort();
	if (!nuevas.length) return estado;
	return { ...juntar(estado, nuevas.map((k) => peleas[k]), ref), pc: nuevas[nuevas.length - 1] };
}

// En cuál concentrarse: el que está en otra tanda (cambió de tier) o más avanzado; a igualdad, por orden fijo.
export function enfocar(claves, estado) {
	const peso = (k) => (estado.p?.[k]?.v || 0) * 100 + (estado.p?.[k]?.n || 0);
	return [...claves].sort((a, b) => peso(b) - peso(a) || (a < b ? -1 : 1))[0];
}

// cuántas veces le tocó `k` como rival a `ka` en sus últimas peleas
const vecesDe = (estado, ka) => (k) => (estado.p?.[ka]?.riv || []).reduce((t, x) => t + (x === k), 0);

// Modo compu «probar también los que no elegí» (pedido del usuario): pelea uno de los elegidos contra uno que no
// eligió, así avanzan los dos. De los demás va primero el que más peleas lleva, para que vayan terminando. Sin
// elegidos pendientes, siguen todos.
export function cruceAbierto(chars, clave, estado, elegidos, azar = Math.random) {
	const por = new Map();
	for (const c of chars) { const k = clave(c); (por.get(k) || por.set(k, []).get(k)).push(c); }
	const sanas = (k) => por.get(k).filter((c) => (estado.fallas?.[c.id] || 0) < FALLAS);
	const vivos = [...por.keys()].filter((k) => sanas(k).length);
	const faltan = vivos.filter((k) => !estado.p?.[k]?.listo), mios = faltan.filter((k) => elegidos.has(k));
	// Pedido del usuario: se enfoca en uno hasta terminarlo y recién ahí pasa a otro. Primero los que marcó; de esos
	// el que ya va por otra tanda y, si no, el que más peleas lleva (a igualdad, siempre el mismo).
	const ka = enfocar(mios.length ? mios : faltan, estado);
	if (ka === undefined) return null;
	const version = (k) => { const v = sanas(k); return v[Math.floor(azar() * v.length)]; };
	const a = version(ka);
	// Rivales de su mismo tier (se decide solo por las ganadas, así la prueba es pareja); si en su tier hay menos de
	// cinco, también los de al lado. Variados (pedido del usuario): primero los que menos veces le tocaron y entre esos
	// al azar, con preferencia por los no marcados que siguen en prueba (avanzan sin sacarle el foco a los marcados).
	const otrosVivos = vivos.filter((k) => k !== ka);
	const aDistancia = (d) => otrosVivos.filter((k) => Math.abs(ORDEN.indexOf(tierReal(por.get(k)[0])) - ORDEN.indexOf(tierReal(a))) <= d);
	const posibles = aDistancia(0).length >= 5 ? aDistancia(0) : aDistancia(1).length ? aDistancia(1) : otrosVivos;
	const veces = vecesDe(estado, ka);
	const peso = (k) => -veces(k) * 10 + (!elegidos.has(k) && !estado.p?.[k]?.listo ? 5 : 0);
	const kb = posibles.map((k) => [k, peso(k), azar()]).sort((x, y) => y[1] - x[1] || x[2] - y[2])[0]?.[0];
	if (kb === undefined) return null;
	const b = version(kb);
	return { a: a.id, b: b.id, ka, kb, ta: tierReal(a), tb: tierReal(b) };
}

// Pedido del usuario: los torneos y ligas cuentan en la misma tanda que el gimnasio. Cada pelea real se guarda como
// las de la compu, con `r`. `cl` = { clave: { rival: {v, d} } }: se anota una por cada victoria.
export function peleasJuego(cl, tierDe, idDe, u) {
	const out = [];
	for (const [ka, rivales] of Object.entries(cl || {}))
		for (const [kb, x] of Object.entries(rivales)) {
			const ta = String(tierDe(ka)), tb = String(tierDe(kb));
			if (!ORDEN.includes(ta) || !ORDEN.includes(tb)) continue;
			for (let i = 0; i < (x.v || 0); i++) out.push({ a: idDe(ka), b: idDe(kb), ka, kb, ta, tb, g: 1, u, r: 1 });
		}
	return out;
}
// Lo mismo, pelea por pelea de un torneo, así se sabe qué versión peleó.
export function peleasPartidos(t, tierDe, u) {
	const out = [];
	for (const m of [...t.partidos.filter((p) => !p.des && !p.sim), ...t.llave.flat()]) {
		if (m.gan === null || m.gan === undefined) continue;
		const g = t.part[m.gan], p = t.part[m.gan === m.a ? m.b : m.a];
		const ta = String(tierDe(g.id)), tb = String(tierDe(p.id));
		if (g.id === p.id || !ORDEN.includes(ta) || !ORDEN.includes(tb)) continue;
		out.push({ a: g.id, b: p.id, ka: g.clave, kb: p.clave, ta, tb, g: 1, u, r: 1 });
	}
	return out;
}
// Una sola vez: lo que se había peleado en torneos y ligas sin llegar a revisarse (menos de una tanda) entra en la
// tanda, con sus ganadas de verdad. Sale del historial `clasicos` menos lo que ya está en `gimpc` como pelea real
// (`r`), así no se cuenta dos veces.
export function semilla(estado, chars, clave, clasicos, pc) {
	if (estado.sem) return estado;
	const base = tiersBase(chars, clave), p = { ...(estado.p || {}) }, h = structuredClone(clasicos || {});
	for (const x of Object.values(pc || {})) {
		if (!x.r) continue;
		const [w, l] = x.g === 1 ? [x.ka, x.kb] : [x.kb, x.ka];
		if (h[w]?.[l]) h[w][l].v = (h[w][l].v || 0) - 1;
		if (h[l]?.[w]) h[l][w].d = (h[l][w].d || 0) - 1;
	}
	for (const [k, rivales] of Object.entries(h)) {
		const antes = p[k];
		const { n, s } = rendimiento(base.get(k), rivales, (r) => base.get(r));
		if (n <= 0 || n >= TANDA || antes?.listo) continue;
		const g = Object.entries(rivales).reduce((t, [r, x]) => t + (base.get(r) ? Math.max(0, x.v || 0) : 0), 0);
		p[k] = { d: antes?.d || 0, v: antes?.v || 0, n: (antes?.n || 0) + n, s: Math.round(((antes?.s || 0) + s) * 100) / 100, pj: (antes?.pj || 0) + n, g: (antes?.g || 0) + g, gt: (antes?.gt ?? antes?.g ?? 0) + g };
	}
	return { ...estado, p, sem: true };
}
