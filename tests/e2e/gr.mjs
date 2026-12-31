import { firebaseConfig } from "../../web/lobby/firebase-config.js";
import * as EN from "../../web/lobby/entreno.js";
import * as NV from "../../web/lobby/niveles.js";
import { clave } from "../../web/lobby/ranking.js";
const BASE = "https://mugen-online.pages.dev", cab = { "Content-Type": "application/json", Referer: BASE + "/" };
const s = await (await fetch(`https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=${firebaseConfig.apiKey}`, { method: "POST", headers: cab, body: '{"returnSecureToken":true}' })).json();
const get = async (n) => (await fetch(`${firebaseConfig.databaseURL}/${n}.json?auth=${s.idToken}`)).json();
const [niveles, clasicos, pc] = [await get("niveles"), await get("clasicos"), await get("gimpc")];
const { chars } = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
let estado = {}; try { estado = await (await fetch(EN.URL_ENTRENO)).json(); } catch {}
const ref = EN.referencias(chars, clave, niveles, clasicos);
const fin = EN.conPC(EN.semilla(estado, chars, clave, clasicos, pc), pc, ref);
const ult = new Map();
for (const key of Object.keys(pc).sort()) { const x = pc[key]; if (x.r) continue; ult.set(x.ka, [x.a, x.ta]); ult.set(x.kb, [x.b, x.tb]); }
NV.ajustar(chars, clave, niveles, clasicos, fin.p);
const dist = [], cambio = [];
for (const [k, [id, t]] of ult) {
	const c = chars.find((c) => c.id === id), x = fin.p[k];
	const linea = `${id}: base ${c.base.tier}, ultima pelea en ${t}, queda ${NV.tierDe(c)}${x?.listo ? " CALIF " + x.ult?.g + "/" + x.ult?.n : ""}`;
	if (NV.tierDe(c) !== t) dist.push(linea); else if (String(c.base.tier) !== String(c.tier)) cambio.push(linea);
}
console.log("GR peleados " + ult.size + " peleas " + Object.keys(pc).length);
console.log("GR Annie " + [...dist, ...cambio].filter((l) => /^Annie:/.test(l)).join());
console.log("GR movidos-respecto-ultima " + dist.length + " | " + dist.join(" ; "));
console.log("GR con-tier-nuevo " + cambio.length + " | " + cambio.join(" ; "));
console.log("GR flojos-calificados " + Object.entries(fin.p).filter(([, x]) => x.listo && x.ult && x.ult.g <= 4).map(([k, x]) => `${k}:${x.ult.g}/${x.ult.n} d${x.d}`).join(" "));
console.log("GR en-prueba-tras-bajar " + Object.entries(fin.p).filter(([, x]) => !x.listo && x.ult && x.ult.g <= 4).map(([k, x]) => `${k}:${x.ult.g}/${x.ult.n} d${x.d}`).join(" "));
console.log("GR mal-puestos " + Object.entries(fin.p).filter(([, x]) => x.listo && x.ult && (x.ult.g >= 7 || x.ult.g <= 4)).map(([k, x]) => `${k}:${x.ult.g}/${x.ult.n} d${x.d}`).join(" "));
console.log("GR en-Z-o-T6 " + chars.filter((c) => c.zg || c.tier === "6").map((c) => `${c.id}:${NV.tierDe(c)}`).join(" "));
