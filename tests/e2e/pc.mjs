import { firebaseConfig } from "../../web/lobby/firebase-config.js";
const BASE = "https://mugen-online.pages.dev", cab = { "Content-Type": "application/json", Referer: BASE + "/" };
const s = await (await fetch(`https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=${firebaseConfig.apiKey}`, { method: "POST", headers: cab, body: '{"returnSecureToken":true}' })).json();
const t = (await (await fetch(`${firebaseConfig.databaseURL}/gimpc.json?auth=${s.idToken}`)).json()) || {};
const A = "-0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ_abcdefghijklmnopqrstuvwxyz";
const hora = (k) => new Date([...k.slice(0, 8)].reduce((n, c) => n * 64 + A.indexOf(c), 0)).toLocaleString("es-AR", { timeZone: "America/Argentina/Buenos_Aires" });
const ks = Object.keys(t).sort();
console.log("GIM total " + ks.length);
for (const k of ks.slice(-25)) console.log("GIM " + hora(k) + " " + t[k].a + " vs " + t[k].b);
