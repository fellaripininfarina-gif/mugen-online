// Noticias de la liga entre fecha y fecha (pedido del usuario): quién ganó con un solo personaje, quién pecheó,
// remontadas, lesiones y cambios de puntero. Sale todo de las peleas de la última fecha; no se guarda nada.
const FUERTE = new Set(["S", "1"]);
const elegir = (opciones, semilla) => opciones[semilla % opciones.length];

// peleas: las de toda la temporada ({f,g,ea,eb,ka,kb,wa,wb,la,lb}), en orden. Devuelve [{icono, texto}] de la última fecha.
export function noticias(peleas, { nombre, club, tier, puntero }, max = 8) {
	if (!peleas.length) return [];
	const fecha = Math.max(...peleas.map((x) => x.f));
	const partidos = new Map();
	for (const x of peleas) if (x.f === fecha) { if (!partidos.has(x.g)) partidos.set(x.g, []); partidos.get(x.g).push(x); }
	const out = [];
	const nota = (peso, icono, texto) => out.push({ peso, icono, texto });
	for (const [g, duelos] of partidos) {
		const { ea, eb } = duelos[0], clubes = [club(ea), club(eb)], bajas = [0, 0], victorias = [new Map(), new Map()];
		let ventaja = [0, 0]; // la mayor ventaja que llegó a tener cada lado
		for (const d of duelos) {
			const lado = d.wa > d.wb ? 0 : 1, k = lado === 0 ? d.ka : d.kb;
			bajas[1 - lado]++;
			victorias[lado].set(k, (victorias[lado].get(k) || 0) + 1);
			ventaja = ventaja.map((v, i) => Math.max(v, bajas[1 - i] - bajas[i]));
		}
		const gan = bajas[1] > bajas[0] ? 0 : 1, per = 1 - gan, G = clubes[gan], P = clubes[per], s = fecha + g;
		const [figura, veces] = [...victorias[gan]].sort((a, b) => b[1] - a[1])[0] || [];
		if (victorias[gan].size === 1 && veces >= 3) nota(100, "🔥", elegir([
			`¡Paliza! ${G} le ganó a ${P} con un solo personaje: ${nombre(figura)} bajó a los ${veces}.`,
			`${nombre(figura)} no dejó jugar a nadie más: él solo liquidó a ${P} para ${G}.`,
		], s));
		else if (veces >= 3) nota(70, "⭐", elegir([
			`${nombre(figura)} se cargó el equipo al hombro: ${veces} victorias para ${G} contra ${P}.`,
			`Noche enorme de ${nombre(figura)}: volteó a ${veces} de ${P}.`,
		], s));
		if (ventaja[per] >= 2) nota(90, "🥶", elegir([
			`${P} pecheó muchísimo: llegó a sacarle ${ventaja[per]} de ventaja a ${G} y lo perdió.`,
			`Increíble lo de ${P}: lo tenía ganado y ${G} se lo dio vuelta.`,
		], s));
		// los fuertes que se fueron sin ganar ninguna
		for (const lado of [0, 1]) {
			const vistos = new Set();
			for (const d of duelos) {
				const k = lado === 0 ? d.ka : d.kb;
				if (vistos.has(k)) continue;
				vistos.add(k);
				if (FUERTE.has(tier(k)) && !victorias[lado].has(k) && (lado === 0 ? d.wb > d.wa : d.wa > d.wb)) nota(tier(k) === "S" ? 80 : 50, "🧊", elegir([
					`${nombre(k)} pecheó: con todo su cartel, se fue de ${clubes[lado]} sin ganar ni una.`,
					`Papelón de ${nombre(k)} (${clubes[lado]}): lo bajaron sin que ganara una sola pelea.`,
				], s + lado));
			}
		}
		if (!bajas[gan]) nota(60, "💪", `${G} le pasó por arriba a ${P}: no perdió ni un peleador.`);
		for (const d of duelos) for (const [k, san, lado] of [[d.ka, d.sa, 0], [d.kb, d.sb, 1]]) if (san) nota(95, "🟥", `${nombre(k)} jugó sin descansar: ${clubes[lado]} lo pierde ${san} fechas por suspensión.`);
		for (const d of duelos) for (const [k, les, lado] of [[d.ka, d.la, 0], [d.kb, d.lb, 1]]) if (les) nota(40 + les, "🚑", `${nombre(k)} se lesionó: ${clubes[lado]} lo pierde ${2 * les} fechas.`);
	}
	if (puntero) {
		const ahora = puntero(peleas), antes = puntero(peleas.filter((x) => x.f < fecha));
		if (ahora != null && antes != null && ahora !== antes) nota(85, "👑", `Hay nuevo puntero: ${club(ahora)} le sacó la punta a ${club(antes)}.`);
		else if (ahora != null) nota(20, "📊", `${club(ahora)} sigue arriba de todos.`);
	}
	return out.sort((a, b) => b.peso - a.peso).slice(0, max).map(({ icono, texto }) => ({ icono, texto }));
}
