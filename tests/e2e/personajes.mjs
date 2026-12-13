// Ayuda para las pruebas: el selector de personajes tiene páginas y las versiones de un mismo personaje van en una tarjeta de grupo.
// mostrarChar deja en pantalla la tarjeta del personaje `id` (cambia de página y abre su grupo si hace falta) y devuelve su locator.
export async function mostrarChar(page, id, tp = "char-") {
	const loc = page.locator(`[data-testid="${tp}${id}"]`);
	if (await loc.count()) return loc;
	const cerrar = page.locator('[data-testid="grp-close"]');
	if (await cerrar.count()) { await cerrar.click(); if (await loc.count()) return loc; } // había un grupo abierto
	const grupo = await page.evaluate((x) => (window.__mugenLobby.roster.chars.find((c) => c.id === x) || {}).grupo || "", id);
	const objetivo = page.locator(`[data-testid="${grupo ? tp + "grupo-" + grupo : tp + id}"]`);
	if (!(await objetivo.count())) {
		const n = await page.locator(`[data-testid^="pag-${tp}-"]`).count();
		for (let i = 1; i <= n && !(await objetivo.count()); i++) await page.locator(`[data-testid="pag-${tp}-${i}"]`).click();
	}
	if (grupo) { await objetivo.click(); }
	await loc.waitFor({ timeout: 15000 });
	return loc;
}
