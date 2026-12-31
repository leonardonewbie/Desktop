'use strict';
/* Admin Panel (jalankan ZIP Node.js) + Cloudflared Tunnel. Proses = sesi shell Kali (termStart) dengan id sendiri. */
(() => {
const logs = {}, views = {}, on = {};                       // per id sesi
const data0 = window.termData, exit0 = window.termExit;
window.termData = (id, b64) => {
  if (id < 9000) return data0(id, b64);
  const s = new TextDecoder().decode(Uint8Array.from(atob(b64), c => c.charCodeAt(0))).replace(/\x1b\[[0-9;?]*[a-zA-Z]|\r/g, '');
  logs[id] = ((logs[id] || '') + s).slice(-12000); views[id] && views[id]();
  if (id === 9101 && /\nCF_(OK|GAGAL)/.test(logs[id])) { const ok = /\nCF_OK/.test(logs[id]); store.set('cfInstalled', ok); stop(9101); toast(ok ? 'Cloudflared terpasang' : 'Pemasangan gagal'); drawDesk(); }
};
window.termExit = id => { if (id < 9000) return exit0(id); on[id] = false; views[id] && views[id](); };
const q = s => "'" + String(s).replace(/'/g, "'\\''") + "'";
const loop = cmd => `while true; do ${cmd}; echo "[berhenti, ulang 5 detik]"; sleep 5; done`;
async function start(id, script) {
  const s = await native('termState');
  if (s !== 'siap' && s !== 'jalan') { toast('Pasang Kali dulu di Data Tambahan'); return false; }
  if (id !== 9101 && !store.get('batAsked', false)) { store.set('batAsked', true); batt(); }
  await native('termClose', {id}).catch(() => {});
  logs[id] = ''; await run('termStart', {id, cols: 100, rows: 30}); on[id] = true;
  setTimeout(() => native('termIn', {id, s: 'stty -echo; clear; ' + script + '\n'}), 1500);
  views[id] && views[id](); return true;
}
function stop(id) { on[id] = false; native('termClose', {id}).catch(() => {}); views[id] && views[id](); }
const batt = () => native('batteryFree').catch(e => toast(e.message));
const battBtn = () => btn('', batt, '🔋 Baterai: Tidak dibatasi');
const keep = (key, v) => { const r = store.get('pnRun', {}); v ? r[key] = 1 : delete r[key]; store.set('pnRun', r); };

const css = el('style'); css.textContent = `
.pn{height:100%;overflow:auto;padding:14px;box-sizing:border-box;background:linear-gradient(160deg,#0f1424,#171d33);color:#e8ecf8;font-size:13px}
.pn h4{margin:12px 0 6px;color:#ffa04d;font-size:11px;letter-spacing:.1em;text-transform:uppercase}
.pn .card{background:#ffffff0a;border:1px solid #ffffff17;border-radius:12px;padding:12px;margin-bottom:10px}
.pn .g{display:grid;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));gap:8px}
.pn label{display:flex;flex-direction:column;gap:3px;color:#9aa6c7;font-size:11px}
.pn input,.pn select{background:#0a0e1a;color:#fff;border:1px solid #ffffff26;border-radius:8px;padding:7px;min-width:0}
.pn input[type=checkbox]{align-self:flex-start;width:18px;height:18px}
.pn button{border:0;border-radius:8px;padding:8px 14px;margin:6px 6px 0 0;background:#2a3454;color:#fff}
.pn button.go{background:#18a866}.pn button.no{background:#d63c55}
.pn pre{background:#05070d;color:#a8f0c0;border-radius:10px;padding:10px;height:170px;overflow:auto;white-space:pre-wrap;word-break:break-all;margin:8px 0}
.pn .dot{display:inline-block;width:9px;height:9px;border-radius:9px;background:#667;margin-right:6px}.pn .dot.up{background:#3ee68a;box-shadow:0 0 8px #3ee68a}`;
document.head.append(css);

const input = (val, ph, type) => { const i = el('input'); if (type) i.type = type; i.value = val || ''; i.placeholder = ph || ''; return i; };
const field = (name, node) => el('label', '', name, node);
/* konsol: status, log, dan kirim input (mis. nomor pairing bot WA) */
function consoleBox(id, extra) {
  const dot = el('i', 'dot'), st = el('span'), pre = el('pre'), inp = input('', 'Ketik input lalu Enter'), link = el('div');
  inp.onkeydown = e => { if (e.key === 'Enter' && on[id]) { native('termIn', {id, s: inp.value + '\n'}); inp.value = ''; } };
  views[id] = () => {
    dot.className = 'dot' + (on[id] ? ' up' : ''); st.textContent = on[id] ? 'BERJALAN' : 'BERHENTI';
    pre.textContent = logs[id] || ''; pre.scrollTop = pre.scrollHeight; extra && extra(link, logs[id] || '');
  };
  views[id]();
  return el('div', 'card', el('div', '', dot, st), link, pre, inp);
}
const single = (key, title, icon, w, h) => {
  if (on['w' + key] && wins.includes(on['w' + key])) { focus(on['w' + key]); return null; }
  return on['w' + key] = openWin(title, icon, w, h);
};

/* ---------- Admin Panel ---------- */
const apps = () => store.get('pnApps', []), save = a => store.set('pnApps', a);
function script(a) {
  const zip = a.zip.replace(roots.internal, '/sdcard'), dir = '/root/panel/' + a.id;
  return `(command -v npm && command -v unzip) >/dev/null || (apt-get update && apt-get install -y nodejs npm unzip); ` +
    `mkdir -p ${dir} && cd ${dir} && { [ -f .ok ] || { unzip -qo ${q(zip)} && touch .ok; }; } && ` +
    `P=$(find . -name package.json -not -path '*/node_modules/*' | awk '{print length($0)" "$0}' | sort -n | head -1 | cut -d' ' -f2-) && ` +
    `cd "$(dirname "\${P:-./x}")" && { [ -d node_modules ] || npm install; } && npm run build --if-present && ` +
    loop(a.cmd || 'npm start');
}
const boot = a => start(a.id, script(a)).then(ok => ok && keep(a.id, 1));
function panel() {
  const win = single('panel', 'Admin Panel', 'term', 700, 440); if (!win) return;
  const box = el('div', 'pn'); win.body.append(box);
  const home = () => {
    const name = input('', 'Bot WhatsApp'), cmd = input('', 'npm start / node index.js'), zip = input('', 'Pilih file .zip'); zip.readOnly = true;
    box.replaceChildren(el('h4', '', 'Server baru'), el('div', 'card', el('div', 'g', field('Nama', name), field('File ZIP', zip), field('Perintah jalan', cmd)),
      btn('', () => pickFile(p => zip.value = p), 'Pilih ZIP'),
      btn('go', () => {
        if (!/\.zip$/i.test(zip.value)) return toast('Pilih file .zip dulu');
        const n = store.get('pnSeq', 9200) + 1; store.set('pnSeq', n);
        save([...apps(), {id: n, name: name.value || 'Server ' + (n - 9200), zip: zip.value, cmd: cmd.value}]); home();
      }, 'Tambah')),
      el('h4', '', 'Daftar server'), ...apps().map(a => el('div', 'card', el('i', 'dot' + (on[a.id] ? ' up' : '')), el('b', '', a.name), el('br'),
        btn('', () => open(a), 'Buka konsol'))));
  };
  const open = a => box.replaceChildren(btn('', home, '‹ Kembali'), el('h4', '', a.name),
    btn('go', () => boot(a), 'Start / Restart'), btn('no', () => { stop(a.id); keep(a.id); }, 'Stop'),
    btn('', () => { stop(a.id); keep(a.id); start(a.id, `rm -rf /root/panel/${a.id}; echo "Dihapus. Tekan Start untuk ekstrak ulang."`); }, 'Bersihkan'), battBtn(),
    btn('', () => ask('Hapus server ini?', null, () => { stop(a.id); keep(a.id); save(apps().filter(x => x.id !== a.id)); home(); }), 'Hapus'),
    consoleBox(a.id));
  home();
}

/* ---------- Cloudflared ---------- */
// [flag, label, contoh | pilihan | true = centang]
const OPT = {
  'Koneksi ke Cloudflare': [['protocol', 'Protokol', ['', 'auto', 'http2', 'quic']], ['edge-ip-version', 'Versi IP edge', ['', 'auto', '4', '6']], ['edge-bind-address', 'Bind IP keluar', 'IP lokal'], ['region', 'Region', ['', 'us']], ['retries', 'Maks. percobaan', '5'], ['grace-period', 'Jeda saat berhenti', '30s']],
  'Server asal (origin)': [['http-host-header', 'Header Host', 'localhost'], ['origin-server-name', 'Nama TLS origin', 'app.local'], ['ca-pool', 'File CA', '/root/ca.pem'], ['no-tls-verify', 'Abaikan verifikasi TLS', true], ['http2-origin', 'HTTP/2 ke origin', true], ['no-chunked-encoding', 'Tanpa chunked', true], ['no-happy-eyeballs', 'Tanpa happy eyeballs', true]],
  'Timeout & keepalive': [['proxy-connect-timeout', 'Timeout konek', '30s'], ['proxy-tls-timeout', 'Timeout TLS', '10s'], ['proxy-tcp-keepalive', 'TCP keepalive', '30s'], ['proxy-keepalive-connections', 'Koneksi keepalive', '100'], ['proxy-keepalive-timeout', 'Timeout keepalive', '1m30s'], ['compression-quality', 'Kompresi (0-3)', '0']],
  'Log & identitas': [['loglevel', 'Level log', ['', 'debug', 'info', 'warn', 'error', 'fatal']], ['transport-loglevel', 'Level log transport', ['', 'debug', 'info', 'warn', 'error']], ['logfile', 'File log', '/root/cf.log'], ['metrics', 'Alamat metrics', 'localhost:2000'], ['label', 'Label konektor', 'hp-ku'], ['tag', 'Tag', 'env=prod']]
};
function cfCmd(c) {
  const f = ['--no-autoupdate'];
  Object.values(OPT).flat().forEach(([k, , k2]) => { const v = c[k]; if (v) f.push('--' + k + (k2 === true ? '' : ' ' + q(v))); });
  if (c.extra) f.push(c.extra);
  if (c.mode === 'token') return `TUNNEL_TOKEN=${q(c.token)} cloudflared tunnel ${f.join(' ')} run`;
  return `cloudflared tunnel ${f.join(' ')} --url ${q((c.scheme || 'http') + '://' + (c.host || 'localhost') + ':' + c.port)}`;
}
const cfBoot = () => start(9100, loop(cfCmd(store.get('cfCfg', {})))).then(ok => ok && keep(9100, 1));
function cloudflared() {
  const win = single('cf', 'Cloudflared Tunnel', 'globe', 720, 460); if (!win) return;
  const c = store.get('cfCfg', {}), box = el('div', 'pn'), nodes = {};
  const make = (k, label, kind) => {
    let n;
    if (Array.isArray(kind)) { n = el('select'); kind.forEach(v => { const o = el('option', '', v || 'bawaan'); o.value = v; n.append(o); }); n.value = c[k] || kind[0]; }
    else if (kind === true) { n = input('', '', 'checkbox'); n.checked = !!c[k]; }
    else n = input(c[k], kind);
    nodes[k] = n; return field(label, n);
  };
  const read = () => { const o = {}; for (const [k, n] of Object.entries(nodes)) o[k] = n.type === 'checkbox' ? n.checked : n.value.trim(); store.set('cfCfg', o); return o; };
  const main = el('div', 'g', make('mode', 'Mode', ['quick', 'token']), make('scheme', 'Skema', ['http', 'https', 'tcp', 'ssh']),
    make('host', 'IP / host', 'localhost'), make('port', 'Port', '3000'), make('token', 'Token tunnel (mode token)', 'eyJ...'));
  nodes.token.type = 'password';
  box.append(el('h4', '', 'Tujuan'), el('div', 'card', main),
    ...Object.entries(OPT).flatMap(([title, list]) => [el('h4', '', title), el('div', 'card', el('div', 'g', ...list.map(o => make(...o))))]),
    el('h4', '', 'Flag tambahan (apa saja dari --help)'), make('extra', '', '--flag nilai'),
    btn('go', () => { const o = read(); if (o.mode === 'token' ? !o.token : !/^\d+$/.test(o.port)) return toast(o.mode === 'token' ? 'Isi token' : 'Isi port angka'); cfBoot(); }, '▶ Start'),
    btn('no', () => { stop(9100); keep(9100); }, '■ Stop'),
    btn('', () => { if (on[9100]) return toast('Stop dulu'); start(9100, 'cloudflared tunnel --help'); }, 'Lihat --help'), battBtn(),
    consoleBox(9100, (link, log) => { const m = log.match(/https:\/\/(?!api\.)[a-z0-9-]+\.trycloudflare\.com/g); link.textContent = m ? 'URL publik: ' + m[m.length - 1] : ''; }));
  win.body.append(box);
}
window.panelOpen = panel; window.cfOpen = cloudflared;
window.cfInstall = () => {
  start(9101, 'U=https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-arm64; ' +
    '(command -v curl >/dev/null || (apt-get update && apt-get install -y curl ca-certificates)) && curl -fL "$U" -o /usr/local/bin/cloudflared && chmod +x /usr/local/bin/cloudflared && cloudflared --version && echo CF_OK || echo CF_GAGAL')
    .then(ok => { if (!ok) return; const w = openWin('Unduh Cloudflared', 'down', 520, 300), b = el('div', 'pn'); w.body.append(b); b.append(consoleBox(9101)); });
};
/* lanjutkan yang belum di-Stop setelah launcher dibuka ulang */
setTimeout(() => {
  const r = store.get('pnRun', {});
  if (r[9100]) cfBoot();
  apps().filter(a => r[a.id]).forEach(boot);
}, 6000);
})();
