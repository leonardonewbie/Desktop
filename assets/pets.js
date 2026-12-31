/* ============================================================================
   Karakter desktop (Blue Archive, model GLB) — v1.30
   - Pilih karakter dari panel Widget (katalog di chars.js), maksimal 3 sekaligus.
   - Berjalan bebas di desktop, mata/kepala mengikuti jari atau kursor, balon teks (sapaan, jam, baterai, dll).
   - Tap = bereaksi (kalau Interaksi suara aktif: tap = mulai mendengarkan, lihat voice.js), seret = diangkat, tahan / klik kanan = menu.
   - v1.32: 2-3 karakter saling mendekat, menyapa dengan nama, lalu berdiskusi bergantian lewat balon teks.
   - three.js + GLTFLoader dimuat dari jsDelivr (hanya host itu yang diizinkan), model disimpan di Cache Storage
     supaya berikutnya tidak perlu internet. Kalau 3D gagal dimuat, karakter tetap hadir sebagai avatar bulat.
   ============================================================================ */
(() => {
'use strict';
const THREE_CDN = 'https://cdn.jsdelivr.net/npm/three@0.147.0/';
const MAXP = 3, SIZES = {S: .26, M: .36, L: .48}, SIZE_NAME = {S: 'Kecil', M: 'Sedang', L: 'Besar'};
const P = (id, en) => (TR.en[id] = en, id);                 // daftarkan terjemahan Inggris, kembalikan teks Indonesia
const cl = (v, a, b) => Math.max(a, Math.min(b, v)), rnd = (a, b) => a + Math.random() * (b - a), pick = a => a[Math.floor(Math.random() * a.length)];

/* ---------- kalimat ---------- */
const S = {
  hi: P('Halo, Sensei! Aku {0}.', "Hello, Sensei! I'm {0}."),
  pagi: P('Selamat pagi, Sensei! Semangat hari ini ya!', 'Good morning, Sensei! Do your best today!'),
  siang: P('Selamat siang, Sensei. Jangan lupa makan siang~', "Good afternoon, Sensei. Don't forget lunch~"),
  sore: P('Selamat sore, Sensei. Waktunya rehat sebentar.', 'Good evening, Sensei. Time for a short break.'),
  malam: P('Selamat malam, Sensei. Jangan begadang ya.', "Good night, Sensei. Don't stay up too late."),
  time: P('Sekarang jam {0}.', "It's {0} now."),
  hour: P('Sudah jam {0}, Sensei!', "It's {0} o'clock, Sensei!"),
  date: P('Hari ini {0}.', 'Today is {0}.'),
  bat: P('Baterai {0}%, masih aman.', 'Battery is at {0}%, still fine.'),
  low: P('Baterai tinggal {0}%! Colok charger ya, Sensei!', 'Battery is down to {0}%! Please plug in the charger, Sensei!'),
  chg: P('Yay, lagi mengisi daya ⚡', 'Yay, charging up ⚡'),
  unchg: P('Charger dicabut. Baterai {0}%.', 'Charger unplugged. Battery {0}%.'),
  full: P('Baterai sudah penuh. Cabut charger ya!', 'Battery is full. Unplug the charger!'),
  loading: P('Memuat {0}…', 'Loading {0}…'),
  fail: P('Model belum bisa dimuat. Cek internet, lalu ketuk aku lagi.', "Couldn't load my model. Check the internet, then tap me again."),
  tap: [P('Ya, Sensei?', 'Yes, Sensei?'), P('Ada yang bisa kubantu?', 'Anything I can help with?'), P('Hehe, geli~', 'Hehe, that tickles~'), P('Sensei, jangan iseng dong!', "Sensei, don't tease me!"), P("Aku di sini kok.", "I'm right here.")],
  chat: [P('Sensei, kerja bagus hari ini!', 'Good work today, Sensei!'), P('Hmm… enaknya makan apa ya?', 'Hmm… what should we eat?'), P('Jangan lupa minum air putih, Sensei.', "Don't forget to drink water, Sensei."),
    P('Aku jagain desktop-nya ya!', "I'll keep watch over the desktop!"), P('Sensei, istirahat dulu sebentar yuk.', "Sensei, let's take a short break.")],
  near: [P('Hm? Mau apa, Sensei?', 'Hm? What is it, Sensei?'), P('Aku lihat kok~', "I'm watching~")],
  pickup: [P('Eh? Aku diangkat!', "Eh? I'm being lifted!"), P('Turunkan aku~', 'Put me down~'), P('Waaah!', 'Waaah!')],
  drop: [P('Fiuh, mendarat dengan selamat.', 'Phew, landed safely.'), P('Hup!', 'Hup!')],
  wake: [P('Eh! Aku nggak tidur kok!', "Eh! I wasn't sleeping!"), P('Hoaam… ya, Sensei?', 'Yaaawn… yes, Sensei?')],
  zzz: P('Zzz…', 'Zzz…'), max: P('Maksimal {0} karakter di desktop', 'At most {0} characters on the desktop'), added: P('{0} ditambahkan ke desktop', '{0} added to the desktop'),
  come: P('Aku ke sana ya~', "I'm coming~")
};
for (const [id, en] of [['Pilih karakter…', 'Choose character…'], ['Karakter Blue Archive', 'Blue Archive characters'], ['Pilih karakter untuk menemani di desktop', 'Pick a character to keep you company on the desktop'],
  ['Ganti karakter…', 'Change character…'], ['Ukuran: {0}', 'Size: {0}'], ['Kecil', 'Small'], ['Sedang', 'Medium'], ['Besar', 'Large'], ['Diam di tempat', 'Stay here'], ['Biarkan berkeliaran', 'Let it roam'],
  ['Putar arah hadap', 'Flip facing'], ['Tanya jam', 'Ask the time'], ['Ajak ngobrol', 'Start a chat'], ['Karakter saling mengobrol', 'Characters chat with each other'], ['Ajak mengobrol sekarang', 'Start a chat now'], ['Tanya baterai', 'Ask the battery'], ['Info model', 'Model info'], ['Muat ulang model', 'Reload model'], ['Hapus karakter', 'Remove character'],
  ['Pilih karakter', 'Choose character'], ['Cari nama karakter…', 'Search character name…'], ['Acak', 'Random'], ['Belum ada karakter di desktop', 'No characters on the desktop yet'],
  ['{0} model · {1} karakter. Model diunduh sekali lalu disimpan untuk offline.', '{0} models · {1} characters. Each model downloads once, then is kept for offline use.'], ['Tidak ditemukan', 'Not found']]) TR.en[id] = en;

/* ---------- penyimpanan & status ---------- */
let cfgs = store.get('pets', []).filter(c => c && c.url), pets = [], raf = 0, last = 0, GL = null, libs = null;
const save = () => store.set('pets', cfgs.map(c => ({id: c.id, name: c.name, url: c.url, size: c.size, flip: c.flip, stay: c.stay, x: c.x, y: c.y})));
const D = {w: 800, h: 360};
const ptr = {x: -1, y: -1, t: 0};
const deskSize = () => { const d = $('#desk'); D.w = d.clientWidth; D.h = d.clientHeight; };
const bandY = () => [D.h * .58, D.h - 6];
const U = () => Math.min(D.w, D.h);      // sisi pendek layar: ukuran karakter sama di landscape dan portrait (D.h di portrait sangat besar)
const hOf = p => p.perch ? SIZES[p.cfg.size || 'M'] * U() * .85 : SIZES[p.cfg.size || 'M'] * U() * (.82 + .18 * cl((p.y - D.h * .5) / (D.h * .5), 0, 1));   // makin ke atas makin kecil
const track = e => { ptr.x = e.clientX; ptr.y = e.clientY; ptr.t = performance.now(); };
document.addEventListener('pointermove', track, true); document.addEventListener('pointerdown', track, true);

/* ---------- three.js ---------- */
function loadLibs() {
  if (libs) return libs;
  const js = u => new Promise((ok, no) => { const s = document.createElement('script'); s.src = u; s.onload = ok; s.onerror = () => no(new Error('gagal memuat ' + u.split('/').pop())); document.head.append(s); });
  libs = js(THREE_CDN + 'build/three.min.js').then(() => js(THREE_CDN + 'examples/js/loaders/GLTFLoader.js')).then(initGL).catch(e => { libs = null; throw e; });
  return libs;
}
function initGL() {
  const canvas = $('#petgl'), renderer = new THREE.WebGLRenderer({canvas, alpha: true, antialias: true, premultipliedAlpha: true});
  renderer.outputEncoding = THREE.sRGBEncoding; renderer.setClearColor(0x000000, 0);
  const scene = new THREE.Scene(), camera = new THREE.OrthographicCamera(0, 1, 1, 0, -3000, 3000);
  scene.add(new THREE.HemisphereLight(0xffffff, 0xc4cfe0, .95));
  const dl = new THREE.DirectionalLight(0xffffff, .85); dl.position.set(-300, 600, 900); scene.add(dl);
  GL = {renderer, scene, camera, canvas, count: 0,
    qp: new THREE.Quaternion(), qw: new THREE.Quaternion(), qd: new THREE.Quaternion(), eu: new THREE.Euler(0, 0, 0, 'YXZ'),
    render() { if (GL.count) renderer.render(scene, camera); },
    resize() { deskSize(); renderer.setPixelRatio(Math.min(devicePixelRatio || 1, 1.5)); renderer.setSize(D.w, D.h, false); camera.right = D.w; camera.top = D.h; camera.updateProjectionMatrix(); }};
  GL.resize(); return GL;
}
async function fetchBuf(url, prog) {
  let c = null;
  try { c = await caches.open('ba-glb-v1'); const hit = await c.match(url); if (hit) return await hit.arrayBuffer(); } catch (e) {}
  const r = await fetch(url, {mode: 'cors'}); if (!r.ok) throw new Error('HTTP ' + r.status);
  let buf;
  if (r.body && r.body.getReader) {
    const len = +r.headers.get('content-length') || 0, rd = r.body.getReader(), parts = []; let got = 0;
    for (;;) { const {done, value} = await rd.read(); if (done) break; parts.push(value); got += value.length; prog && prog(got, len); }
    const all = new Uint8Array(got); let o = 0; for (const v of parts) { all.set(v, o); o += v.length; } buf = all.buffer;
  } else buf = await r.arrayBuffer();
  try { c && await c.put(url, new Response(buf.slice(0), {headers: {'content-type': 'model/gltf-binary'}})); } catch (e) {}
  return buf;
}

/* tulang kepala / leher / mata dicari lewat nama; arah lihat dihitung di ruang dunia sehingga tidak bergantung pada sumbu tulang */
function findBones(root) {
  const all = []; root.traverse(o => all.push(o));
  const nm = o => (o.name || '').toLowerCase().replace(/[\s_.:\-]+/g, '');
  const best = (re, bad, boneOnly) => all.filter(o => o !== root && !o.isMesh && (!boneOnly || o.isBone) && re.test(nm(o)) && !bad.test(nm(o))).sort((a, b) => nm(a).length - nm(b).length);
  const head = best(/head/, /top|end|nub|ik|hair|ear|halo|ribbon|attach|face|accessor|hat|horn|tail|helmet|mask/, false)[0] || null;
  const neck = best(/neck/, /ik|end|nub|top/, false)[0] || null;
  const eyes = best(/eye/, /brow|lid|lash|ik|shadow|highlight|glass|mask|top|end/, true).slice(0, 2);
  for (const b of [head, neck, ...eyes]) if (b) b.userData.rq = b.quaternion.clone();
  return {head, neck, eyes};
}
function view3D(p, gltf) {
  const model = gltf.scene, pivot = new THREE.Group(), inner = new THREE.Group(); inner.add(model); pivot.add(inner);
  let meshes = 0, tris = 0, bones = 0;
  model.traverse(o => {
    if (o.isBone) bones++;
    if (o.isMesh) {
      meshes++; o.frustumCulled = false; if (o.geometry) tris += (o.geometry.index ? o.geometry.index.count : o.geometry.attributes.position.count) / 3;
      for (const m of [].concat(o.material)) if (m) { if (m.metalness > .5) m.metalness = .1; if (m.roughness !== undefined) m.roughness = Math.max(m.roughness, .7); }
    }
  });
  pivot.updateMatrixWorld(true);
  const box = new THREE.Box3().setFromObject(model), size = box.getSize(new THREE.Vector3()), ctr = box.getCenter(new THREE.Vector3()), k = 1 / (size.y || 1);
  model.scale.multiplyScalar(k); model.position.set(-ctr.x * k, -box.min.y * k, -ctr.z * k);     // tinggi 1, kaki di y=0
  const b = findBones(model), clips = gltf.animations || [], mixer = clips.length ? new THREE.AnimationMixer(model) : null;
  const find = re => clips.find(a => re.test(a.name || '')), act = {};
  if (mixer) { const m = {idle: find(/idle|stand|wait|breath|normal|ready|stay/i), walk: find(/walk|run|move|dash/i), wave: find(/wave|greet|hello|emote|joy|happy|cheer|talk/i)};
    for (const key in m) if (m[key]) act[key] = mixer.clipAction(m[key]); }
  let cur = null;
  const side = (re) => { const l = []; model.traverse(o => { const n = (o.name || '').toLowerCase().replace(/[\s_.:\-]+/g, ''); if (o.isBone && re.test(n) && !/twist|finger|end|nub|ik/.test(n)) l.push([n.length, o]); });
    const v = o => o.getWorldPosition(new THREE.Vector3()).x; pivot.updateMatrixWorld(true);
    const s = l.sort((a, c) => a[0] - c[0]).map(a => a[1]), L = s.find(o => v(o) > .01), R = s.find(o => v(o) < -.01); return [L, R]; };
  const limb = {thigh: side(/thigh|upleg|upperleg/), calf: side(/calf|shin|lowerleg/), arm: side(/upperarm|uparm/), fore: side(/forearm|lowerarm/), hand: side(/hand/)};
  const posed = new Set(), v1 = new THREE.Vector3(), v2 = new THREE.Vector3(), aq = new THREE.Quaternion(), iq = new THREE.Quaternion();
  let pw = 0, sw = 0, cur12 = null; const ident = new THREE.Quaternion();
  const aim = (bn, child, x, y, z, wt = 1) => {          // arahkan ruas tulang ke (x,y,z) ruang karakter, apa pun sumbu tulangnya
    if (!bn || !child || wt < .01) return;
    bn.userData.rq = bn.quaternion.clone(); posed.add(bn);
    bn.getWorldPosition(v1); child.getWorldPosition(v2); v2.sub(v1).normalize(); inner.getWorldQuaternion(iq);
    aq.setFromUnitVectors(v2, v1.set(x, y, z).normalize().applyQuaternion(iq));
    aq.slerp(ident, 1 - wt);
    bn.getWorldQuaternion(GL.qw).premultiply(aq); bn.parent.getWorldQuaternion(GL.qp);
    bn.quaternion.copy(GL.qp.invert().multiply(GL.qw)); bn.userData.set = bn.quaternion.clone(); bn.updateMatrixWorld(true);
  };
  const POSE = {cheer: [.7, .8, 0, .3, 1, 0], up: [1, .3, 0, .6, .8, .2], shy: [.3, -.8, .4, -.5, .7, .6], hips: [.8, -.6, 0, -.9, -.4, .2], think: [.3, -1, .2, -.2, -1, 0, -.4, .7, .7],
    cry: [.2, -.6, .6, -.5, 1, .4], dance: [1, 0, 0, .3, 1, .2], stretch: [.3, 1, 0, -.1, 1, 0], sit: [.45, -.8, .2, .1, -.8, .5]};
  const pose = o => {
    const P0 = POSE[o.pose], wig = Math.sin(o.t * 5) * .22, k = 1 - Math.exp(-o.dt * 7);
    pivot.updateMatrixWorld(true);
    pw += ((P0 ? 1 : 0) - pw) * k; sw += ((o.pose === 'sit' ? 1 : 0) - sw) * k;
    if (P0) {
      const L = P0.slice(0, 6), want = [...L, ...(P0.length > 6 ? [...P0.slice(0, 3), ...P0.slice(6)] : L)];
      if (o.pose === 'dance' || o.pose === 'cheer') { want[1] += wig; want[4] += wig; want[7] -= wig; want[10] -= wig; }
      cur12 = cur12 && pw > .05 ? cur12.map((v, i) => v + (want[i] - v) * k) : want;
    }
    if (cur12) [0, 1].forEach(i => { const sx = i ? -1 : 1, a = cur12.slice(i * 6, i * 6 + 6);
      aim(limb.arm[i], limb.fore[i], a[0] * sx, a[1], a[2], pw); aim(limb.fore[i], limb.hand[i], a[3] * sx, a[4], a[5], pw); });
    [0, 1].forEach(i => { const sx = i ? -1 : 1, leg = Math.sin(o.t * 2.5 + i * Math.PI) * .22, c = limb.calf[i];
      aim(limb.thigh[i], c, .15 * sx, -.25, 1, sw); if (c && c.children[0]) aim(c, c.children[0], 0, -1, .2 + leg, sw); });
  };
  const rel = (bn) => bn ? bn.getWorldPosition(v1).y - pivot.position.y : null;
  GL.scene.add(pivot); GL.count++; GL.canvas.style.display = 'block';
  const look = (bn, yaw, pitch) => {
    if (!bn || !bn.parent) return;
    const u = bn.userData; if (u.set && bn.quaternion.equals(u.set)) bn.quaternion.copy(u.rq);      // buang koreksi frame sebelumnya
    bn.updateWorldMatrix(true, false); bn.parent.getWorldQuaternion(GL.qp); bn.getWorldQuaternion(GL.qw);
    GL.eu.set(pitch, yaw, 0); GL.qd.setFromEuler(GL.eu); GL.qw.premultiply(GL.qd);
    bn.quaternion.copy(GL.qp.invert().multiply(GL.qw)); u.set = bn.quaternion.clone(); bn.updateMatrixWorld(true);
  };
  const info = {meshes, bones, tris: Math.round(tris), clips: clips.map(a => a.name || '(tanpa nama)'), head: b.head && b.head.name, neck: b.neck && b.neck.name, eyes: b.eyes.map(e => e.name), mixer: !!mixer};
  const view = {kind: '3d', info, head: null,
    update(o, dt) {
      for (const bn of posed) if (bn.quaternion.equals(bn.userData.set)) bn.quaternion.copy(bn.userData.rq);
      posed.clear();
      pivot.position.set(o.x, D.h - o.y + o.lift, o.depth); pivot.scale.setScalar(o.h);
      inner.rotation.set(o.lean, o.face, o.tilt); inner.scale.y = 1 + .012 * Math.sin(o.t * 2.2);
      if (mixer) {
        const want = o.walk ? act.walk : (o.wave && act.wave) || act.idle;
        if (want !== cur) { if (cur) cur.fadeOut(.4); if (want) want.reset().fadeIn(.4).play(); cur = want || null; }
        mixer.update(dt);
      }
      pose(o);
      pivot.updateMatrixWorld(true);
      const hip = rel(limb.thigh[0]);
      if (o.pose === 'sit' && hip !== null) view.hipK = hip / o.h;
      view.head = b.head ? [b.head.getWorldPosition(v1).x, D.h - v1.y] : null;
      const w = o.lookW;
      if (b.head || b.neck || b.eyes.length) {
        if (b.neck) look(b.neck, o.gy * .3 * w, o.gp * .3 * w);
        if (b.head) look(b.head, o.gy * (b.neck ? .55 : .85) * w, o.gp * (b.neck ? .45 : .6) * w);
        for (const e of b.eyes) look(e, o.gy * .4, o.gp * .4);
      } else { inner.rotation.y += o.gy * .22 * w; inner.rotation.x += o.gp * .08 * w; }        // tanpa tulang kepala: badan sedikit menoleh
    },
    dispose() {
      GL.scene.remove(pivot); GL.count--; if (!GL.count) GL.canvas.style.display = 'none';
      pivot.traverse(o => { if (o.geometry) o.geometry.dispose(); for (const m of [].concat(o.material || [])) { for (const key in m) if (m[key] && m[key].isTexture) m[key].dispose(); m.dispose(); } });
      if (mixer) mixer.stopAllAction();
    }};
  return view;
}
/* cadangan kalau 3D belum bisa dimuat: avatar bulat dengan mata yang tetap mengikuti jari */
function viewAvatar(p) {
  const pl = el('i', 'pu'), pr = el('i', 'pu'), n = el('div', 'petav', el('div', 'pe', pl), el('div', 'pe', pr), el('b', '', raw((p.cfg.name || '?')[0])));
  p.hit.append(n);
  return {kind: 'avatar', info: {},
    update(o) {
      n.style.transform = 'rotate(' + o.tilt + 'rad) scaleX(' + (1 + .02 * Math.sin(o.t * 2.2)) + ')';
      const tx = (o.gy * 2.4).toFixed(1) + 'px', ty = (o.gp * 2.4).toFixed(1) + 'px'; pl.style.transform = pr.style.transform = 'translate(' + tx + ',' + ty + ')';
    },
    dispose() { n.remove(); }};
}

/* ---------- karakter ---------- */
function mk(cfg) {
  deskSize(); const now = performance.now(), band = bandY();
  const p = {cfg, st: 'idle', t: rnd(.5, 2), x: cfg.x ?? rnd(D.w * .2, D.w * .8), y: cfg.y ?? rnd(band[0], band[1]), tx: 0, ty: 0, face: 0, fdes: 0, gy: 0, gp: 0, wgy: 0, wgp: 0, wgT: 0,
    phase: 0, jump: 0, vj: 0, q: [], bubUntil: 0, bubPrio: 0, nextTalk: now + rnd(20000, 45000), lastAct: now, taps: 0, tapT: 0, tapN: 0, wave: 0, hang: 0, view: null, dead: false, loading: false, T: 0};
  p.hit = el('div', 'pethit'); p.bub = el('div', 'petbub'); $('#pets').append(p.hit, p.bub);
  p.view = viewAvatar(p); p.hit.classList.add('wait');
  bindHit(p); pets.push(p); loadModel(p); start();
  return p;
}
async function loadModel(p) {
  if (p.loading || p.dead) return; p.loading = true; p.err = ''; p.hit.classList.add('wait');
  const name = p.cfg.name;
  try {
    say(p, tf(S.loading, name), 120000, 0);
    await loadLibs();
    const buf = await fetchBuf(p.cfg.url, (got, len) => { if (p.bubPrio === 0) { p.bub.textContent = tf(S.loading, name) + ' ' + (len ? Math.round(got / len * 100) + '%' : (got / 1048576).toFixed(1) + ' MB'); p.bw = 0; } });
    const gltf = await new Promise((ok, no) => new THREE.GLTFLoader().parse(buf, '', ok, no));
    if (p.dead) return;
    const v = view3D(p, gltf); if (p.view) p.view.dispose(); p.view = v; p.hit.classList.remove('wait');
    p.bubUntil = 0; hideBub(p);
    greet(p);
  } catch (e) {
    p.err = (e && e.message) || String(e); p.hit.classList.remove('wait');
    if (!p.dead) say(p, tf(S.fail), 6000, 2);
  } finally { p.loading = false; }
}
function dispose(p) {
  if (p.talk) endChat(); if (window.Voice) Voice.gone(p);
  p.dead = true; if (p.view) p.view.dispose(); p.hit.remove(); p.bub.remove(); pets.splice(pets.indexOf(p), 1);
  if (!pets.length) stop();
}
function addPet(m, replaceId) {
  const [name, , file] = m, url = BA_BASE + file;
  if (replaceId) {
    const p = pets.find(q => q.cfg.id === replaceId); if (!p) return;
    p.cfg.name = name; p.cfg.url = url; if (p.view) p.view.dispose(); p.view = viewAvatar(p); p.hit.classList.add('wait'); save(); loadModel(p); return;
  }
  if (pets.length >= MAXP) return toast(tf(S.max, MAXP));
  const cfg = {id: Date.now().toString(36) + Math.random().toString(36).slice(2, 4), name, url, size: 'M', flip: false, stay: false};
  cfgs.push(cfg); save(); mk(cfg); toast(tf(S.added, name));
}
function removePet(p) { cfgs = cfgs.filter(c => c !== p.cfg); dispose(p); save(); }

/* ---------- ekspresi, teks balon, duduk/gantung di ikon (v1.88) ---------- */
const E = { // ekspresi: [simbol, pose, rona, kalimat]
  senang: ['✨','cheer',1,'Yeay, hari ini seru!|Hatiku lagi cerah, Sensei~|Lihat Sensei saja aku sudah senang.|Hore! Semuanya lancar!|Ayo kita bersenang-senang!|Senyum dulu dong, Sensei!|Aku lagi semangat penuh!|Ehehe, rasanya enak banget.'],
  cinta: ['💕','shy',1,'Sensei baik banget, deh.|Aku betah di sini~|Makasih sudah mengajakku.|Sensei jangan sakit, ya.|Kalau capek, sandaran dulu.|Aku dukung Sensei selalu!'],
  malu: ['💗','shy',1,'J-jangan lihat terus…|Aduh, aku jadi malu.|Sensei bikin aku salah tingkah!|Itu… bukan apa-apa kok!|Pipiku panas, nih.|Pura-pura nggak lihat, ya!'],
  marah: ['💢','hips',0,'Hmph! Aku ngambek.|Sensei, sudah dibilang istirahat!|Jangan diketuk terus, ih!|Awas ya, kucatat loh.|Aku nggak marah. Sedikit saja.'],
  kaget: ['❗','up',0,'Eh?! Apa itu?!|Wah, kaget aku!|Barusan ada yang bergerak!|Loh, kok tiba-tiba?|Jantungku hampir copot!'],
  bingung: ['❓','think',0,'Hmm… ikon tadi di mana, ya?|Sensei lagi cari apa?|Aku lupa mau bilang apa.|Kalau dipikir-pikir… aneh juga.|Ini tombol buat apa, ya?|Kenapa kalau lapar susah mikir?'],
  sedih: ['💧','cry',0,'Sensei sibuk terus, ya…|Aku agak kesepian, nih.|Jangan lupakan aku, ya.|Hiks, camilanku habis.|Temani aku sebentar saja.'],
  gugup: ['💦','shy',0,'A-aku bisa, kok!|Semoga nggak jatuh…|Tinggi juga, ternyata.|Pelan-pelan, pelan-pelan…|Jangan digoyang ikonnya!'],
  ide: ['💡','think',0,'Aha! Aku punya ide!|Sensei, rapikan ikonnya yuk.|Coba istirahatkan mata 20 detik.|Simpan pekerjaanmu dulu, Sensei.|Regangkan bahu sebentar, yuk!'],
  nyanyi: ['🎵','dance',1,'La la la~|Nanana~ desktop yang damai~|Ayo goyang sedikit!|Lagu ini nempel di kepalaku.|Sensei mau dengar aku nyanyi?'],
  lapar: ['🍙','think',0,'Perutku bunyi…|Onigiri enak kali, ya.|Sensei sudah makan belum?|Aku mau puding!|Camilan dulu, baru kerja.'],
  ngantuk: ['💤','stretch',0,'Hoaaam…|Mataku berat, nih.|Lima menit lagi saja…|Bantal mana bantal…|Sensei juga ngantuk, kan?'],
  bangga: ['🌟','hips',0,'Lihat, aku hebat kan?|Serahkan padaku!|Penjaga desktop siap bertugas!|Puji aku dong, Sensei.|Tidak ada yang lolos dariku!']
};
for (const k in E) E[k][3] = E[k][3].split('|');
const PT = {sit: ['Nyaman juga duduk di sini.|Aku pinjam ikonnya sebentar, ya.|Dari sini kelihatan semua!|Kakiku goyang-goyang~|Ini kursi favoritku.', 'senang']};
function feel(p, k, text, ms = 3600, prio = 1) {
  say(p, t(text || pick(E[k][3])), ms, prio);
}
const perchH = p => SIZES[p.cfg.size || 'M'] * U() * .85;
const iconOf = pkg => [...document.querySelectorAll('#icons .ico[data-pkg]')].find(n => n.dataset.pkg === pkg);
// kotak ruang yang dibutuhkan; null kalau ikon hilang atau ruangnya terisi
function room(p, pkg, mode) {
  const n = iconOf(pkg); if (!n || n.classList.contains('dragging')) return null;
  const d = $('#desk').getBoundingClientRect(), r = n.getBoundingClientRect(), h = perchH(p), w = h * .5;
  const cx = r.left + r.width / 2 - d.left, edge = (mode === 'sit' ? r.top : r.bottom) - d.top;
  const b = {x1: cx - w / 2, x2: cx + w / 2, y1: mode === 'sit' ? edge - h * .75 : edge + 1, y2: mode === 'sit' ? edge - 1 : edge + h, cx, edge, pkg, mode};
  if (!r.width || b.x1 < 0 || b.x2 > D.w || b.y1 < 0 || b.y2 > D.h) return null;
  const hit = (a, c) => a.x1 < c.x2 - 2 && a.x2 > c.x1 + 2 && a.y1 < c.y2 - 2 && a.y2 > c.y1 + 2;
  for (const o of document.querySelectorAll('#icons .ico, #dw > *, #windows > *')) {
    const q = o.getBoundingClientRect(); if (o === n || !q.width || !q.height) continue;
    if (hit(b, {x1: q.left - d.left, x2: q.right - d.left, y1: q.top - d.top, y2: q.bottom - d.top})) return null;
  }
  return pets.some(q => q !== p && q.perch && hit(b, q.perch)) ? null : b;
}
function tryPerch(p, mode) {
  const spots = [...document.querySelectorAll('#icons .ico[data-pkg]')].map(n => room(p, n.dataset.pkg, mode)).filter(Boolean);
  if (!spots.length) return false;
  p.perch = pick(spots); p.st = 'hop'; p.hop = 0; p.from = {x: p.x, y: p.y}; p.wave = 0; return true;
}
const anchor = p => p.perch.edge + perchH(p) * (p.view.hipK ?? .05);

/* ---------- balon teks ---------- */
function say(p, text, ms = 4200, prio = 1) {
  const now = performance.now();
  if (p.bubUntil > now && prio <= p.bubPrio) { if (prio > 0 && p.q.length < 2) p.q.push([text, ms, prio]); return; }
  if (prio >= 2 && window.sfx) sfx('pet');      // hanya pesan penting, bukan celotehan biasa
  p.bub.textContent = text; p.bub.classList.add('on'); p.bubUntil = now + ms; p.bubPrio = prio; p.bw = 0;
}
function hideBub(p) { p.bub.classList.remove('on'); p.bubPrio = 0; }
const timeOfDay = () => { const h = new Date().getHours(); return h < 11 ? S.pagi : h < 15 ? S.siang : h < 18 ? S.sore : S.malam; };
const batLine = () => stat.battery === undefined ? tf(S.chat[0]) : stat.battery <= 20 && !stat.charging ? tf(S.low, stat.battery) : stat.charging ? tf(S.chg) + ' (' + stat.battery + '%)' : tf(S.bat, stat.battery);
const timeLine = () => tf(S.time, fmtTime(new Date()));
const dateLine = () => tf(S.date, new Date().toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long'}));
function greet(p) { say(p, tf(S.hi, p.cfg.name), 3000, 1); say(p, tf(timeOfDay()), 4200, 1); }
function chatter(p) {
  const r = Math.random();
  if (r > .55) return feel(p, pick(Object.keys(E).filter(k => k !== 'gugup' && k !== 'marah')));
  say(p, r < .3 ? timeLine() : r < .5 ? batLine() : r < .6 ? dateLine() : r < .7 ? tf(timeOfDay()) : tf(pick(S.chat)), 4200, 1);
}
function announce(text, prio = 2) { const p = pick(pets.filter(q => q.st !== 'sleep')) || pets[0]; if (p) say(p, text, 5200, prio); }

/* pantau baterai & jam */
let lastB = null, lastC = null, lastH = new Date().getHours();
setInterval(() => {
  if (!pets.length) return;
  const b = stat.battery, c = !!stat.charging;
  if (b !== undefined) {
    if (lastC !== null && c !== lastC) announce(c ? tf(S.chg) : tf(S.unchg, b));
    if (!c && lastB !== null) for (const th of [20, 10, 5]) if (lastB > th && b <= th) announce(tf(S.low, b), 3);
    if (c && b >= 100 && lastB !== null && lastB < 100) announce(tf(S.full));
    lastB = b; lastC = c;
  }
  const h = new Date().getHours(); if (h !== lastH) { lastH = h; announce(tf(S.hour, h)); }
}, 3000);

/* ---------- percakapan antar karakter (v1.32) ---------- */
const baseName = cfg => { const m = (window.BA_MODELS || []).find(x => BA_BASE + x[2] === cfg.url); return m ? m[1] : String(cfg.name || '').replace(/\s*\(.*$/, '').trim(); };
const callName = p => { const b = baseName(p.cfg); return pets.some(q => q !== p && !q.dead && baseName(q.cfg) === b) ? p.cfg.name : b; };   // nama sama? pakai nama lengkap supaya tidak tertukar
const C = {
  open: [P('Halo, {b}!', 'Hello, {b}!'), P('Hai {b}, lagi apa?', 'Hi {b}, what are you up to?'), P('Oh, {b}! Kamu di sini juga~', 'Oh, {b}! You are here too~'), P('Selamat datang di desktop, {b}!', 'Welcome to the desktop, {b}!')],
  repl: [P('Hai, {a}!', 'Hi, {a}!'), P('Halo {a}! Aku lagi santai.', "Hello {a}! I'm just relaxing."), P('Eh, {a}! Kabarmu baik?', 'Oh, {a}! How have you been?'), P('Oh, {a}! Senang bertemu kamu.', 'Oh, {a}! Nice to see you.')],
  tod: [P('Selamat pagi, {b}!', 'Good morning, {b}!'), P('Selamat siang, {b}!', 'Good afternoon, {b}!'), P('Selamat sore, {b}!', 'Good evening, {b}!'), P('Selamat malam, {b}!', 'Good night, {b}!')],
  two: [
    [[0, P('Sudah jam {t} ya, {b}. Cepat sekali.', "It's already {t}, {b}. Time flies.")], [1, P('Iya, {a}. Waktu terasa cepat kalau ditemani Sensei.', 'Yes, {a}. Time flies when Sensei is around.')], [0, P('Hehe, benar. Sensei jangan lupa istirahat ya.', "Hehe, true. Sensei shouldn't forget to rest.")], [1, P('Setuju! Kita jagain bareng, {a}.', "Agreed! Let's look after Sensei together, {a}.")]],
    [[0, P('{b}, menurutmu enaknya makan apa hari ini?', '{b}, what do you think we should eat today?')], [1, P('Hmm… aku pilih yang manis-manis, {a}.', "Hmm… I'd go for something sweet, {a}.")], [0, P('Wah, boleh juga! Nanti kita ajak Sensei.', "Oh, nice! Let's invite Sensei later.")], [1, P('Ide bagus. Tapi Sensei yang traktir ya~', 'Good idea. But Sensei is treating us~')]],
    [[0, P('Desktop hari ini aman ya, {b}.', 'The desktop is safe today, {b}.')], [1, P('Aman terkendali, {a}. Aku patroli di sisi kiri.', "All under control, {a}. I'll patrol the left side.")], [0, P('Kalau begitu aku jaga sisi kanan.', "Then I'll guard the right side.")], [1, P('Siap! Kerja sama kita bagus, {a}.', "Roger! We make a good team, {a}.")]],
    [[0, P('Hoaam… {b}, kamu ngantuk nggak?', 'Yaaawn… {b}, are you sleepy?')], [1, P('Sedikit, {a}. Tapi aku tahan demi Sensei.', "A little, {a}. But I'll hold on for Sensei.")], [0, P('Kalau begitu kita saling jaga biar nggak ketiduran.', "Then let's keep each other awake.")], [1, P('Deal!', 'Deal!')]],
    [[0, P('Menurutmu Sensei lagi sibuk apa, {b}?', 'What do you think Sensei is busy with, {b}?')], [1, P('Mungkin lagi bikin aplikasi, {a}. Lihat saja banyak ikon di desktop.', "Probably building an app, {a}. Look at all those icons.")], [0, P('Hebat ya Sensei. Kita doakan lancar.', "Sensei is amazing. Let's wish for smooth progress.")], [1, P('Pasti lancar! Semangat, Sensei!', 'It will go well! Do your best, Sensei!')]],
    [[0, P('{b}, mau ikut istirahat sebentar?', '{b}, want to take a short break together?')], [1, P('Boleh, {a}. Sambil lihat desktop dari sini.', "Sure, {a}. We can watch the desktop from here.")], [0, P('Nyaman ya suasananya.', 'The atmosphere is nice.')], [1, P('Iya… tenang sekali.', 'Yes… so peaceful.')]],
    [[0, P('{b}, tadi Sensei mengetuk aku loh.', '{b}, Sensei tapped me earlier.')], [1, P('Aku juga diketuk, {a}! Geli~', 'I got tapped too, {a}! It tickles~')], [0, P('Hihi, Sensei memang suka iseng.', 'Hehe, Sensei likes to tease.')], [1, P('Tapi kita senang, kan?', "But we like it, right?")], [0, P('Tentu!', 'Of course!')]],
    [[0, P('Baterai Sensei tinggal {bat}%, {b}.', "Sensei's battery is at {bat}%, {b}."), 'bat'], [1, P('Semoga Sensei ingat colok charger, {a}.', 'I hope Sensei remembers to plug in the charger, {a}.')], [0, P('Kalau lupa, kita ingatkan lewat balon teks.', "If not, we'll remind Sensei with a speech bubble.")], [1, P('Setuju, {a}!', 'Agreed, {a}!')]]
  ],
  three: [
    [[0, P('{b}, {c}, lagi pada ngapain?', '{b}, {c}, what are you two up to?')], [1, P('Aku lagi lihat-lihat desktop, {a}.', "I'm just looking around the desktop, {a}.")], [2, P('Aku ikut ya, boleh?', 'Mind if I join?')], [0, P('Boleh dong! Makin ramai makin seru.', 'Of course! The more the merrier.')], [1, P('Kita jadi tim desktop, nih.', "We're the desktop team now.")], [2, P('Setuju!', 'Agreed!')]],
    [[0, P('Kita bertiga kompak ya: {a}, {b}, dan {c}.', "We make a great trio: {a}, {b}, and {c}.")], [1, P('Hehe, iya! Sensei pasti senang.', 'Hehe, yes! Sensei must be happy.')], [2, P('Ayo kasih semangat bareng-bareng!', "Let's cheer Sensei on together!")], [0, P('Satu, dua… semangat, Sensei!', 'One, two… do your best, Sensei!')], [1, P('Semangat!', 'Do your best!')], [2, P('Semangat!', 'Do your best!')]],
    [[0, P('{b}, menurutmu {c} orangnya bagaimana?', '{b}, what do you think of {c}?')], [1, P('{c} baik dan bisa diandalkan.', '{c} is kind and reliable.')], [2, P('Eh, kok aku dibahas? Makasih ya, {b}!', "Eh, why am I being talked about? Thanks, {b}!")], [0, P('Hehe, ketahuan deh.', 'Hehe, caught us.')]]
  ]
};
let convo = null, autoAt = 0;
const fill = (s, m, extra) => s.replace(/\{(a|b|c|t|bat)\}/g, (x, k) => k === 'a' ? callName(m[0]) : k === 'b' ? callName(m[1]) : k === 'c' ? (m[2] ? callName(m[2]) : callName(m[1])) : k === 't' ? fmtTime(new Date()) : String(stat.battery ?? '?'));
function sayNow(p, text, ms = 4200, prio = 2) { p.bubUntil = 0; hideBub(p); p.q.length = 0; say(p, text, ms, prio); }
function perk(p) { if (p.st === 'idle' || p.st === 'react') { p.st = 'react'; p.t = .9; p.vj = 200; p.jump = 1; } }
function startChat(list, o = {}) {
  list = list.filter((p, i) => p && !p.dead && list.indexOf(p) === i).slice(0, 3);
  if (list.length < 2) return false;
  if (convo) endChat();
  const now = performance.now();
  for (const p of list) { if (p.st === 'sleep') { p.st = 'idle'; p.bubUntil = 0; hideBub(p); } if (p.st === 'drag' || p.st === 'fall' || p.st === 'walk' || p.st === 'react' || p.st === 'wave') { p.st = 'idle'; p.wave = 0; } }
  const c = convo = {m: list, q: [], i: 0, next: 0, ph: 'go', t0: now};
  const hour = new Date().getHours(), tod = hour < 11 ? 0 : hour < 15 ? 1 : hour < 18 ? 2 : 3;
  c.q.push([0, Math.random() < .5 ? pick(C.open) : C.tod[tod]], [1, pick(C.repl)]);
  if (list.length > 2) c.q.push([2, P('Halo semuanya! Aku {c}.', 'Hello everyone! I am {c}.')]);
  if (o.topic !== false) {
    const pool = list.length > 2 ? C.three : C.two.filter(t => stat.battery !== undefined || !t.some(l => l[2] === 'bat'));
    c.q.push(...pick(pool));
  }
  c.q = c.q.map(l => [l[0], fill(t(l[1]), list)]);                  // nama & jam & baterai diisi saat percakapan dimulai
  for (const p of list) { p.talk = c; p.lastAct = now; p.wave = 0; p.q.length = 0; }
  const b = list[1], h = hOf(b), band = bandY();
  list[1].st = 'idle'; list[1].t = 4;
  let side = list[0].x < b.x ? -1 : 1;
  list.forEach((p, i) => {
    if (i === 1) return;
    const gap = h * .62 * (i === 0 ? 1 : 1.0), tx = cl(b.x + (i === 0 ? side : -side) * gap, h * .3, D.w - h * .3), ty = cl(b.y + (i === 0 ? 0 : h * .05), band[0], band[1]);
    p.tx = tx; p.ty = ty; p.st = 'walk';
  });
  start(); return true;
}
function endChat() {
  const c = convo; if (!c) return; convo = null;
  for (const p of c.m) { p.talk = null; if (p.st === 'react') { p.st = 'idle'; p.wave = 0; } p.t = rnd(1.5, 3); hideBub(p); p.bubUntil = 0; }
  autoAt = performance.now() + rnd(50000, 110000);
}
function chatTick() {
  const c = convo, now = performance.now();
  if (!c) {
    if (pets.length < 2 || !store.get('petchat', true) || document.hidden || document.getElementById('lock') || now < autoAt || (window.Voice && Voice.busy())) return;
    if (!autoAt) { autoAt = now + rnd(20000, 40000); return; }
    const ok = pets.filter(p => !p.dead && p.st === 'idle' && !p.loading && !p.cfg.stay && p.view && p.view.kind === '3d');
    if (ok.length < 2) { autoAt = now + 15000; return; }
    const pickN = ok.length > 2 && Math.random() < .4 ? 3 : 2, order = ok.slice().sort(() => Math.random() - .5).slice(0, pickN);
    startChat(order); return;
  }
  if (c.m.some(p => p.dead || p.st === 'drag')) return endChat();
  for (const p of c.m) p.lastAct = now;
  if (c.ph === 'go') {
    if (c.m.some(p => p.st === 'walk') && now - c.t0 < 14000) return;
    c.ph = 'talk'; c.next = now + 300;
  }
  if (now < c.next) return;
  if (c.ph === 'end') return endChat();
  if (c.i >= c.q.length) { c.ph = 'end'; c.next = now + 1400; return; }
  const [si, text] = c.q[c.i++], sp = c.m[si], ms = cl(1800 + text.length * 55, 2800, 5400);
  sayNow(sp, text, ms, 2); perk(sp);
  c.next = now + ms + 350;
}
setInterval(chatTick, 400);

/* ---------- perilaku ---------- */
function think(p, dt, now) {
  const band = bandY(), h = hOf(p);
  if (p.perch && !['hop', 'sit'].includes(p.st)) { p.perch = null; if (p.st !== 'drag' && p.y < band[0]) p.st = 'fall'; }
  p.t -= dt; p.T += dt;
  if (p.jump > 0 || p.vj > 0) { p.vj -= 1100 * dt; p.jump = Math.max(0, p.jump + p.vj * dt); if (p.jump === 0 && p.vj < 0) p.vj = 0; }
  const active = now - ptr.t < 5000 && ptr.x >= 0;
  if (p.bubUntil && now > p.bubUntil) { hideBub(p); p.bubUntil = 0; const nx = p.q.shift(); if (nx) say(p, ...nx); }
  switch (p.st) {
    case 'idle':
      if (p.talk) { p.lastAct = now; break; }
      if (now - p.lastAct > 120000) { p.st = 'sleep'; say(p, tf(S.zzz), 6000, 0); break; }
      if (now > p.nextTalk) { chatter(p); p.nextTalk = now + rnd(30000, 70000); }
      if (active && Math.abs(ptr.x - p.x) < h * .5 && Math.abs(ptr.y - (p.y - h * .5)) < h * .6 && now - (p.nearT || 0) > 20000) { p.nearT = now; say(p, tf(pick(S.near)), 2800, 1); }
      if (p.t <= 0) {
        if (p.cfg.stay) { p.t = rnd(3, 6); break; }
        const r = Math.random();
        if (r < .3 && tryPerch(p, 'sit')) break;
        if (r < .55) { const k = pick(Object.keys(E).filter(k => k !== 'gugup' && k !== 'marah')); feel(p, k); p.st = 'react'; p.t = 2.8; if (k === 'senang' || k === 'kaget') { p.vj = 240; p.jump = 1; } }
        else if (r < .62) { p.st = 'wave'; p.t = 1.8; p.vj = 240; p.jump = 1; }
        else {
          let tx = rnd(h * .35, D.w - h * .35), ty = rnd(band[0], band[1]);
          if (active && r > .85) { tx = cl(ptr.x, h * .35, D.w - h * .35); ty = cl(ptr.y + h * .3, band[0], band[1]); say(p, tf(S.come), 2200, 1); }
          p.tx = tx; p.ty = ty; p.st = 'walk';
        }
      }
      break;
    case 'walk': {
      const dx = p.tx - p.x, dy = p.ty - p.y, d = Math.hypot(dx, dy), sp = Math.max(32, 46 * h / 140);
      if (d < 4) { p.v = 0; p.st = 'idle'; p.t = rnd(2, 6); cfgPos(p); break; }
      p.v = (p.v || 0) + (Math.min(sp, d * 2.5 + 10) - (p.v || 0)) * Math.min(1, dt * 5);
      const s = Math.min(d, p.v * dt); p.x += dx / d * s; p.y += dy / d * s; p.phase += dt * 7 * Math.max(.4, p.v / sp);
      if (Math.abs(dx) > Math.abs(dy) * .5) p.fdes = dx > 0 ? 1.05 : -1.05;
      break;
    }
    case 'hop': {
      const b = room(p, p.perch.pkg, p.perch.mode); if (!b) { p.perch = null; p.st = 'fall'; break; }
      p.perch = b; p.hop = Math.min(1, p.hop + dt * 1.8);
      const ez = p.hop * p.hop * (3 - 2 * p.hop);
      p.x = p.from.x + (b.cx - p.from.x) * ez; p.y = p.from.y + (anchor(p) - p.from.y) * ez - Math.sin(p.hop * Math.PI) * 50;
      if (p.hop === 1) { p.st = b.mode; p.t = rnd(12, 26); p.chk = 0; const [lines, k] = PT[b.mode]; feel(p, k, pick(lines.split('|'))); }
      break;
    }
    case 'sit': {
      if (now > p.chk) { p.chk = now + 400; const b = room(p, p.perch.pkg, p.st); if (!b) { p.perch = null; p.st = 'fall'; feel(p, 'kaget'); break; } p.perch = b; }
      p.x = p.perch.cx; p.y = anchor(p); p.lastAct = now;
      if (now > p.nextTalk) { p.nextTalk = now + rnd(9000, 18000); const [lines, k] = PT[p.st]; feel(p, k, pick(lines.split('|'))); }
      if (p.t <= 0) { p.perch = null; p.st = 'fall'; }
      break;
    }
    case 'wave': p.wave = 1; if (p.t <= 0) { p.wave = 0; p.st = 'idle'; p.t = rnd(2, 4); } break;
    case 'react': p.wave = 1; if (p.t <= 0) { p.wave = 0; p.st = 'idle'; p.t = rnd(2, 4); } break;
    case 'fall': {
      const ty = cl(p.y, band[0], band[1]);
      if (p.y < ty) p.y = Math.min(ty, p.y + 520 * dt);
      else if (p.y > ty) p.y = Math.max(ty, p.y - 520 * dt);
      p.hang = Math.max(0, p.hang - dt * 4);
      if (p.y === ty && p.hang === 0) { p.st = 'idle'; p.t = rnd(1.5, 3); p.vj = 200; p.jump = 1; say(p, tf(pick(S.drop)), 2400, 1); cfgPos(p); }
      break;
    }
    case 'sleep':
      if (active && Math.abs(ptr.x - p.x) < h && Math.abs(ptr.y - p.y) < h * 1.2 && now - ptr.t < 800) wake(p, now);
      break;
  }
  if (p.st !== 'sleep' && p.st !== 'drag') p.lastAct = Math.max(p.lastAct, active ? ptr.t : 0);
  // arah hadap & pandangan
  const walking = p.st === 'walk';
  if (!walking && p.st !== 'drag') p.fdes = 0;
  let gx, gy;
  if (p.st === 'sleep') { gx = 0; gy = .9; }
  else if (p.talk && !walking) { const o = p.talk.m.find(q => q !== p && !q.dead) || p; gx = cl((o.x - p.x) / (D.w * .12), -1, 1); gy = -.1; }
  else if (active) { gx = cl((ptr.x - p.x) / (D.w * .3), -1, 1); gy = cl((ptr.y - (p.y - h * .85)) / (D.h * .5), -1, 1); }
  else { if (now > p.wgT) { p.wgT = now + rnd(1800, 4200); p.wgy = rnd(-.6, .6); p.wgp = rnd(-.3, .3); } gx = walking ? (p.fdes > 0 ? .6 : -.6) : p.wgy; gy = p.wgp; }
  const k = Math.min(1, dt * 6); p.gy += (gx * .85 - p.gy) * k; p.gp += (gy * .5 - p.gp) * k;
  p.face += ((p.fdes + (walking ? 0 : p.gy * .3)) - p.face) * Math.min(1, dt * 8);
}
function cfgPos(p) { p.cfg.x = Math.round(p.x); p.cfg.y = Math.round(p.y); clearTimeout(cfgPos.t); cfgPos.t = setTimeout(save, 1500); }
function wake(p, now) { p.st = 'idle'; p.t = 2; p.lastAct = now; p.bubUntil = 0; say(p, tf(pick(S.wake)), 2800, 2); }
function react(p) {
  const now = performance.now(); p.lastAct = now; if (convo) endChat();
  if (p.st === 'sleep') { wake(p, now); if (window.Voice && Voice.enabled()) setTimeout(() => Voice.tap(p), 650); return; }
  if (!p.perch) { p.st = 'react'; p.t = 1.4; p.vj = 300; p.jump = 1; }
  if (window.Voice && Voice.tap(p)) return;      // Interaksi suara aktif: ketuk = mulai mendengarkan
  if (now - p.tapT > 2500) p.taps = 0; p.tapT = now; p.taps++;
  const seq = [() => tf(pick(S.tap)), timeLine, batLine, dateLine, () => tf(pick(S.tap)), () => tf(timeOfDay())];
  if (p.taps >= 6) feel(p, 'marah', null, 4200, 2);
  else if (p.taps % 2) feel(p, pick(['senang', 'malu', 'kaget', 'cinta', 'bangga']), null, 4200, 2);
  else say(p, seq[p.tapN++ % seq.length](), 4200, 2);
}

/* ---------- gambar ---------- */
function draw(p, dt, now) {
  p.hs = p.hs ? p.hs + (hOf(p) - p.hs) * Math.min(1, dt * 6) : hOf(p);
  const h = p.hs, walking = p.st === 'walk', hangLift = p.hang * 14;
  const bob = walking ? Math.abs(Math.sin(p.phase)) * h * .035 : 0, sway = walking ? Math.sin(p.phase) * .05 : p.st === 'sleep' ? .12 : Math.sin(p.T * 1.3) * .015;
  const wiggle = p.wave ? Math.sin(p.T * 14) * .06 : 0, swing = p.hang ? Math.sin(p.T * 5) * .12 * p.hang : 0;
  const o = {x: p.x, y: p.y, h, depth: p.y / D.h * 100, lift: bob + p.jump + hangLift, face: p.face + (p.cfg.flip ? Math.PI : 0), tilt: sway + wiggle + swing,
    lean: walking ? .06 : p.st === 'sleep' ? .12 : 0, gy: p.gy, gp: p.gp, walk: walking, wave: p.wave, t: p.T, lookW: walking ? .45 : 1,
    pose: p.st === 'sit' ? 'sit' : ''};
  p.tl = (p.tl || 0) + (o.tilt - (p.tl || 0)) * Math.min(1, dt * 18); p.ln = (p.ln || 0) + (o.lean - (p.ln || 0)) * Math.min(1, dt * 6);
  o.tilt = p.tl; o.lean = p.ln; o.dt = dt;
  p.view.update(o, dt);
  const w = Math.max(46, h * .6); let hh = h * 1.05;
  let top = p.y - hh + 4 - o.lift;
  if (p.st === 'sit') { hh = h * .7; top = p.perch.edge - hh; }
  p.hit.style.cssText = '--ph:' + h + 'px;width:' + w + 'px;height:' + hh + 'px;transform:translate3d(' + (p.x - w / 2) + 'px,' + top + 'px,0)';
  if (p.bubUntil || p.bub.classList.contains('on')) {
    if (!p.bw) { p.bw = p.bub.offsetWidth; p.bh = p.bub.offsetHeight; }
    const bx = cl(p.x - p.bw / 2, 4, D.w - p.bw - 4), by = Math.max(2, p.y - h * 1.08 - p.bh - 10 - o.lift);
    p.bub.style.transform = 'translate3d(' + bx + 'px,' + by + 'px,0)'; p.bub.style.setProperty('--tx', cl(p.x - bx, 14, p.bw - 14) + 'px');
  }
}
function frame(ts) {
  raf = requestAnimationFrame(frame);
  if (ts - last < 15) return;
  const dt = Math.min(.1, (ts - last) / 1000); last = ts;
  if (document.hidden || document.getElementById('lock')) return;
  const now = performance.now();
  for (const p of pets) { think(p, dt, now); draw(p, dt, now); }
  if (GL) GL.render();
}
function start() { if (!raf) { last = performance.now(); raf = requestAnimationFrame(frame); } }
function stop() { cancelAnimationFrame(raf); raf = 0; }

/* ---------- interaksi: tap, seret, tahan / klik kanan ---------- */
function bindHit(p) {
  const n = p.hit; let sx = 0, sy = 0, ox = 0, oy = 0, moved = false, down = false, lt = 0;
  n.addEventListener('pointerdown', e => {
    if (e.button !== 0) return; e.stopPropagation(); down = true; moved = false; sx = e.clientX; sy = e.clientY; ox = p.x - e.clientX; oy = p.y - e.clientY;
    n.setPointerCapture(e.pointerId); clearTimeout(lt);
    lt = setTimeout(() => { if (down && !moved) { down = false; petMenu(p, sx, sy); } }, 560);
  });
  n.addEventListener('pointermove', e => {
    if (!down) return;
    if (!moved) { if (Math.hypot(e.clientX - sx, e.clientY - sy) < 9) return; moved = true; clearTimeout(lt); if (p.st === 'sleep') wake(p, performance.now()); if (convo) endChat(); p.st = 'drag'; p.hang = 1; p.wave = 0; say(p, tf(pick(S.pickup)), 2200, 1); if (navigator.vibrate) try { navigator.vibrate(10); } catch (x) {} }
    const h = hOf(p); p.x = cl(e.clientX + ox, h * .3, D.w - h * .3); p.y = cl(e.clientY + oy, h * 1.1, D.h); p.fdes = 0; p.lastAct = performance.now(); e.preventDefault();
  });
  const up = () => {
    clearTimeout(lt); if (!down) return; down = false;
    if (moved) { p.st = 'fall'; return; }
    if (p.view.kind === 'avatar' && p.err && !p.loading) { loadModel(p); return; }       // gagal sebelumnya: ketuk = coba lagi
    react(p);
  };
  n.addEventListener('pointerup', up); n.addEventListener('pointercancel', () => { clearTimeout(lt); down = false; if (p.st === 'drag') p.st = 'fall'; });
  n.addEventListener('contextmenu', e => { e.preventDefault(); e.stopPropagation(); clearTimeout(lt); down = false; petMenu(p, e.clientX, e.clientY); });
}
function petMenu(p, x, y) {
  const c = p.cfg, next = {S: 'M', M: 'L', L: 'S'}[c.size || 'M'];
  menu(x, y, [
    ['Ganti karakter…', () => openPicker(c.id)],
    [tf('Ukuran: {0}', t(SIZE_NAME[c.size || 'M'])) + ' → ' + t(SIZE_NAME[next]), () => { c.size = next; save(); }],
    [c.stay ? 'Biarkan berkeliaran' : 'Diam di tempat', () => { c.stay = !c.stay; save(); if (!c.stay) p.t = .5; }],
    ['Putar arah hadap', () => { c.flip = !c.flip; save(); }],
    ...(pets.length > 1 ? [['Ajak ngobrol', () => { const o = pets.filter(q => q !== p && !q.dead); startChat([p, pick(o)]); }]] : []),
    ['Chat AI', () => { if (window.aiChatOpen) aiChatOpen(c.name); else toast('Chat AI tidak tersedia'); }],
    ['Duduk di ikon', () => { if (!tryPerch(p, 'sit')) toast('Tidak ada ruang kosong di atas ikon aplikasi'); }],
    ['Tanya jam', () => say(p, timeLine(), 4200, 2)], ['Tanya baterai', () => say(p, batLine(), 4200, 2)],
    ['Info model', () => modelInfo(p)], ['Muat ulang model', () => { if (p.view) p.view.dispose(); p.view = viewAvatar(p); p.hit.classList.add('wait'); loadModel(p); }],
    ['Hapus karakter', () => removePet(p)]
  ]);
}
function closeW(win) { const i = wins.indexOf(win); if (i >= 0) wins.splice(i, 1); win.node.remove(); layout(); }
function modelInfo(p) {
  const win = openWin('Info model', 'widgets', 440, 300), i = (p.view && p.view.info) || {};
  const rows = [['Nama', p.cfg.name], ['Berkas', decodeURIComponent(p.cfg.url.split('/').pop())], ['Mode', p.view.kind === '3d' ? '3D (three.js r147)' : 'Avatar cadangan'], ['Galat', p.err || '-'],
    ['Animasi', i.clips ? (i.clips.length ? i.clips.join(', ') : 'tidak ada (gerak prosedural)') : '-'], ['Tulang kepala', i.head || 'tidak ditemukan'], ['Tulang leher', i.neck || 'tidak ditemukan'],
    ['Tulang mata', i.eyes && i.eyes.length ? i.eyes.join(', ') : 'tidak ditemukan'], ['Mesh / tulang / segitiga', i.meshes !== undefined ? i.meshes + ' / ' + i.bones + ' / ' + i.tris : '-']];
  win.body.append(el('div', 'petinfo', ...rows.map(([k, v]) => el('div', 'spec', el('span', '', k), el('em', '', raw(v))))));
}

/* ---------- pemilih karakter ---------- */
function openPicker(replaceId) {
  const win = openWin('Pilih karakter', 'widgets', 620, 360), input = el('input', 'search'), grid = el('div', 'petgrid');
  input.placeholder = t('Cari nama karakter…');
  const bases = new Set(BA_MODELS.map(m => m[1]));
  const fill = () => {
    const q = input.value.trim().toLowerCase(), used = new Set(pets.map(p => p.cfg.url));
    const list = BA_MODELS.filter(m => !q || m[0].toLowerCase().includes(q));
    grid.replaceChildren(...(list.length ? list.map(m => { const b = btn(used.has(BA_BASE + m[2]) ? 'on' : '', () => { closeW(win); addPet(m, replaceId); }, el('b', '', raw(m[1][0])), el('span', '', raw(m[0]))); return b; }) : [el('div', 'empty', 'Tidak ditemukan')]));
  };
  input.oninput = fill;
  win.body.append(el('div', 'petpick', el('div', 'prow', input, btn('', () => { const m = pick(BA_MODELS); closeW(win); addPet(m, replaceId); }, '🎲 ' + t('Acak'))),
    el('div', 'dw-sub', raw(tf('{0} model · {1} karakter. Model diunduh sekali lalu disimpan untuk offline.', BA_MODELS.length, bases.size))), grid));
  fill(); setTimeout(() => input.focus(), 50);
}

/* kartu di panel Widget */
window.petsCard = () => {
  const list = pets.length ? pets.map(p => el('div', 'petrow', el('span', '', raw(p.cfg.name)), btn('', () => { removePet(p); drawWidgets(); }, '✕'))) : [el('div', 'dw-sub', 'Belum ada karakter di desktop')];
  const chat = pets.length > 1 ? [btn('', () => { const on = !store.get('petchat', true); store.set('petchat', on); if (on) autoAt = performance.now() + 4000; drawWidgets(); }, (store.get('petchat', true) ? '● ' : '○ ') + t('Karakter saling mengobrol')),
    btn('', () => { panels(); startChat(pets.slice().sort(() => Math.random() - .5)); }, t('Ajak mengobrol sekarang'))] : [];
  return el('div', 'card', el('b', '', 'Karakter Blue Archive'), el('div', 'dw-sub', 'Pilih karakter untuk menemani di desktop'), btn('primary', () => { panels(); openPicker(); }, 'Pilih karakter…'), ...list, ...chat);
};

/* dipakai voice.js */
window.PetAPI = {
  all: () => pets.filter(p => !p.dead), say: sayNow, perk, wake, chat: startChat, endChat, callName, baseName,
  lines: {time: timeLine, date: dateLine, bat: batLine, tod: () => tf(timeOfDay())}
};

/* layar berputar / posisi lama di luar layar: tarik karakter kembali ke area jalan */
function fitPets() {
  const band = bandY();
  for (const p of pets) {
    const h = hOf(p), lo = h * .3, hi = Math.max(lo, D.w - h * .3);
    p.x = cl(p.x, lo, hi); p.y = cl(p.y, band[0], band[1]);
    p.tx = cl(p.tx, lo, hi); p.ty = cl(p.ty, band[0], band[1]);
  }
}

/* mulai */
function init() {
  deskSize();
  addEventListener('resize', () => { if (GL) GL.resize(); else deskSize(); fitPets(); });
  for (const c of cfgs.slice(0, MAXP)) mk(c);
  fitPets();                                           // posisi tersimpan dari landscape bisa di luar layar portrait
}
setTimeout(init, 700);

/* Dipakai aplikasi lain (chat AI): karakter mengucapkan teks di balonnya. */
window.baSay = (name, text) => {
  const p = pets.find(q => !q.dead && q.cfg.name === name);
  if (p && text) say(p, text, Math.max(4200, Math.min(12000, text.length * 90)), 2);
};
})();
