// Tiers que cambian según el rendimiento (pedido del usuario): permanente y para todo el juego. Cada 10 peleas se
// revisa al personaje contra lo que se esperaba por el tier de cada rival: muy por encima sube uno, muy por debajo baja
// uno. Lógica pura; lo guardado está en niveles/<clave> = {d (tiers que subió, negativo = bajó), n, s (peleas sin
// revisar y cuánto rindió de más o de menos), ult}. Sin entrada, vale la revisión del historial de clasicos/.
export const ORDEN = ["S", "1", "2", "3", "4", "5"];
export const CADA = 10, MARGEN = 0.25, TOPE = 5;
// Lo que se espera que gane: 50 % entre iguales y 15 puntos más (o menos) por cada tier de diferencia.
export const esperado = (mio, rival) => Math.max(0.1, Math.min(0.9, 0.5 + 0.15 * (ORDEN.indexOf(rival) - ORDEN.indexOf(mio))));
// `rivales` = { clave: {v, d} }. Devuelve cuántas peleas fueron y cuánto rindió respecto de lo esperado.
export function rendimiento(mio, rivales, tierDe) {
	let n = 0, s = 0;
	for (const [r, x] of Object.entries(rivales || {})) {
		const suyo = tierDe(r), v = x.v || 0, jugadas = v + (x.d || 0);
		if (!ORDEN.includes(mio) || !ORDEN.includes(suyo) || !jugadas) continue;
		n += jugadas; s += v - jugadas * esperado(mio, suyo);
	}
	return { n, s };
}
// Suma peleas nuevas; al llegar a 10 decide (de a un escalón) y vuelve a contar.
export function revisar(antes, nuevo, cada = CADA) {
	let d = antes?.d || 0, n = (antes?.n || 0) + nuevo.n, s = (antes?.s || 0) + nuevo.s;
	if (n >= cada) {
		if (s / n >= MARGEN) d = Math.min(TOPE, d + 1);
		else if (s / n <= -MARGEN) d = Math.max(-TOPE, d - 1);
		n = 0; s = 0;
	}
	return { d, n, s: Math.round(s * 100) / 100 };
}
// El tier de siempre de cada personaje (el de su mejor versión).
export function tiersBase(chars, clave) {
	const out = new Map();
	for (const c of chars) {
		const k = clave(c), t = String((c.base || c).tier);
		if (ORDEN.includes(t) && (!out.has(k) || ORDEN.indexOf(t) < ORDEN.indexOf(out.get(k)))) out.set(k, t);
	}
	return out;
}
const mover = (tier, d) => { const i = ORDEN.indexOf(String(tier)); return i < 0 ? tier : ORDEN[Math.max(0, Math.min(ORDEN.length - 1, i - d))]; };
export const estadoDe = (k, guardados, clasicos, base) => guardados?.[k] || revisar(null, rendimiento(base.get(k), clasicos?.[k], (r) => base.get(r)));
// Deja cada personaje del juego con su tier de hoy (se puede volver a llamar: parte siempre del original).
// `gimnasio` = lo medido por las peleas del servidor (entreno.js): se suma a lo del juego.
export function ajustar(chars, clave, guardados, clasicos, gimnasio) {
	const base = tiersBase(chars, clave);
	for (const c of chars) {
		c.base ||= { tier: c.tier, ataque: c.ataque, defensa: c.defensa, formas: c.formas };
		const b = c.base, i = ORDEN.indexOf(String(b.tier));
		const d = i < 0 ? 0 : Math.max(-TOPE, Math.min(TOPE, estadoDe(clave(c), guardados, clasicos, base).d + (gimnasio?.[clave(c)]?.d || 0)));
		const tier = mover(b.tier, d), subio = i < 0 ? 0 : i - ORDEN.indexOf(String(tier));
		Object.assign(c, { tier, ajuste: subio, ataque: b.ataque + 5 * subio, defensa: b.defensa + 5 * subio });
		if (b.formas) c.formas = b.formas.map((f) => ({ ...f, tier: mover(f.tier, subio) }));
	}
}
