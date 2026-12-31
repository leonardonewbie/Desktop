'use strict';
/* ---------- Data Tambahan: berkas besar tidak dibawa di APK, diunduh saat dibutuhkan ---------- */
let dataWin = null, dataBusy = '', dataLog = '', dataErr = '';
let adbBusy = false, adbRun = 0, adbPct = null, adbStage = '', adbQueued = false, ocQueued = false, ocPct = null;
/* dua unduhan sama-sama memakai apt di Kali, jadi yang diklik belakangan masuk antrean */
function ocDownload() {
  if (adbBusy || nrBusy) { ocQueued = true; return; }
  dataBusy = 'oc'; ocPct = null; dataLog = ''; dataErr = '';
  native('ocSetup').catch(e => { dataBusy = ''; dataErr = e.message; });
}
function adbDownload() {
  if (nrBusy) return toast('Tunggu pemasangan 9Router selesai');
  if (dataBusy === 'oc') { adbQueued = true; return; }
  const run = ++adbRun;                                   // hasil dari unduhan yang sudah dibatalkan diabaikan
  adbBusy = true; adbPct = null; adbStage = 'Membuka Terminal Kali'; dataErr = '';
  if (typeof adbInstall !== 'function') { adbBusy = false; dataErr = 'Modul ADB tidak termuat di APK ini.'; return; }
  adbInstall((pct, stage) => { if (run === adbRun) { adbPct = pct; adbStage = stage; } })
    .then(() => { if (run === adbRun) adbOpen(); }, e => { if (run === adbRun) dataErr = e.message; })
    .then(() => { if (run !== adbRun) return; adbBusy = false; if (ocQueued) { ocQueued = false; ocDownload(); } });
}
function nrDownload() {
  if (nrBusy || adbBusy || dataBusy === 'oc') return toast('Tunggu unduhan lain selesai');
  nrBusy = true; nrPct = null; nrStage = 'Membuka Terminal Kali'; dataErr = '';
  nrInstall((pct, stage) => { nrPct = pct; nrStage = stage; })
    .then(() => nrOpen(), e => { dataErr = e.message; })
    .then(() => { nrBusy = false; if (ocQueued) { ocQueued = false; ocDownload(); } });
}
const dataBar = (pct, text) => {
  const n = el('div', 'dprog' + (pct === null ? ' wait' : ''), el('i', ''), el('small', '', raw(text + (pct === null ? '' : ' · ' + pct + '%'))));
  if (pct !== null) n.style.setProperty('--p', pct + '%');
  return n;
};
async function dataOpen() {
  if (dataWin && wins.includes(dataWin)) { dataWin.space = space; return focus(dataWin); }
  const win = dataWin = openWin('Data Tambahan', 'down', 560, 380), box = el('div', 'dbox'), log = el('pre', 'klog');
  win.body.append(box);
  let last = '';
  const draw = async () => {
    const st = await native('kaliState').catch(() => ({})), base = await native('termState').catch(() => '');
    log.textContent = dataLog; log.scrollTop = log.scrollHeight;
    const key = [adbBusy, st.ready, st.oc, st.ocrun, st.ocalive, base, dataBusy, dataErr, adbPct, adbStage, adbQueued, ocQueued, ocPct, store.get('adbInstalled', false), nrBusy, nrPct, nrStage, store.get('cfInstalled', false), store.get('nrInstalled', false), (store.get('aiModel', null) || {}).name].join();
    if (key === last) return;
    last = key;
    const row = (name, info, done, action, label, doneLabel) => el('div', 'drow', el('div', 'dtxt', el('b', '', t(name)), el('small', '', t(info))),
      done ? el('span', 'dok', t(doneLabel || 'Terpasang')) : action ? btn('dbtn', action, label) : el('span', 'dwait', t(label)));
    const modelPage = async () => {
      const w2 = openWin('Model AI', 'chip', 520, 400), note = el('div', 'note', 'Memuat daftar model…'), list = el('div', 'mlist');
      w2.body.append(el('div', 'mwrap', note, list));
      let j = null;
      try { j = JSON.parse(await native('ocModels')); note.textContent = ''; }
      catch (e) { note.textContent = 'Gagal: ' + (e.message || e); }
      const cur = store.get('aiModel', null);
      const pick = m => { store.set('aiModel', m); toast('Model: ' + (m ? m.name : 'bawaan server')); closeWin(w2); draw(); };
      const items = [btn('mrow' + (!cur ? ' on' : ''), () => pick(null), el('b', '', 'Bawaan server'), el('span', '', 'Ikut konfigurasi OpenCode'))];
      if (j && j.data) for (const m of j.data) items.push(btn('mrow' + (cur && cur.modelID === m.modelID && cur.providerID === m.providerID ? ' on' : ''),
        () => pick({providerID: m.providerID, modelID: m.modelID || m.id, name: m.name || m.modelID}),
        el('b', '', raw(m.name || m.modelID)), el('span', '', raw(m.providerID + (m.type ? ' · ' + m.type : '')))));
      list.replaceChildren(...items);
    };
    box.replaceChildren(
      el('div', '', t('Sebagian fitur butuh data tambahan. Unduh sekali saja, butuh internet.')),
      row('1. Kali Linux (dasar)', 'Untuk Terminal Kali. Sediakan ruang kosong minimal 2 GB.', st.ready,
        base === 'install' ? null : () => termOpen(), base === 'install' ? 'Mengunduh…' : 'Unduh'),
      (() => {
        // nomor 2 menyatu: status server + model, ketuk barisnya untuk halaman model
        const model = (store.get('aiModel', null) || {}).name || 'Bawaan server';
        const start = () => {
          if (st.oc) native('ocServe').then(p => { toast('Menyalakan server AI di port ' + p + '…'); setTimeout(draw, 1500); }, e => { dataErr = e.message; draw(); });
          else { ocDownload(); draw(); }
        };
        const n = el('div', 'drow' + (st.oc && !dataBusy ? ' tap' : ''),
          el('div', 'dtxt', el('b', '', t('2. OpenCode AI')),
            el('small', '', t(!st.oc ? 'Untuk chat AI karakter. Butuh internet.'
              : st.ocalive && !st.ocrun ? 'Server AI sudah aktif (dari Terminal).' : 'Server AI untuk chat karakter.')),
            st.oc ? el('small', 'dmodel', t('Model') + ': ' + model) : null),
          !st.ready ? el('span', 'dwait', t('Pasang nomor 1 dulu'))
            : dataBusy === 'oc' ? el('span', 'dwait', t('Mengunduh…'))
            : ocQueued ? el('span', 'dwait', raw('Antre…'))
            : !st.oc ? btn('dbtn', start, 'Unduh')
            : st.ocrun ? btn('dbtn off', () => {
              native('ocStop').then(() => { toast('Server AI dimatikan'); setTimeout(draw, 800); }, e => { dataErr = e.message; draw(); });
            }, 'Matikan')
            : btn('dbtn', start, 'Hidupkan'),
          st.oc && !dataBusy ? btn('dchev', () => modelPage(), '›') : null,
          dataBusy === 'oc' ? dataBar(ocPct, 'Memasang OpenCode') : null);
        if (st.oc && !dataBusy) n.onclick = e => { if (!e.target.closest('button')) modelPage(); };
        return n;
      })(),
      (() => {
        const n = row('3. ADB Nirkabel', 'Debugging nirkabel, perintah shell, dan kelola aplikasi. Terhubung ke Terminal Kali.', store.get('adbInstalled', false),
          !st.ready || adbBusy || adbQueued ? null : () => { adbDownload(); draw(); },
          !st.ready ? 'Pasang nomor 1 dulu' : adbBusy ? 'Mengunduh…' : adbQueued ? 'Antre…' : 'Unduh');
        if (adbBusy) n.append(dataBar(adbPct, adbStage),
          btn('dbtn off', () => { adbQueued = false; adbBusy = false; adbPct = null; adbStage = ''; adbCancel(); draw(); }, 'Batalkan'));
        return n;
      })(),
      (() => {
        const n = row('4. 9Router', 'Router AI lokal dengan dasbor di jendela mengambang. Butuh internet.', store.get('nrInstalled', false),
          !st.ready || nrBusy ? null : () => { nrDownload(); draw(); },
          !st.ready ? 'Pasang nomor 1 dulu' : nrBusy ? 'Mengunduh…' : 'Unduh');
        if (nrBusy) n.append(dataBar(nrPct, nrStage), btn('dbtn off', () => { adbCancel(); draw(); }, 'Batalkan'));
        return n;
      })(),
      row('5. Cloudflared Tunnel', 'Membuat URL publik untuk server di HP. Setelah terpasang, ikonnya muncul di desktop.', store.get('cfInstalled', false),
        st.ready ? () => cfInstall() : null, st.ready ? 'Unduh' : 'Pasang nomor 1 dulu'),
      el('div', 'note', 'Ketuk Unduh pada OpenCode sekali, lalu Hidupkan untuk menyalakan server AI, lalu buka chat karakter.'),
      el('div', 'derr', dataErr), log);
  };
  const timer = setInterval(draw, 1000);
  win.onClose = () => clearInterval(timer);
  draw();
}
window.kaliSetupLog = b => {
  dataLog = (dataLog + atob(b).replace(/\x1b\[[0-9;?]*[A-Za-z]/g, '').replace(/\r/g, '\n')).slice(-4000);
  const m = dataLog.match(/(\d{1,3})(?:\.\d+)?%[^%]*$/); if (m) ocPct = Math.min(100, +m[1]);
};
window.kaliSetupDone = err => { dataBusy = ''; dataErr = err; if (adbQueued) { adbQueued = false; adbDownload(); } };
Object.assign(TR.en, {'Data Tambahan': 'Extra Data', 'Terpasang': 'Installed', 'Unduh': 'Download', 'Mengunduh…': 'Downloading…', 'Pasang nomor 1 dulu': 'Install item 1 first',
  'Sebagian fitur butuh data tambahan. Unduh sekali saja, butuh internet.': 'Some features need extra data. Download once, internet required.',
  '1. Kali Linux (dasar)': '1. Kali Linux (base)',
  '2. OpenCode AI': '2. OpenCode AI', 'Untuk chat AI karakter. Butuh internet.': 'For AI character chat. Internet required.',
  'Setelah OpenCode terpasang, nyalakan server OpenCode di Terminal Kali (port 4096) supaya chat AI karakter tersambung.': 'After OpenCode is installed, start the OpenCode server in the Kali terminal (port 4096) so AI character chat can connect.',
  'Untuk Terminal Kali. Sediakan ruang kosong minimal 2 GB.': 'For Terminal Kali. Keep at least 2 GB free.',
  'Untuk aplikasi grafis Kali. Unduhan sekitar 70 MB.': 'For graphical Kali apps. About 70 MB download.',
  'Aplikasi ini butuh data tambahan. Unduh dulu lewat Data Tambahan, lalu ketuk Coba lagi.': 'This app needs extra data. Download it from Extra Data, then tap Try again.',
  'Buka Data Tambahan': 'Open Extra Data',
  'Model AI': 'AI model', 'Pilih': 'Choose', 'Bawaan server': 'Server default', 'Ikut konfigurasi OpenCode': 'Use the OpenCode configuration',
  'Memuat daftar model…': 'Loading models…',
  'Server AI sudah aktif (dari Terminal).': 'AI server is already running (from Terminal).',
  'Tunggu…': 'Please wait…',
  'Ketuk Unduh pada OpenCode sekali, lalu Hidupkan untuk menyalakan server AI, lalu buka chat karakter.':
    'Tap Download on OpenCode once, then Start to turn on the AI server, then open character chat.',
  'Memasang…': 'Installing…',
  'Batalkan': 'Cancel'});
