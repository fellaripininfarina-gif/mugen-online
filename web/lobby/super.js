// SHONEN RIVALS — SÚPER TORNEO SHONEN. Módulo puro.
// 100 personajes al azar, eliminación directa en 7 jornadas. Las jornadas se habilitan alternando 1 y 2 torneos
// normales, así cada edición dura 10. Cada jornada se guarda en torneos/super<edición>j<jornada>; su campo `sig`
// son los que pasan, en el orden de la llave.
export const NOMBRE_SUPER = "SÚPER TORNEO SHONEN", PARTICIPANTES = 100, LLAVE = 64;
export const CALENDARIO = [1, 3, 4, 6, 7, 9, 10], POR_EDICION = 10;
export const RONDAS = ["PRIMERA RONDA", "RONDA DE 64", "16AVOS DE FINAL", "OCTAVOS DE FINAL", "CUARTOS DE FINAL", "SEMIFINALES", "GRAN FINAL"];
export const DESDE = Date.parse("2026-12-28T23:40:00-03:00"); // cuentan los torneos normales desde acá

// La próxima jornada sin jugar: { edicion, jornada, habilitada, faltan, sig } (sig = null en la primera).
export function jornadaPendiente(torneos) {
	const jugados = Object.values(torneos || {}).filter((t) => t?.tipo === "normal" && t.fecha >= DESDE).length;
	let edicion = 1;
	while (torneos?.[`super${edicion}j${CALENDARIO.length}`]) edicion++;
	let jornada = 1;
	while (torneos?.[`super${edicion}j${jornada}`]) jornada++;
	const faltan = Math.max(0, (edicion - 1) * POR_EDICION + CALENDARIO[jornada - 1] - jugados);
	const sig = jornada > 1 ? Object.values(torneos[`super${edicion}j${jornada - 1}`].sig || {}) : null;
	return { edicion, jornada, habilitada: faltan === 0, faltan, sig };
}
