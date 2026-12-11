// Agrupa los personajes que son "el mismo" (campo `grupo` de roster.json, que viene de "grupos" en
// content/data/tiers.json). Devuelve la lista del selector: un ítem por personaje suelto o por grupo.
// Un grupo de un solo miembro se trata como personaje suelto. El grupo aparece donde está su primer miembro.
export function agrupar(chars) {
	const cuenta = {};
	for (const c of chars) if (c.grupo) cuenta[c.grupo] = (cuenta[c.grupo] || 0) + 1;
	const out = [], vistos = {};
	for (const c of chars) {
		if (!c.grupo || cuenta[c.grupo] < 2) { out.push({ grupo: null, c }); continue; }
		if (vistos[c.grupo]) { vistos[c.grupo].miembros.push(c); continue; }
		vistos[c.grupo] = { grupo: c.grupo, miembros: [c] };
		out.push(vistos[c.grupo]);
	}
	return out;
}

// Agrupa los mapas por serie para el selector de mapas (como los personajes con varias versiones).
// `serieDe(mapa)` devuelve la serie o "". Una serie con un solo mapa se muestra como mapa suelto.
// El grupo aparece donde está su primer mapa.
export function agruparMapas(stages, serieDe) {
	const cuenta = {};
	for (const s of stages) { const sr = serieDe(s); if (sr) cuenta[sr] = (cuenta[sr] || 0) + 1; }
	const out = [], vistos = {};
	for (const s of stages) {
		const sr = serieDe(s);
		if (!sr || cuenta[sr] < 2) { out.push({ serie: null, mapa: s }); continue; }
		if (vistos[sr]) { vistos[sr].mapas.push(s); continue; }
		vistos[sr] = { serie: sr, mapas: [s] };
		out.push(vistos[sr]);
	}
	return out;
}
