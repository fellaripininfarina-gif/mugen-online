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
const K = Object.keys(fin.p).find((k) => /accel/.test(k));
console.log("GR ACC estado " + K + " " + JSON.stringify(fin.p[K]) + " guardado " + JSON.stringify(estado.p?.[K]) + " niveles " + JSON.stringify(niveles?.[K]));
for (const key of Object.keys(pc).sort()) { const x = pc[key]; if (x.ka !== K && x.kb !== K) continue; const a = x.ka === K; console.log(`GR ACC pelea ${x.r ? "juego" : "gim"} ${x.o ? "REPETIR" : ""} tier ${a ? x.ta : x.tb} vs ${a ? x.kb : x.ka}(${a ? x.tb : x.ta}) ${x.g === null ? "nula" : (x.g === (a ? 1 : 2) ? "GANA" : "pierde")}`); }
console.log("GR fin-v2");
const T6 = chars.filter((c) => NV.tierDe(c) === "6").map((c) => `${c.id}(${c.name})`);
console.log("GR lista-T6 " + T6.join(" "));
const base = NV.tiersBase(chars, clave);
console.log("GR sin-fijar " + Object.keys(clasicos).filter((k) => !niveles?.[k] && NV.rendimiento(base.get(k), clasicos[k], (r) => base.get(r)).n >= 10).join(" "));
const motor = {}; for (const x of Object.values(pc)) if (!x.o) motor[x.r ? "torneo" : "gim"] = (motor[x.r ? "torneo" : "gim"] || 0) + 1;
console.log("GR origen " + JSON.stringify(motor) + " sem " + estado.sem + " total " + estado.total);
