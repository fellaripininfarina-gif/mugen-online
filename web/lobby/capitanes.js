// SHONEN RIVALS — capitanes de la Liga Regional. El capitán es el protagonista o el co-protagonista del anime: de los
// dos, el de mejor tier (con el mismo tier, el protagonista). Si ninguno está en el juego o en el plantel, el de mejor
// tier del plantel. Claves del ranking, en orden: protagonista, co-protagonista.
export const PROTAGONISTAS = {
	"A Certain Scientific Railgun": ["misaka", "touma"], "Akame ga Kill": ["akame"], "Attack on Titan": ["levi", "annie"], "Baki": ["baki"], "Bayonetta": ["bayonetta"], "Berserk": ["guts", "serpico"],
	"Black Butler": ["sebastianmumoremy"], "Black Clover": ["asta", "yuno"], "Bleach": ["ichigo", "rukia"], "Bocchi the Rock!": ["hitorixgotoh"], "Caballeros del Zodiaco": ["seiya", "shiryu"], "Cartoon": ["scoobydoo"],
	"Castlevania": ["somacruz"], "Creepy": ["sirenhead"], "Chainsaw Man": ["denji", "power"], "Chrono Trigger": ["crono"], "Cyberpunk: Edgerunners": ["davidmartinez"], "D.Gray-man": ["lenalee"], "DC": ["batmanmumoremy", "cyborg"],
	"Darkstalkers": ["morrigan"], "Date A Live": ["kurumi"], "Death Note": ["light"], "Demon Slayer": ["tanjiro", "zenitsu"], "Devil May Cry": ["dante", "nero"], "Disney": ["beast"], "Doki Doki Literature Club": ["monika"],
	"Dr. Stone": ["senku", "kohaku"], "Dragon Ball": ["goku", "vegeta"], "Durarara!!": ["shizuo"], "Fairy Tail": ["natsu"], "Fatal Fury": ["terry"], "Fate": ["artoria", "emiyashirou"], "Final Fantasy": ["cloud", "tifa"],
	"Fire Emblem": ["tharja"], "Five Nights at Freddy's": ["springtrap"], "Frieren": ["frieren"], "Fullmetal Alchemist": ["edward-elric", "alphonseelric"], "God of War": ["kratosgow"], "Halo": ["masterchief"],
	"Harry Potter": ["snape"], "Hell's Paradise": ["gabimaru"], "Hellsing": ["alucardjus"], "High School DxD": ["rias"], "Hollow Knight": ["purevessel", "hornet"], "Hunter x Hunter": ["gon", "killua"],
	"Hyperdimension Neptunia": ["neptune", "purpleheart"], "Instant Death": ["yogiri"], "Vinland Saga": ["thorfinn"], "Kengan Ashura": ["ohmatokita"], "Afro Samurai": ["afrosamurai"], "Ranma ½": ["ranma"], "Inuyasha": ["inuyasha"], "Shaman King": ["haoasakura"], "Inazuma Eleven": ["endoumamoru"], "Invincible": ["omniman"], "JoJo's Bizarre Adventure": ["jotaro", "josuke"], "Jujutsu Kaisen": ["itadori", "megumi"],
	"Kagurabachi": ["chihiro"], "Kamen Rider": ["kamenrideragito"], "Kara no Kyoukai": ["ryougi"], "Kill la Kill": ["ryukomatoi"], "Kingdom Hearts": ["sora"], "Kirby": ["galactaknight"], "Law of Ueki": ["ueki"],
	"Limbus Company": ["heathcliff"], "Lycoris Recoil": ["takinainoue"], "Marvel": ["wolverine", "thoriw"], "Mashle": ["mashburnedead", "dotbarrett"], "Matrix": ["neo"], "Medaka Box": ["medaka", "kumagawa"],
	"Mega Man": ["megamanx", "zero"], "Mieruko-chan": ["mikoyotsuya"], "Mob Psycho 100": ["mob"], "MonsterVerse": ["godzilla", "kingkong"], "Mortal Kombat": ["scorpion", "subzero"], "Mushoku Tensei": ["rudeus", "eris"],
	"My Hero Academia": ["midoriya", "bakugo"], "Naruto": ["naruto", "sasuke"], "NieR: Automata": ["2b", "a2"], "Noragami": ["yato"], "One Piece": ["luffy", "zoro"], "One Punch Man": ["saitama", "genos"],
	"Oppenheimer": ["oppenheimer"], "Originales": ["noah", "nadya"], "Overlord": ["ainz", "albedo"], "RWBY": ["rubyrose"], "Rambo": ["rambo"], "Re:Zero": ["beatrice"], "Record of Ragnarok": ["adam", "thor"], "Resident Evil": ["wesker"],
	"Rurouni Kenshin": ["kenshin"], "Saga of Tanya the Evil": ["tanya"], "Senran Kagura": ["asuka", "homurastardust", "yumi"], "Solo Leveling": ["sungjinwoo"], "Sonic": ["sonicblack", "knuckles"], "Street Fighter": ["ryu", "chunli"],
	"Sword Art Online": ["kirito", "alice"], "Tekken": ["jinkazama"], "That Time I Got Reincarnated as a Slime": ["rimuru", "veldorax"], "The Devil Is a Part-Timer!": ["emi"], "The Eminence in Shadow": ["cid-kagenou", "alphax"],
	"The King of Fighters": ["iori", "mai"], "The Legend of Zelda": ["link"], "The Misfit of Demon King Academy": ["anosvoldigoad"], "The Rising of the Shield Hero": ["raphtalia", "fitoriax"],
	"The Seven Deadly Sins": ["meliodas", "escanor"], "ThunderCats": ["leon"], "Tokyo Ghoul": ["kaneki", "ayato-kirishima"], "Touhou": ["reiseninaba"], "Tsukihime": ["tohno"], "Undead Unluck": ["andy"],
	"Under Night In-Birth": ["hyde"], "Undertale": ["sans"], "Vocaloid": ["miku"], "Xenosaga": ["kosmos"], "Yu Yu Hakusho": ["yusuke", "kurama"], "Yu-Gi-Oh!": ["yugi", "kaiba"],
};
const ORDEN = ["S", "1", "2", "3", "4", "5", "6"];
const nivel = (chars, clave, k) => Math.min(...chars.filter((c) => clave(c) === k).map((c) => { const i = ORDEN.indexOf(String(c.tier)); return i < 0 ? 3 : i; }), 9);

// Con 1 o 2 personajes el capitán pelea muchas veces: su regla vale una sola vez por vuelta (5 fechas).
export function cuentaCapitan(plantel, cap, fecha) {
	if (!cap || !plantel.length) return false;
	const toca = (f) => plantel[(f - 1) % plantel.length] === cap;
	for (let f = fecha - ((fecha - 1) % 5); f < fecha; f++) if (toca(f)) return false;
	return toca(fecha);
}

// Entre `claves` (un plantel, o todos los del anime), quién es el capitán.
export function capitanDe(serie, claves, chars, clave) {
	const porTier = (lista) => lista.map((k, i) => [nivel(chars, clave, k), i, k]).sort((a, b) => a[0] - b[0] || a[1] - b[1])[0]?.[2] || null;
	return porTier((PROTAGONISTAS[serie] || []).filter((k) => claves.includes(k))) || porTier(claves);
}
