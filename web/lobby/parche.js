// Redibujar sin titilar: en vez de reemplazar toda la pantalla se cambia solo lo distinto. Lo que sigue igual
// queda como estaba (no se recargan las fotos, no vuelven a correr las animaciones, no se pierde lo escrito).
const clave = (n) => (n.nodeType !== 1 ? `#${n.nodeType}` : [n.nodeName, n.classList[0], n.dataset.testid, n.dataset.id ?? n.querySelector("[data-id]")?.dataset.id].join("|"));

export function parchar(viejo, nuevo) {
	let cursor = viejo.firstChild;
	for (const n of [...nuevo.childNodes]) {
		const k = clave(n);
		let hay = cursor;
		while (hay && clave(hay) !== k) hay = hay.nextSibling;
		if (!hay) { viejo.insertBefore(n, cursor); continue; }
		// lo que había en el medio ya no va (nunca se mueve un nodo: eso reinicia sus animaciones)
		while (cursor !== hay) { const sig = cursor.nextSibling; cursor.remove(); cursor = sig; }
		cursor = hay.nextSibling;
		if (hay.isEqualNode(n)) continue;
		if (hay.nodeType !== 1) { hay.nodeValue = n.nodeValue; continue; }
		for (const a of [...hay.attributes]) if (!n.hasAttribute(a.name) && !(a.name === "open" && hay.nodeName === "DETAILS")) hay.removeAttribute(a.name);
		for (const a of [...n.attributes]) if (hay.getAttribute(a.name) !== a.value) hay.setAttribute(a.name, a.value);
		parchar(hay, n);
	}
	while (cursor) { const sig = cursor.nextSibling; cursor.remove(); cursor = sig; }
}
