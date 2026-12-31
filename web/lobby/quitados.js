// Personajes sacados del juego (pedido del usuario): en las ligas ya armadas entra otro del mismo tier en el mismo
// lugar del equipo, sin tocar nada más. El reemplazo es el primero de la lista que esa liga no tenga, así todos los
// celulares eligen el mismo. Trabaja sobre el texto guardado, también el que va anidado (historial, repeticiones).
export const QUITADOS = [
	{ clave: "wandenreich", id: "Wandenreich", reemplazos: ["GinjoKugo", "Lisa", "Rangiku", "Pepe", "Snape", "Eris", "Dagon", "Neptune"] },
];
// Una palabra entre comillas, con las barras que tenga según lo anidada que esté.
const entre = (x) => new RegExp(`(\\\\*")${x}(\\\\*")`, "g");

export function sinQuitados(dato, chars) {
	if (!dato) return dato;
	let txt = JSON.stringify(dato), cambio = false;
	for (const q of QUITADOS) {
		if (chars?.some((c) => c.id === q.id) || !(entre(q.clave).test(txt) || entre(q.id).test(txt))) continue;
		const nuevo = q.reemplazos.find((id) => !entre(id.toLowerCase()).test(txt) && !entre(id).test(txt) && chars?.some((c) => c.id === id));
		if (!nuevo) continue;
		txt = txt.replace(entre(q.clave), `$1${nuevo.toLowerCase()}$2`).replace(entre(q.id), `$1${nuevo}$2`);
		cambio = true;
	}
	if (!cambio) return dato;
	const out = JSON.parse(txt);
	ponerNombres(out, chars);
	return out;
}
// La serie (y el nombre) que viajaban con el anterior pasan a ser los del que entra.
function ponerNombres(o, chars) {
	if (!o || typeof o !== "object") return;
	const c = typeof o.id === "string" && QUITADOS.some((q) => q.reemplazos.includes(o.id)) && chars.find((x) => x.id === o.id);
	if (c) {
		if ("s" in o) o.s = c.serie || "";
		if ("serie" in o) o.serie = c.serie || null;
		if ("nombre" in o) o.nombre = c.name;
		if ("ent" in o) o.ent = c.grupo || c.name;
	}
	for (const v of Object.values(o)) ponerNombres(v, chars);
}
