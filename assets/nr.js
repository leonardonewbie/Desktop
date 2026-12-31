'use strict';
/* ---------- 9Router: dipasang di Kali (Data Tambahan), server dijalankan lewat Terminal Kali, dasbor di jendela mengambang ---------- */
const NR_PORT = 20128, NR_BASE = 'http://127.0.0.1:' + NR_PORT;
let nrWin = null, nrBusy = false, nrPct = null, nrStage = '';

async function nrInstall(onStep) {
  const apt = 'apt-get -o APT::Sandbox::User=root -o Dpkg::Progress-Fancy=1 -o Acquire::ForceIPv4=true install -y --no-install-recommends nodejs npm python3';
  const step = text => {
    const all = text.match(/\d{1,3}%/g), npm = /added \d+ package|npm (install|warn)/i.test(text);
    onStep(npm || !all ? null : Math.min(99, parseInt(all[all.length - 1], 10)), npm ? 'Memasang 9Router' : /Setting up|Unpacking/.test(text) ? 'Memasang Node.js' : 'Mengunduh paket');
  };
  const r = await adbSh('command -v npm >/dev/null && command -v python3 >/dev/null || { dpkg --configure -a; ' + apt + ' || { apt-get -o APT::Sandbox::User=root -o Acquire::ForceIPv4=true update; ' + apt + '; }; }; ' +
    '9router --version >/dev/null 2>&1 || for i in 1 2 3; do rm -rf "$(npm root -g)/9router"; NODE_OPTIONS=--dns-result-order=ipv4first npm install -g 9router --fetch-retries=5 --fetch-timeout=600000 && break; sleep 10; done; 9router --version', 1800000, step, true);
  if (r.code) throw new Error('Gagal memasang 9Router. Cek koneksi internet, lalu ketuk Unduh lagi.');
  store.set('nrInstalled', true); drawDesk();
}

/* API key dibaca native langsung dari ~/.9router/db/data.sqlite, status server dari port: tanpa terminal */
const nrRead = () => native('nrKeys');
/* terminal hanya dipakai untuk menyalakan server */
const NR_UP = 'nrup(){ (exec 3<>/dev/tcp/127.0.0.1/' + NR_PORT + ') 2>/dev/null; }; ';
const NR_START = NR_UP + 'if nrup; then echo NR=UP; elif command -v 9router >/dev/null; then ' +
  'nohup 9router --host 127.0.0.1 --port ' + NR_PORT + ' --tray --no-browser --skip-update >"$HOME/.9router.log" 2>&1 </dev/null & ' +
  'for i in $(seq 1 90); do nrup && break; sleep 1; echo -n .; done; echo; nrup && echo NR=UP || { echo NR=FAIL; tail -n 15 "$HOME/.9router.log"; }; ' +
  'else echo NR=NONE; fi';
const nrHideTerm = () => { if (termWin && wins.includes(termWin)) { termWin.min = true; } };

const nrSkeleton = () => el('div', 'nrsk', el('div', 'nrsk-side', ...Array.from({length: 6}, () => el('i'))),
  el('div', 'nrsk-main', el('i', 'h'), el('div', 'nrsk-cards', el('i'), el('i'), el('i')), el('i'), el('i'), el('i', 's')));

function nrOpen() {
  if (nrWin && wins.includes(nrWin.win)) { nrWin.win.space = space; focus(nrWin.win); return; }
  const win = openWin('9Router', 'globe', 640, 400);
  const state = el('b', 'nr-state', raw('Menyiapkan 9Router…')), keyText = el('span', 'nr-key', raw('API key: membaca…'));
  const screen = el('div', 'bscreen'), ph = el('div', 'nr-ph', nrSkeleton());
  const me = nrWin = {win, ww: null, keys: []};
  const copy = (s, msg) => native('clipSet', {s}).then(() => toast(msg), () => {});
  /* baca ulang dari disk dan tampilkan; key baru dari dasbor langsung ikut terbaca */
  async function sync() {
    let d;
    try { d = await nrRead(); } catch (e) { keyText.textContent = 'API key: tidak terbaca (' + String(e.message || e).slice(0, 60) + ')'; throw e; }
    me.keys = d.keys;
    const k = d.keys[0];
    keyText.textContent = k ? 'API key: ' + k.slice(0, 6) + '••••' + k.slice(-4) : d.found ? 'API key: belum dibuat' : 'API key: database 9Router belum ada';
    return d;
  }
  const bCopy = btn('clx-btn', async () => {
    try { await sync(); } catch (e) { return toast(e.message); }
    me.keys[0] ? copy(me.keys[0], 'API key disalin') : toast('Belum ada API key. Buat di dasbor dulu.');
  }, raw('Salin key'));
  const bar = el('div', 'nr-bar', state, keyText, bCopy,
    btn('clx-btn', () => copy(NR_BASE + '/v1', 'Endpoint disalin'), raw('Salin endpoint')),
    btn('clx-btn', () => run_(), raw('Deteksi')),
    btn('clx-btn', () => me.ww && native('webWinNav', {id: me.ww.id, what: 'reload'}).catch(() => {}), raw('⟳')),
    btn('clx-btn sx-danger', () => stop(), raw('Matikan')));
  screen.append(ph); win.body.append(el('div', 'nr', bar, screen));
  const alive = () => wins.includes(win);
  const front = () => { if (alive()) focus(win); };
  const drop = () => {
    if (!me.ww) return;
    const i = webWins.indexOf(me.ww); if (i >= 0) webWins.splice(i, 1);
    native('webWinClose', {id: me.ww.id}).catch(() => {}); me.ww = null;
  };
  const reveal = () => { if (me.ww && alive()) { me.ww.warm = false; syncSoon(); } };
  const show = () => {
    if (me.ww) return;
    const id = 'ww' + (++webWinSeq), url = NR_BASE + '/dashboard';
    me.ww = {id, win, body: win.body, area: screen, ph, active: true, warm: true, url, title: '9Router', reveal};   // di luar layar sampai halaman punya judul
    webWins.push(me.ww);
    native('webWinOpen', {id, url, desktop: false, images: true, js: true}).catch(e => toast(e.message));
    syncSoon();
    setTimeout(reveal, 6000);
  };
  let working = false;
  async function run_() {
    if (working) return;
    working = true; state.textContent = 'Mendeteksi…';
    try {
      let d = await sync();
      if (!d.up) {
        state.textContent = 'Menjalankan 9Router…';
        const r = await adbSh(NR_START, 150000);
        nrHideTerm();
        if (!alive()) return;
        if (/NR=NONE/.test(r.out)) { store.set('nrInstalled', false); drawDesk(); throw new Error('9Router belum terpasang. Unduh lewat Data Tambahan.'); }
        d = await sync();
        if (!d.up) throw new Error('Server gagal menyala. Lihat Terminal Kali.');
      }
      if (!alive()) return;
      state.textContent = '● Aktif · port ' + NR_PORT; state.classList.add('on');
      show();
    } catch (e) { state.textContent = e.message; state.classList.remove('on'); toast(e.message); }
    finally { working = false; front(); }
  }
  async function stop() {
    if (working) return toast('Masih memproses, tunggu sebentar');
    working = true;
    try {
      await adbSh("pkill -f '[9]router'; sleep 1; true", 20000);
      nrHideTerm();
      drop(); me.keys = []; ph.style.visibility = 'visible';
      keyText.textContent = 'API key: -'; state.textContent = 'Server dimatikan. Ketuk Deteksi untuk menyalakan.'; state.classList.remove('on');
    } catch (e) { toast(e.message); }
    finally { working = false; front(); }
  }
  const timer = setInterval(() => {
    if (!alive()) return clearInterval(timer);
    if (!working && !win.min) sync().catch(() => {});
  }, 4000);
  win.onClose = () => { clearInterval(timer); drop(); if (nrWin === me) nrWin = null; };
  run_();
}
/* judul halaman sudah ada = dasbor sudah tergambar: ganti skeleton dengan tampilan asli */
{
  const title = window.onWebWinTitle;
  window.onWebWinTitle = (id, t2) => {
    const ww = webWins.find(w => w.id === id);
    if (ww && ww.reveal) return ww.reveal();
    if (title) title(id, t2);
  };
}

/* ---------- Pengguna online: ikon 👨‍💻 + jumlah di taskbar. ❌ = server tidak bisa dihubungi / bukan 200 ---------- */
{
  const HOST = 'launcher-online.galirusdesktop.workers.dev';
  let id = store.get('onlineId', '');
  if (!/^[a-f0-9]{32}$/.test(id)) {
    id = Array.from(crypto.getRandomValues(new Uint8Array(16)), b => b.toString(16).padStart(2, '0')).join('');
    store.set('onlineId', id);
  }
  let ws = null, count = null, seen = 0, wait = 5000, retry = 0, beat = 0;
  const on = () => store.get('onlineOn', true);
  const num = el('b', ''), icon = el('span', 'ol-ic', raw('👨‍💻'));
  const bOn = btn('tb wide', () => {
    if (!on()) return toast('Status online mati. Tahan ikon untuk menyalakan.');
    toast(typeof count === 'number' ? count + ' perangkat online (termasuk ini). Tahan ikon untuk mematikan.' : 'Server online tidak bisa dihubungi');
    if (count === '❌') connect();
  });
  bOn.id = 'bOnline'; bOn.title = 'Pengguna online';
  bOn.append(icon, num);
  $('#tray').insertBefore(bOn, $('#bQuick'));
  const paint = v => { count = v; num.textContent = v === null ? '…' : String(v); bOn.classList.toggle('off', !on()); };

  /* putuskan socket tanpa memicu handler lamanya */
  function drop() {
    clearTimeout(retry); clearInterval(beat);
    if (!ws) return;
    ws.onopen = ws.onmessage = ws.onclose = ws.onerror = null;
    try { ws.close(); } catch (e) {}
    ws = null;
  }
  function fail() {
    drop(); paint('❌');
    retry = setTimeout(connect, wait + Math.random() * 2000);
    wait = Math.min(wait * 2, 60000);
  }
  function connect() {
    drop();
    if (!on()) return paint('off');
    if (count !== '❌') paint(null);
    try { ws = new WebSocket('wss://' + HOST + '/ws?id=' + id); } catch (e) { return fail(); }
    seen = Date.now();
    /* 403/429/503 dll: upgrade ditolak, jatuh ke onclose */
    ws.onclose = ws.onerror = fail;
    ws.onmessage = e => {
      seen = Date.now(); wait = 5000;
      if (e.data === 'pong') return;
      try { const n = JSON.parse(e.data).online; if (Number.isInteger(n)) paint(n); } catch (err) {}
    };
    beat = setInterval(check, 60000);
    retry = setTimeout(() => { if (typeof count !== 'number') fail(); }, 15000);
  }
  function check() {
    if (!ws) return;
    if (Date.now() - seen > 150000) return fail();
    if (ws.readyState === 1) ws.send('ping');
  }
  hold(bOn, () => {
    store.set('onlineOn', !on());
    toast(on() ? 'Status online dinyalakan' : 'Status online dimatikan, perangkat ini tidak dihitung');
    wait = 5000; count = null; connect();
  });
  window.addEventListener('offline', () => { if (on()) fail(); });
  window.addEventListener('online', () => { wait = 5000; connect(); });
  document.addEventListener('visibilitychange', () => {
    if (document.hidden || !on()) return;
    if (!ws || Date.now() - seen > 90000) { wait = 5000; connect(); } else check();
  });
  if (!store.get('onlineInfo', false)) { store.set('onlineInfo', true); setTimeout(() => toast('Launcher mengirim status online anonim. Tahan ikon 👨‍💻 untuk mematikan.'), 4000); }
  connect();
}
