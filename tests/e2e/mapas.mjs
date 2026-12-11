// Ayuda para las pruebas: los mapas de una misma serie (2 o más) están dentro de una tarjeta de serie.
// abrirMapa deja en pantalla la tarjeta del mapa `st` (abre su serie si hace falta) y devuelve su testid.
export const mapaId = (st, tp = "") => tp + "stage-" + st.replace(/^stages\/|\.def$/g, "");
export async function abrirMapa(page, ros, st, tp = "") {
	const id = mapaId(st, tp), loc = page.locator(`[data-testid="${id}"]`);
	if (await loc.count()) return id;
	const cerrar = page.locator(`[data-testid="${tp}mapgrp-close"]`);
	if (await cerrar.count()) { await cerrar.click(); if (await loc.count()) return id; } // había otra serie abierta
	const sr = ros.stageInfo?.[st]?.serie;
	const g = sr && page.locator(`[data-testid="${tp}mapgrp-${sr}"]`);
	if (!g || !(await g.count())) throw new Error("no encuentro el mapa " + st + " ni su serie en pantalla");
	await g.click();
	await loc.waitFor({ timeout: 10000 });
	return id;
}
