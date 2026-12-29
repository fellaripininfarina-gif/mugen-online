// SHONEN RIVALS — ARCADE DORADO. Módulo puro.
// El campeón de un torneo normal pelea contra los 6 campeones anteriores, uno atrás de otro; si pierde, se termina.
// 2 ganadas = tercer puesto, 4 = subcampeón, las 6 = campeón del Arcade Dorado.
export const NOMBRE_ARCADE = "ARCADE DORADO", RIVALES = 6;
// Cuentan los torneos normales jugados desde que existe el Arcade.
export const DESDE = Date.parse("2026-12-28T23:00:00-03:00");
export const PUESTOS = { 1: "Campeón del Arcade Dorado", 2: "Subcampeón del Arcade Dorado", 3: "Tercer puesto del Arcade Dorado" };
export const puesto = (ganadas) => (ganadas >= 6 ? 1 : ganadas >= 4 ? 2 : ganadas >= 2 ? 3 : 0);

// El Arcade más viejo sin jugar: { base, protagonista: {clave,id}, rivales: [{clave,id}] } o null.
export function arcadePendiente(torneos, existe = () => true) {
	const normales = Object.entries(torneos || {}).filter(([, t]) => t?.tipo === "normal" && t.campeon?.clave)
		.sort((a, b) => a[1].fecha - b[1].fecha || a[0].localeCompare(b[0]));
	for (let i = 0; i < normales.length; i++) {
		const [base, t] = normales[i];
		if (t.fecha < DESDE || torneos["arc" + base] || !existe(t.campeon)) continue;
		const rivales = new Map();
		for (let j = i - 1; j >= 0 && rivales.size < RIVALES; j--) {
			const c = normales[j][1].campeon;
			if (c.clave !== t.campeon.clave && !rivales.has(c.clave) && existe(c)) rivales.set(c.clave, c.id || null); // un personaje quitado del juego no puede pelear
		}
		if (rivales.size < RIVALES) continue;
		// salen en el orden en que fueron campeones: primero el más viejo
		return { base, protagonista: { clave: t.campeon.clave, id: t.campeon.id || null }, rivales: [...rivales].reverse().map(([clave, id]) => ({ clave, id })) };
	}
	return null;
}
