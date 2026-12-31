'use strict';
/* ---------- ADB Nirkabel: adb dipasang di Kali (Data Tambahan), dijalankan lewat sesi terminal tersembunyi ---------- */
let adbWin = null, adbBuf = '', adbId = 0, adbWait = null, adbStop = false, adbQ = Promise.resolve(), adbDec = new TextDecoder(), adbSeq = 0;
/* Perintah ADB diketik ke Terminal Kali yang terlihat, sama seperti diketik sendiri. */
{
  const data = window.termData;
  window.termData = (id, b64) => {
    if (data) data(id, b64);
    if (id !== adbId) return;
    adbBuf = (adbBuf + adbDec.decode(Uint8Array.from(atob(b64), c => c.charCodeAt(0)), {stream: true})
      .replace(/\x1b\][^\x07]*\x07|\x1b\[[0-9;?]*[A-Za-z]|\r/g, '')).slice(-200000);
    if (adbWait) adbWait();
  };
}
const adbSleep = ms => new Promise(r => setTimeout(r, ms));
function adbCancel() {
  adbStop = true;
  if (adbId && tabs.some(x => x.id === adbId)) termSendTo(adbId, '\x03');
  if (adbWait) adbWait();
}
const adbPrompt = () => {
  if (!cur || !cur.xt) return false;
  const b = cur.xt.buffer.active, line = b.getLine(b.baseY + b.cursorY);
  return !!line && /[#$]\s*$/.test(line.translateToString(true));
};
async function adbTerminal(show) {
  termOpen();
  for (let i = 0; i < 1200 && !adbPrompt(); i++) {          // tunggu prompt muncul (maks 120 detik; boot Kali di HP bisa lama)
    if (adbStop) throw new Error('Dibatalkan');
    await adbSleep(100);
  }
  if (!cur) throw new Error('Terminal Kali tidak bisa dibuka');
  if (!adbPrompt()) throw new Error('Terminal Kali belum siap. Buka Terminal Kali, tunggu sampai muncul tanda #, lalu coba lagi.');
  adbId = cur.id;
  if (!show && adbWin && adbWin.node.isConnected) { termWin.min = true; focus(adbWin); }
}
function adbRaw(cmd, ms, onText) {
  const n = ++adbSeq, begin = '@@B' + n + ' 0@@', re = new RegExp('@@E' + n + ' (\\d+)@@');
  return new Promise((ok, no) => {
    adbBuf = '';
    const end = () => { clearTimeout(timer); adbWait = null; };
    let timer, started = false;   // batas waktu dihitung sejak keluaran terakhir, bukan sejak perintah dimulai
    const arm = () => { clearTimeout(timer); timer = setTimeout(() => { end(); no(new Error('Tidak ada keluaran terlalu lama. Lihat Terminal Kali lalu coba lagi.')); }, ms); };
    arm();
    adbWait = () => {
      if (adbStop) { end(); return no(new Error('Dibatalkan')); }
      const at = adbBuf.indexOf(begin);
      arm();
      if (at >= 0) started = true;
      if (!started) return;                                 // yang sebelum penanda hanya gema perintah
      const out = at >= 0 ? adbBuf.slice(at + begin.length) : adbBuf, m = out.match(re);
      if (onText) onText(out);
      if (m) { end(); ok({code: +m[1], out: out.slice(0, m.index).trim()}); }
    };
    termSendTo(adbId, '\x15printf \'\\n@@%s %s@@\\n\' B' + n + ' 0; { ' + cmd + '\n} </dev/null 2>&1; printf \'\\n@@%s %s@@\\n\' E' + n + ' $?\r');
  });
}
function adbSh(cmd, ms = 30000, onText, show = false) {    // satu perintah pada satu waktu
  const job = adbQ.then(async () => { adbStop = false; await adbTerminal(show); return adbRaw(cmd, ms, onText); });
  adbQ = job.catch(() => {});
  return job;
}
const ADB_SCAN = 'adbscan(){ local p; for ((p=30000;p<61000;p++)); do { exec 3<>/dev/tcp/127.0.0.1/$p; } 2>/dev/null && { echo $p; exec 3>&-; }; done; }';
/* pasang adb: apt menampilkan kemajuannya sendiri di Terminal Kali, persennya ikut dibaca */
async function adbInstall(onStep) {
  const get = 'apt-get -o APT::Sandbox::User=root -o Dpkg::Progress-Fancy=1 install -y adb';
  const step = text => {
    const all = text.match(/\d{1,3}%/g), pct = all ? Math.min(99, parseInt(all[all.length - 1], 10)) : null;
    const stage = /Setting up|Unpacking/.test(text) ? 'Memasang' : /Get:\d|Hit:\d/.test(text) ? 'Mengunduh' : 'Memeriksa paket';
    if (onStep) onStep(pct, stage);
  };
  const r = await adbSh('dpkg --configure -a; ' + get + ' || { apt-get -o APT::Sandbox::User=root update; ' + get + '; }; command -v adb', 1800000, step, true);
  if (r.code) throw new Error('Gagal memasang adb. Lihat pesan di Terminal Kali.');
  store.set('adbInstalled', true); drawDesk();
}
/* cari port debugging di HP ini sendiri (127.0.0.1), coba port terakhir dulu */
async function adbConnect() {
  const last = +store.get('adbPort', 0) || '';
  const r = await adbSh(ADB_SCAN + '; adbtry(){ timeout 6 adb connect 127.0.0.1:$1 >/dev/null 2>&1; [ "$(timeout 6 adb -s 127.0.0.1:$1 get-state 2>/dev/null)" = device ] && return 0; adb disconnect 127.0.0.1:$1 >/dev/null 2>&1; return 1; }; ' +
    'adb start-server >/dev/null 2>&1; F=; [ -n "' + last + '" ] && adbtry ' + (last || 0) + ' && F=' + (last || 0) + '; [ -z "$F" ] && for p in $(adbscan); do adbtry $p && { F=$p; break; }; done; echo "PORT=$F"', 240000);
  const port = +(r.out.match(/PORT=(\d+)/) || [])[1] || 0;
  if (port) store.set('adbPort', port);
  return port;
}
async function adbPairCode(code) {
  const r = await adbSh(ADB_SCAN + '; adb start-server >/dev/null 2>&1; R=GAGAL; for p in $(adbscan); do timeout 8 adb pair 127.0.0.1:$p ' + code + ' 2>&1 | grep -q "Successfully paired" && { R=BERHASIL; break; }; done; echo "PAIR=$R"', 240000);
  return /PAIR=BERHASIL/.test(r.out);
}

function adbOpen() {
  if (adbWin && adbWin.node.isConnected) return focus(adbWin);
  const win = adbWin = openWin('ADB', 'adb', 720, 440);
  const PAGES = [['conn', 'Koneksi'], ['shell', 'Perintah Shell'], ['user', 'Aplikasi terpasang'], ['system', 'Aplikasi sistem'], ['off', 'Nonaktif / dihapus']];
  const KEEP = /^(android|id\.desk\.launcher|com\.android\.(systemui|settings|phone|shell|providers\..*|packageinstaller|permissioncontroller|inputmethod\..*)|com\.google\.android\.(packageinstaller|permissioncontroller|gms|webview)|com\.miui\.(home|securitycenter)|com\.android\.webview)$/;
  let cur = 'conn', port = 0, busy = '', status = 'Belum terhubung', list = null, filter = '', out = '', polling = null;
  const side = el('nav', 'clx-side'), head = el('div', 'clx-bar'), body = el('div', 'clx-body sx-body');
  win.body.append(el('div', 'clx', el('div', 'clx-main', side, el('section', 'clx-content', head, body))));
  const alive = () => win.node.isConnected;
  const serial = () => '127.0.0.1:' + port;
  const shell = (cmd, ms) => adbSh('adb -s ' + serial() + ' shell <<\'ADBEOF\'\n' + cmd + '\nADBEOF', ms || 40000);
  const work = async (label, fn) => {
    if (busy) return toast('Masih memproses, tunggu sebentar');
    busy = label; paint();
    try { await fn(); } catch (e) { status = e.message; toast(e.message); }
    busy = ''; if (alive()) paint();
  };
  const link = async () => { port = await adbConnect(); status = port ? 'Terhubung ke ' + serial() : 'Gagal terhubung. Pastikan Debugging nirkabel menyala dan sudah dipasangkan.'; };
  const connect = () => work('Mencari IP dan port…', link);
  const pair = code => {
    if (!/^\d{6}$/.test(code)) return toast('Kode harus 6 angka');
    clearInterval(polling);
    work('Memasangkan… biarkan dialog kode tetap terbuka', async () => {
      if (!await adbPairCode(code)) { status = 'Pairing gagal. Buka lagi dialog kode lalu ulangi.'; return toast(status); }
      toast('Pairing berhasil');
      await new Promise(r => setTimeout(r, 1500));
      await link(); toast(status);
    });
  };
  const begin = async () => {
    await native('adbNotify');
    clearInterval(polling);
    let n = 0;
    polling = setInterval(async () => {
      const code = await native('adbCode').catch(() => '');
      if (code) pair(code); else if (++n > 300) clearInterval(polling);
    }, 1000);
  };
  const load = () => work('Memuat daftar aplikasi…', async () => {
    const pk = async f => (await shell('pm list packages ' + f)).out.split('\n').filter(x => x.startsWith('package:')).map(x => x.slice(8).trim()).sort();
    const user = await pk('-3'), system = await pk('-s'), dis = await pk('-d'), have = await pk(''), all = await pk('-u');
    list = {user: user.filter(p => !dis.includes(p)), system: system.filter(p => !dis.includes(p)), off: [...dis, ...all.filter(p => !have.includes(p))], gone: all.filter(p => !have.includes(p))};
  });
  const act = (label, cmd, pkg, warn) => {
    const go = () => work(label + ' ' + pkg, async () => {
      if (!/^[\w.]+$/.test(pkg)) throw new Error('Nama paket tidak valid');
      const r = await shell(cmd + ' ' + pkg); toast(r.out || 'Selesai'); list = null;
    }).then(() => { if (!list && port && alive()) load(); });
    warn ? ask(label + ' ' + pkg + '? ' + warn, null, go) : go();
  };
  const runCmd = cmd => { if (cmd.trim()) work('Menjalankan…', async () => { const r = await shell(cmd, 120000); out = '$ ' + cmd + '\n' + r.out + '\n\n' + out; out = out.slice(0, 20000); }); };
  const btnx = (text, fn, cls = 'clx-btn') => btn(cls, fn, raw(text));
  const panel = (name, desc, ...more) => el('div', 'sx-panel', el('b', '', raw(name)), el('p', '', raw(desc)), ...more);
  const rows = () => {
    const L = list[cur].filter(p => p.toLowerCase().includes(filter) || ((app(p) || {}).name || '').toLowerCase().includes(filter));
    return L.map(p => {
      const a = app(p), gone = list.gone.includes(p), locked = KEEP.test(p);
      const acts = cur === 'off'
        ? [btnx(gone ? 'Pulihkan' : 'Nyalakan', () => act(gone ? 'Pulihkan' : 'Nyalakan', gone ? 'cmd package install-existing' : 'pm enable', p))]
        : locked ? [el('span', 'sx-tag', raw('Penting'))]
        : [btnx('Stop', () => act('Hentikan', 'am force-stop', p)),
          btnx('Matikan', () => act('Matikan', 'pm disable-user --user 0', p, cur === 'system' ? 'Mematikan aplikasi sistem bisa membuat fitur HP rusak.' : '')),
          btnx('Hapus', () => act('Hapus', 'pm uninstall --user 0', p, cur === 'system' ? 'Hanya untuk pengguna ini. Salah pilih bisa membuat HP tidak stabil.' : 'Data aplikasi ikut terhapus.'), 'clx-btn sx-danger')];
      return el('div', 'sx-row', el('div', 'sx-ico', a ? appIcon(a) : raw('A')), el('div', 'sx-txt', el('b', 'adb-cut', raw(a ? a.name : p)), el('small', 'adb-cut', raw(p))), ...acts);
    });
  };
  const paint = () => {
    side.replaceChildren(...PAGES.map(([k, name]) => btn('clx-cat' + (k === cur ? ' on' : ''), () => { cur = k; filter = ''; body.scrollTop = 0; paint(); if (port && !list && k !== 'conn' && k !== 'shell') load(); }, el('span', '', raw(name)))),
      el('div', 'clx-sidefoot', el('small', 'adb-state' + (port ? ' on' : ''), raw(port ? '● Terhubung' : '○ Terputus'))));
    head.replaceChildren(el('h3', '', raw(PAGES.find(p => p[0] === cur)[1])), el('small', 'adb-busy', raw(busy)));
    if (!store.get('adbInstalled', false)) {
      return body.replaceChildren(panel('ADB belum terpasang', 'Unduh lewat Data Tambahan nomor 3.', btnx('Buka Data Tambahan', () => dataOpen(), 'clx-go')));
    }
    if (cur === 'conn') {
      const code = el('input', 'adb-in'); code.inputMode = 'numeric'; code.maxLength = 6; code.placeholder = 'Kode 6 angka';
      return body.replaceChildren(
        panel(status, 'IP 127.0.0.1 (HP ini) dan port dicari otomatis. Sambungkan dipakai kalau sudah pernah dipasangkan.',
          el('div', 'sx-acts', btnx('Mulai hubungkan', () => begin().catch(e => toast(e.message)), 'clx-go'), btnx('Sambungkan', connect))),
        panel('Cara pairing pertama', 'Tekan Mulai hubungkan. Di Opsi pengembang nyalakan Debugging nirkabel, pilih Pasangkan perangkat dengan kode, lalu tarik notifikasi ADB dan masukkan kodenya. Jangan tutup dialog kode.',
          el('div', 'sx-acts', code, btnx('Pasangkan', () => pair(code.value.trim())))));
    }
    if (!port) return body.replaceChildren(panel('Belum terhubung', 'Sambungkan ADB dulu.', btnx('Sambungkan', connect, 'clx-go')));
    if (cur === 'shell') {
      const inp = el('input', 'adb-in wide'); inp.placeholder = 'contoh: getprop ro.product.model'; inp.autocapitalize = 'off'; inp.spellcheck = false;
      inp.onkeydown = e => { if (e.key === 'Enter') runCmd(inp.value); };
      return body.replaceChildren(el('div', 'sx-acts', inp, btnx('Jalankan', () => runCmd(inp.value), 'clx-go')),
        el('div', 'sx-acts', ...[['Baterai', 'dumpsys battery'], ['Layar', 'wm size; wm density'], ['RAM', 'cat /proc/meminfo | head -5'], ['Penyimpanan', 'df -h /data']].map(([n, c]) => btnx(n, () => runCmd(c)))),
        el('pre', 'adb-out', raw(out || 'Hasil perintah muncul di sini.')));
    }
    if (!list) return body.replaceChildren(panel('Daftar aplikasi', 'Muat daftar paket lewat ADB.', btnx('Muat daftar', load, 'clx-go')));
    const holder = el('div', 'adb-list', ...rows()), find = el('input', 'adb-in wide'); find.placeholder = 'Cari nama atau paket'; find.value = filter;
    find.oninput = () => { filter = find.value.toLowerCase(); holder.replaceChildren(...rows()); };
    body.replaceChildren(el('div', 'sx-acts', find, btnx('Muat ulang', load)), holder);
  };
  win.onClose = () => { clearInterval(polling); if (adbWin === win) adbWin = null; };
  paint();
  if (store.get('adbInstalled', false) && store.get('adbPort', 0)) connect();
}
