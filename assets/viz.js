'use strict';
/* ---------- visual audio di bar ----------
   Native (AudioViz.java) mengirim 16 pita frekuensi lewat onViz(aktif, [0..100]).
   Kalau HP memblokir penangkap audio (atau izin belum ada) dipakai animasi simulasi
   selama ada suara media yang sedang diputar (native 'musicActive'). */
const VZ = {
  on: store.get('viz', true), n: 16, mode: 'off',            // mode: off | real | sim
  tgt: new Array(16).fill(0), cur: new Array(16).fill(0),
  live: false, sim: false, quiet: 0, raf: 0, cv: null, g: null, col: '#4cc2ff', colAt: 0, allow: true,
  asked: store.get('vizAsked', false), wantPerm: false, poll: 0, starting: false
};

function vizCanvas() {
  if (VZ.cv) return VZ.cv;
  const c = document.createElement('canvas'); c.id = 'viz'; c.title = 'Visual audio';
  const dpr = Math.min(2, window.devicePixelRatio || 1);
  c.width = Math.round(128 * dpr); c.height = Math.round(28 * dpr);
  c.onclick = () => { window.vizToggle && vizToggle(); };      // ketuk = matikan
  VZ.cv = c; VZ.g = c.getContext('2d'); VZ.g.scale(dpr, dpr);
  const tray = document.getElementById('tray');
  if (tray) tray.insertBefore(c, tray.firstChild);
  return c;
}

function vizColor() {
  const now = performance.now();
  if (now - VZ.colAt > 2000) {
    VZ.colAt = now;
    const v = getComputedStyle(document.body).getPropertyValue('--accent').trim();
    if (v) VZ.col = v;
  }
  return VZ.col;
}

function vizSimTargets(t) {                                   // pola mirip musik: dentum kick di bass + riak acak
  const beat = Math.pow(Math.max(0, Math.sin(t / 1000 * Math.PI * 2 * 1.95)), 6);   // ~117 BPM
  for (let i = 0; i < VZ.n; i++) {
    const w = 0.5 + 0.5 * Math.sin(t * 0.0021 * (i * 0.37 + 1.3) + i * 1.9);
    VZ.tgt[i] = Math.min(1, 0.12 + w * 0.38 + beat * (1 - i / VZ.n) * 0.5 + Math.random() * 0.12) * 100;
  }
}

function vizFrame(t) {
  VZ.raf = 0;
  if (!VZ.on) return vizDraw(true);
  if (VZ.live && (VZ.sim || VZ.mode === 'sim')) vizSimTargets(t);
  let peak = 0;
  for (let i = 0; i < VZ.n; i++) {
    const g = (VZ.live ? VZ.tgt[i] : 0) / 100, c = VZ.cur[i];
    VZ.cur[i] = c + (g - c) * (g > c ? 0.6 : 0.16);           // naik cepat, turun pelan
    if (VZ.cur[i] > peak) peak = VZ.cur[i];
  }
  document.body.classList.toggle('vizon', VZ.on);
  vizDraw(false);
  if (VZ.on && (VZ.live || peak > .015)) VZ.raf = requestAnimationFrame(vizFrame);
  else if (VZ.on && peak <= .015) { VZ.cur.fill(0); vizDraw(false); }   // diam: tetap tampil garis datar
}

function vizDraw(clear) {
  const g = VZ.g; if (!g) return;
  const W = 128, H = 28, mid = H / 2, N = 43, step = W / N;
  g.clearRect(0, 0, W, H);
  if (clear) return;
  g.fillStyle = vizColor();
  const pts = VZ.cur, peak = Math.max(...pts), now = performance.now();
  g.beginPath();
  for (let i = 0; i < N; i++) {                                // jarum lancip: 43 jarum dari 16 pita
    const at = i / (N - 1) * (VZ.n - 1), a = Math.floor(at), b = Math.min(VZ.n - 1, a + 1);
    const level = pts[a] + (pts[b] - pts[a]) * (at - a);
    const jag = i % 2 ? .45 + .15 * Math.sin(now / 90 + i) : .85 + .15 * Math.sin(now / 70 + i * 2.3);
    const h = peak < .02 ? 1 : Math.max(1, level * jag * (mid - .5));
    const x = i * step + step / 2;
    g.moveTo(x - step * .42, mid); g.lineTo(x, mid - h); g.lineTo(x + step * .42, mid); g.lineTo(x, mid + h); g.closePath();
  }
  g.fill();
}

function vizWake() { if (!VZ.raf && VZ.on) VZ.raf = requestAnimationFrame(vizFrame); }

window.onViz = (act, arr) => {
  if (!VZ.allow) { VZ.live = false; VZ.tgt.fill(0); VZ.sim = false; vizWake(); return; }   // hanya saat ada musik
  VZ.live = !!act;
  if (act && arr) {
    let p = 0; for (let i = 0; i < arr.length; i++) if (arr[i] > p) p = arr[i];
    if (p >= 3) { VZ.tgt = arr; VZ.quiet = 0; VZ.sim = false; }
    else {                                                    // musik jalan tapi data nol terus (ROM/DRM memblokir) -> simulasi
      if (!VZ.quiet) VZ.quiet = performance.now();
      if (performance.now() - VZ.quiet > 1800) VZ.sim = true;
    }
  } else { VZ.quiet = 0; VZ.sim = false; }
  vizWake();
};

function vizPoll(on) {                                        // tanya native: ada musik yang benar-benar diputar?
  clearInterval(VZ.poll); VZ.poll = 0;
  if (!on) return;
  VZ.poll = setInterval(() => {
    if (document.hidden) return;
    native('musicActive').then(a => {
      VZ.allow = !!a;
      if (!a) { VZ.tgt.fill(0); VZ.sim = false; }              // wallpaper / mikrofon tidak ikut bergetar
      if (VZ.mode === 'sim') VZ.live = !!a;
      vizWake();
    }, () => {});
  }, 800);
}

async function vizStart() {
  if (!VZ.on || VZ.starting || (window.isHemat && isHemat())) return;
  vizCanvas(); VZ.starting = true;
  let r; try { r = await native('vizStart'); } catch (e) { r = 'gagal'; }
  VZ.starting = false;
  if (r === 'ok') { VZ.mode = 'real'; vizPoll(true); return; }
  VZ.mode = 'sim'; vizPoll(true);                            // tetap hidup dengan animasi simulasi
  if (r === 'izin') vizAskPerm(false);
}

function vizAskPerm(manual) {
  if (VZ.asked && !manual) return;
  VZ.asked = true; store.set('vizAsked', true);
  ask('Izinkan akses mikrofon agar visual audio mengikuti musik? Aplikasi tidak merekam suara; hanya membaca level suara yang keluar dari HP.', null,
    () => { VZ.wantPerm = true; native('micAsk').catch(() => {}); });
}

function vizStop() {
  vizPoll(false); VZ.mode = 'off'; VZ.live = false; VZ.sim = false;
  native('vizStop').catch(() => {}); vizWake();
}

window.vizToggle = () => {
  VZ.on = !VZ.on; store.set('viz', VZ.on);
  if (VZ.on) { toast('Visual audio aktif'); vizStart(); }
  else { toast('Visual audio dimatikan'); vizStop(); vizDraw(true); document.body.classList.remove('vizon'); }
};

/* sambung ke siklus aplikasi */
const vizPrevPerm = window.onMicPerm;
window.onMicPerm = ok => {
  vizPrevPerm && vizPrevPerm(ok);
  if (VZ.wantPerm) { VZ.wantPerm = false; if (ok) vizStart(); else toast('Izin mikrofon ditolak, visual audio memakai animasi simulasi'); }
};
const vizPrevResume = window.onResumeApp;
window.onResumeApp = () => { vizPrevResume && vizPrevResume(); if (VZ.on) vizStart(); };

if (VZ.on) setTimeout(vizStart, 1500);
