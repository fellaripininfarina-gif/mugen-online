// MUGEN Online — canal WebRTC entre dos navegadores (1vs1; en 2vs2, uno por invitado).
// Señalización por Realtime Database en rooms/{room}/rtc/{matchId}/{uid}/{sdp|ice}.
// El canal (confiable y ordenado) se expone como window.__mugenNet para el motor
// (engine/src/netplay_js.go), que corre sobre él el netcode original de Ikemen.

const ICE_SERVERS = [
	{ urls: ["stun:stun.l.google.com:19302", "stun:stun1.l.google.com:19302"] },
	{ urls: "stun:stun.cloudflare.com:3478" },
];

export function createNetplay({ db, D, roomId, matchId, myUid, peerUid, isHost, pair = false, log = console.log }) {
	const { ref, set, push, onValue, onChildAdded, remove } = D;
	const base = `rooms/${roomId}/rtc/${matchId}`;
	// 2vs2: el anfitrión abre un canal por invitado, así que cada par usa su propia ruta.
	const mine = pair ? `${base}/${myUid}/p/${peerUid}` : `${base}/${myUid}`;
	const theirs = pair ? `${base}/${peerUid}/p/${myUid}` : `${base}/${peerUid}`;
	const pc = new RTCPeerConnection({ iceServers: ICE_SERVERS });
	const unsubs = [];
	let dc = null, closed = false;
	let queue = [], onData = null, onClose = null;
	const listeners = new Set();
	const emit = (ev, x) => listeners.forEach((f) => f(ev, x));
	const stats = { state: "nuevo", rtt: null };

	const bridge = {
		ready: () => !!dc && dc.readyState === "open",
		send: (u8) => {
			if (!dc || dc.readyState !== "open") return false;
			dc.send(u8);
			return true;
		},
		listen: (d, c) => {
			onData = d; onClose = c;
			for (const u8 of queue) d(u8);
			queue = [];
			if (closed || (dc && dc.readyState === "closed")) c();
		},
	};

	function setupChannel(ch) {
		dc = ch;
		dc.binaryType = "arraybuffer";
		dc.onopen = () => { stats.state = "abierto"; log("netplay: canal abierto"); emit("open"); };
		dc.onmessage = (e) => {
			const u8 = new Uint8Array(e.data);
			if (onData) onData(u8); else queue.push(u8);
		};
		dc.onclose = () => { stats.state = "cerrado"; log("netplay: canal cerrado"); if (onClose) onClose(); emit("close"); };
	}

	pc.onicecandidate = (e) => {
		if (e.candidate) push(ref(db, `${mine}/ice`), JSON.stringify(e.candidate.toJSON())).catch((x) => log("ice push: " + x));
	};
	pc.onconnectionstatechange = () => {
		log("netplay: conexión " + pc.connectionState);
		emit("state", pc.connectionState);
		if (pc.connectionState === "failed") emit("failed");
	};

	// Candidatos ICE del rival
	unsubs.push(onChildAdded(ref(db, `${theirs}/ice`), (s) => {
		try { pc.addIceCandidate(JSON.parse(s.val())).catch(() => {}); } catch { /* ignorar */ }
	}));

	if (isHost) {
		setupChannel(pc.createDataChannel("mugen", { ordered: true }));
		(async () => {
			const offer = await pc.createOffer();
			await pc.setLocalDescription(offer);
			await set(ref(db, `${mine}/sdp`), JSON.stringify(pc.localDescription));
		})().catch((e) => { log("offer: " + e); emit("failed"); });
		unsubs.push(onValue(ref(db, `${theirs}/sdp`), async (s) => {
			if (!s.exists() || pc.currentRemoteDescription) return;
			try { await pc.setRemoteDescription(JSON.parse(s.val())); } catch (e) { log("answer: " + e); }
		}));
	} else {
		pc.ondatachannel = (e) => setupChannel(e.channel);
		unsubs.push(onValue(ref(db, `${theirs}/sdp`), async (s) => {
			if (!s.exists() || pc.currentRemoteDescription) return;
			try {
				await pc.setRemoteDescription(JSON.parse(s.val()));
				const ans = await pc.createAnswer();
				await pc.setLocalDescription(ans);
				await set(ref(db, `${mine}/sdp`), JSON.stringify(pc.localDescription));
			} catch (e) { log("offer recv: " + e); emit("failed"); }
		}));
	}

	const rttTimer = setInterval(async () => {
		try {
			const r = await pc.getStats();
			r.forEach((x) => { if (x.type === "candidate-pair" && x.state === "succeeded" && x.currentRoundTripTime != null) stats.rtt = Math.round(x.currentRoundTripTime * 1000); });
		} catch { /* */ }
	}, 2000);

	return {
		bridge, stats,
		on: (f) => { listeners.add(f); return () => listeners.delete(f); },
		close() {
			if (closed) return;
			closed = true;
			clearInterval(rttTimer);
			unsubs.forEach((u) => u());
			try { dc && dc.close(); } catch { /* */ }
			try { pc.close(); } catch { /* */ }
			if (onClose) onClose();
			remove(ref(db, mine)).catch(() => {});
		},
	};
}
