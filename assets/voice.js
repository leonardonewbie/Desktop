/* ============================================================================
   Interaksi suara (v1.32)
   - Aktifkan dari panel Widget > kartu "Interaksi suara" (minta izin mikrofon dulu).
   - Ketuk karakter -> dia mendengarkan. Ucapkan: "<nama karakter>, <perintah>".
     Contoh: "Hina, buka TikTok" / "Hina, jam berapa sekarang?" / "Hina, sapa Hoshino".
   - Karakter yang namanya disebut yang membalas lewat balon teks, sambil menjalankan perintahnya.
   - Pengenalan suara: SpeechRecognizer bawaan Android, utamakan mode offline (lihat MainActivity.micListen).
   ============================================================================ */
(() => {
'use strict';
const P = (id, en) => (TR.en[id] = en, id);
const pick = a => a[Math.floor(Math.random() * a.length)];
const API = () => window.PetAPI;

/* ---------- kalimat ---------- */
const S = {
  listen: P('Mendengarkan… sebut namaku, lalu perintahnya.', 'Listening… say my name, then the command.'),
  nothing: P('Aku tidak mendengar apa-apa, Sensei. Ketuk aku lagi ya.', "I didn't hear anything, Sensei. Tap me again."),
  net: P('Pengenalan suara butuh paket bahasa offline atau internet, Sensei.', 'Speech recognition needs an offline language pack or the internet, Sensei.'),
  unavail: P('HP ini belum punya layanan pengenalan suara (aplikasi Google).', 'This phone has no speech recognition service (Google app).'),
  perm: P('Izin mikrofon belum diberikan, Sensei.', 'Microphone permission has not been granted, Sensei.'),
  err: P('Mikrofon bermasalah, coba ketuk aku lagi.', 'The microphone had a problem, tap me again.'),
  stopped: P('Oke, aku berhenti mendengarkan.', "Okay, I've stopped listening."),
  noname: P('Siapa yang Sensei panggil? Sebut nama karakter dulu, misalnya “{0}, buka TikTok”.', 'Who are you calling, Sensei? Say a character name first, for example "{0}, open TikTok".'),
  redirect: P('Itu panggilan untuk {0}~', "That call is for {0}~"),
  empty: P('Ya, Sensei? Mau perintah apa?', 'Yes, Sensei? What would you like me to do?'),
  unknown: P('Hmm, aku belum mengerti “{0}”, Sensei. Coba: “buka TikTok” atau “jam berapa”.', 'Hmm, I don\'t understand "{0}" yet, Sensei. Try: "open TikTok" or "what time is it".'),
  opening: [P('Baik, Sensei! Membuka {0}…', 'Okay, Sensei! Opening {0}…'), P('Siap! {0} segera dibuka.', 'Roger! {0} is opening right away.'), P('Oke, aku bukakan {0}~', "Okay, I'll open {0} for you~")],
  openPage: P('Baik, membuka {0}…', 'Okay, opening {0}…'),
  appNone: P('Aku tidak menemukan aplikasi “{0}”, Sensei.', 'I could not find an app called "{0}", Sensei.'),
  appAsk: P('Maksud Sensei {0} atau {1}? Sebut nama lengkapnya ya.', 'Do you mean {0} or {1}? Please say the full name.'),
  alone: P('Aku sendirian di desktop, Sensei. Tambahkan karakter lain dulu ya.', "I'm alone on the desktop, Sensei. Add another character first."),
  who: P('Aku {0}. Senang menemani Sensei di desktop.', "I'm {0}. Happy to keep Sensei company on the desktop."),
  hi: P('Halo, Sensei! {0} di sini.', 'Hello, Sensei! {0} here.'),
  fine: P('Aku baik-baik saja, Sensei! Sensei sendiri bagaimana?', "I'm doing well, Sensei! How about you?"),
  thanks: P('Sama-sama, Sensei!', "You're welcome, Sensei!"),
  roster: P('Di desktop ada: {0}.', 'On the desktop: {0}.'),
  greetOther: P('Baik, aku sapa {0} ya~', "Okay, I'll say hi to {0}~"),
  greetWho: P('Aku harus menyapa siapa, Sensei? Sebut namanya ya.', 'Who should I greet, Sensei? Say their name.'),
  chatGo: P('Oke, ayo ngobrol!', "Okay, let's chat!"),
  chatGo2: P('Baik, aku ajak {0} ngobrol~', "Okay, I'll chat with {0}~"),
  help: P('Coba: “{0}, buka TikTok”, “{0}, jam berapa?”, “{0}, buka pengaturan”, atau “{0}, sapa {1}”.', 'Try: "{0}, open TikTok", "{0}, what time is it?", "{0}, open settings", or "{0}, say hi to {1}".'),
  dark: P('Tema gelap diaktifkan.', 'Dark theme is on.'),
  light: P('Tema terang diaktifkan.', 'Light theme is on.'),
  glass: P('Mode kaca diaktifkan.', 'Glass mode is on.'),
  hideAll: P('Baik, desktop ditampilkan.', 'Okay, showing the desktop.'),
  screenOff: P('Baik, layar dimatikan. Sampai nanti, Sensei~', 'Okay, turning the screen off. See you, Sensei~'),
  online: P('Paket suara offline belum ada, memakai internet.', 'Offline voice pack not installed, using the internet.')
};
for (const [id, en] of [['Interaksi suara', 'Voice interaction'], ['Aktifkan interaksi suara', 'Turn on voice interaction'], ['Matikan interaksi suara', 'Turn off voice interaction'], ['Contoh perintah', 'Example commands'], ['Perintah suara', 'Voice commands'],
  ['Mati. Butuh izin mikrofon.', 'Off. Needs microphone permission.'], ['Aktif. Ketuk karakter, lalu ucapkan “Nama, perintah”.', 'On. Tap a character, then say "Name, command".'],
  ['Izin mikrofon belum diberikan.', 'Microphone permission not granted.'], ['Layanan pengenalan suara tidak ditemukan di HP ini.', 'No speech recognition service found on this phone.'],
  ['Izinkan akses mikrofon agar kamu bisa berbicara dengan karakter?', 'Allow microphone access so you can talk to the characters?'], ['Izin mikrofon ditolak', 'Microphone permission denied'],
  ['Izin mikrofon diblokir. Buka pengaturan aplikasi untuk mengizinkannya?', 'Microphone permission is blocked. Open the app settings to allow it?'],
  ['Interaksi suara aktif. Ketuk karakter lalu bicara.', 'Voice interaction is on. Tap a character, then speak.'], ['Interaksi suara dimatikan', 'Voice interaction turned off'],
  ['Format: ucapkan nama karakter lalu perintah.', 'Format: say the character name, then the command.'], ['Buka aplikasi', 'Open an app'], ['Buka halaman', 'Open a page'], ['Tanya', 'Ask'], ['Lainnya', 'Other'],
  ['Pengaturan', 'Settings'], ['Menu Mulai', 'Start menu'], ['Widget', 'Widgets'], ['Notifikasi', 'Notifications'], ['Kalender', 'Calendar'], ['Jendela', 'Windows'], ['Komputer Ini', 'This PC'], ['Tempat Sampah', 'Recycle Bin'],
  ['Mode offline dipakai bila paket bahasa Indonesia sudah terpasang di HP (Setelan Google > Suara > Pengenalan suara offline). Kalau belum, otomatis memakai internet.', 'Offline mode is used when the language pack is installed on the phone (Google settings > Voice > Offline speech recognition). Otherwise the internet is used.']]) TR.en[id] = en;

/* ---------- status ---------- */
const V = {on: store.get('voice', false), granted: false, available: true, pet: null, state: 'idle', timer: 0, reqAt: 0, wantOn: false, noted: false, retried: false};
const enabled = () => V.on && V.granted;
async function sync() {
  try {
    const s = await native('micState'); if (!s) return false;
    const ch = V.granted !== !!s.granted || V.available !== (s.available !== false);
    V.granted = !!s.granted; V.available = s.available !== false; return ch;
  } catch (e) { return false; }
}
const redraw = () => { if ($('#widgets').classList.contains('show') && window.drawWidgets) drawWidgets(); };

/* ---------- teks ---------- */
const norm = s => String(s || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/[^a-z0-9\s]/g, ' ').replace(/\s+/g, ' ').trim();
const comp = s => norm(s).replace(/ /g, '');
function lev(a, b) {
  if (a === b) return 0; if (!a.length) return b.length; if (!b.length) return a.length;
  let prev = Array.from({length: b.length + 1}, (_, i) => i);
  for (let i = 1; i <= a.length; i++) {
    const cur = [i];
    for (let j = 1; j <= b.length; j++) cur[j] = Math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1));
    prev = cur;
  }
  return prev[b.length];
}
const lim = n => n <= 3 ? 0 : n <= 5 ? 1 : 2;

/* ---------- mengenali nama karakter di ucapan ---------- */
function aliasesOf(p) {
  const base = norm(API().baseName(p.cfg)), set = new Set();
  if (base) { set.add(base); set.add(base.split(' ')[0]); }
  return [...set].filter(Boolean);
}
/** cari nama salah satu karakter di ucapan (toleran salah dengar). Hasil: {pet, from, len} atau null */
function findPet(text, cands, prefer) {
  const tok = norm(text).split(' ').filter(Boolean); let best = null;
  for (const p of cands) {
    for (const al of aliasesOf(p)) {
      const w = al.split(' ').length;
      for (let i = 0; i + w <= tok.length; i++) {
        const seg = tok.slice(i, i + w).join(' '), d = lev(seg.replace(/ /g, ''), al.replace(/ /g, ''));
        if (d > lim(al.replace(/ /g, '').length)) continue;
        const sc = d * 10 + (i <= 2 ? 0 : 5) + i + (p === prefer ? -.05 : 0);     // nama yang disebut paling awal menang
        if (!best || sc < best.sc) best = {pet: p, from: i, len: w, sc, tok};
      }
    }
  }
  return best;
}
const without = (hit, extra) => {
  const t = hit.tok.slice(); t.splice(hit.from, hit.len);
  let c = t.join(' ');
  for (let k = 0; k < 3; k++) c = c.replace(/^(hei|hey|hai|halo|hallo|oke|ok|okay|tolong|coba|eh|nah|please|ayo|yuk)\s+/, '');
  return c.replace(/\s+(dong|donk|ya|yah|deh|nih|sih|please|sekarang|aja|saja|yuk)$/, '').trim();
};

/* ---------- mencari aplikasi ---------- */
const SYN = [['kamera', 'camera'], ['galeri', 'gallery', 'foto', 'photos'], ['kalkulator', 'calculator'], ['telepon', 'phone', 'dialer', 'telpon'], ['pesan', 'messages', 'sms'], ['jam', 'clock'], ['musik', 'music'], ['catatan', 'notes'], ['peta', 'maps'], ['wa', 'whatsapp'], ['yt', 'youtube'], ['ig', 'instagram'], ['fb', 'facebook'], ['ff', 'free fire'], ['tele', 'telegram'], ['terminal', 'termux'], ['chrome', 'browser', 'peramban']];
function queries(q) { const out = new Set([q]); for (const g of SYN) if (g.some(x => comp(x) === comp(q))) g.forEach(x => out.add(x)); return [...out]; }
function scoreApp(q, name) {
  const cq = comp(q), cn = comp(name); if (!cq || !cn) return 0;
  if (cn === cq) return 100;
  if (cn.startsWith(cq) && cq.length >= 3) return 85;
  if (cq.startsWith(cn) && cn.length >= 3) return 80;
  if (cn.includes(cq) && cq.length >= 3) return 70;
  if (cq.includes(cn) && cn.length >= 4) return 65;
  const qt = norm(q).split(' ').filter(w => w.length > 1);
  if (qt.length > 1 && qt.every(w => cn.includes(w))) return 60;
  const d = lev(cq, cn); if (cq.length >= 4 && d <= Math.max(1, Math.floor(cq.length * .25))) return 50 - d;
  const fw = comp(norm(name).split(' ')[0]); if (fw.length >= 4 && cq.length >= 4 && lev(cq, fw) <= 1) return 48;
  return 0;
}
function findApp(q) {
  const list = apps.map(a => ({a, s: Math.max(...queries(q).map(x => scoreApp(x, a.name)))})).filter(x => x.s >= 45).sort((x, y) => y.s - x.s || x.a.name.length - y.a.name.length);
  if (!list.length) return {none: true};
  const top = list[0], same = list.filter(x => x.s === top.s && comp(x.a.name) !== comp(top.a.name));
  if (top.s < 85 && top.s >= 45 && same.length) return {ask: [top.a, same[0].a]};
  return {app: top.a};
}

/* ---------- halaman & pengaturan ---------- */
const sub = label => {            // buka Pengaturan lalu ketuk barisnya (teks dicocokkan dalam bahasa aktif)
  panels(); settings();
  setTimeout(() => {
    const row = [...document.querySelectorAll('.set .setrow')].find(x => { const b = x.querySelector('b'); return b && [label, t(label)].includes(b.textContent.trim()); });
    if (row) row.click();
  }, 140);
};
const phone = page => () => { panels(); run('settings', {page}); };
const setP = k => () => { panels(); settings(k); };
const PAGES = [
  [/^(mulai|menu|start|menu mulai|start menu|menu start|semua aplikasi|daftar aplikasi|all apps)$/, 'Menu Mulai', () => { if (panels('start')) drawStart(); }],
  [/^(widget|widgets|panel widget|karakter)$/, 'Widget', () => { if (panels('widgets')) drawWidgets(); }],
  [/^(notifikasi|pemberitahuan|riwayat notifikasi|notifications?)$/, 'Notifikasi', () => { if (panels('nhist')) nPanel(); }],
  [/^(kalender|calendar)$/, 'Kalender', () => { month = new Date(); if (panels('calendar')) drawCalendar(); }],
  [/^(pengaturan cepat|quick settings|panel cepat)$/, 'Pengaturan cepat', () => { if (panels('quick')) refreshStatus().then(drawQuick); }],
  [/^(tugas|task view|jendela terbuka|panel jendela|jendela|windows?)$/, 'Jendela', () => { if (panels('tasks')) drawTasks(); }],
  [/^(personalisasi|pengaturan|setelan|settings|pengaturan launcher|setelan launcher|personalization)$/, 'Pengaturan', () => { panels(); settings(); }],
  [/^(pengaturan |setelan )?(latar belakang|latar|wallpaper|background)$/, 'Latar belakang', () => sub('Latar belakang')],
  [/^(pengaturan |setelan )?(warna|warna aksen|tema|theme|colors?)$/, 'Warna', () => sub('Warna')],
  [/^(pengaturan |setelan )?(kunci layar|lock screen)$/, 'Kunci layar', setP('lock')],
  [/^(pengaturan |setelan )?(ikon desktop|ukuran ikon|icon size)$/, 'Ikon desktop', () => sub('Ikon desktop')],
  [/^(pengaturan |setelan )?(layar|layar mati otomatis|screen)$/, 'Layar', () => sub('Layar')],
  [/^(pengaturan |setelan )?(kursor|cursor)$/, 'Kursor', () => sub('Kursor')],
  [/^(pengaturan |setelan )?(taskbar|bilah tugas)$/, 'Taskbar', () => sub('Taskbar')],
  [/^(pengaman charger|alarm charger|charger guard|pengaman baterai|pengaturan charger)$/, 'Pengaman charger', setP('guard')],
  [/^(pengaturan |setelan )?(akun|account|profil)$/, 'Akun', setP('account')],
  [/^(pengaturan |setelan )?(bahasa|waktu dan bahasa|language)$/, 'Waktu & bahasa', setP('lang')],
  [/^(penginstal aplikasi|app installer|installer|pasang aplikasi web)$/, 'Penginstal Aplikasi', setP('apps')],
  [/^(pengaturan |setelan )?(wifi|wi fi)$/, 'Wi-Fi', phone('wifi')],
  [/^(pengaturan |setelan )?bluetooth$/, 'Bluetooth', phone('bluetooth')],
  [/^(pengaturan |setelan )?(display|tampilan|kecerahan|brightness)$/, 'Tampilan', phone('display')],
  [/^(pengaturan |setelan )?(suara|sound|volume)$/, 'Suara', phone('sound')],
  [/^(mode pesawat|pesawat|airplane( mode)?)$/, 'Mode pesawat', phone('airplane')],
  [/^(pengaturan |setelan )?(aksesibilitas|accessibility)$/, 'Aksesibilitas', phone('access')],
  [/^(pengaturan |setelan )?(privasi|privacy)$/, 'Privasi', phone('privacy')],
  [/^(tentang ponsel|tentang hp|about phone)$/, 'Tentang ponsel', phone('about')],
  [/^(tanggal dan waktu|tanggal waktu hp|date and time)$/, 'Tanggal & waktu', phone('date')],
  [/^(pengaturan|setelan) (hp|ponsel|android)$|^android settings$/, 'Pengaturan HP', () => { panels(); run('settings', {}); }],
  [/^(komputer ini|this pc|file explorer|file manager|penjelajah file|penyimpanan|berkas|file|files|folder)$/, 'Komputer Ini', () => { panels(); explorer('pc:'); }],
  [/^(tempat sampah|sampah|recycle bin|trash)$/, 'Tempat Sampah', () => { panels(); explorer('trash:'); }]
];

/* ---------- memahami perintah ---------- */
const OPEN = /^(?:buka(?:kan|in)?|jalankan|jalanin|mulai(?:kan)?|nyalakan|hidupkan|open|launch|run|start|show)\s+(?:aplikasi |apk |app |program |menu |halaman |jendela |panel )?(.+)$/;
function interpret(cmd, ctx) {
  const {p, all} = ctx, me = API().callName(p), others = all.filter(q => q !== p);
  const lines = API().lines;
  let m;
  const say = (text, act, o = {}) => ({say: text, act, ...o});
  if (!cmd) return say(t(S.empty), null, {ms: 3000});

  /* membuka aplikasi / halaman */
  if ((m = OPEN.exec(cmd))) {
    const what = m[1].trim();
    const pg = PAGES.find(x => x[0].test(what));
    if (pg) return say(tf(S.openPage, t(pg[1])), pg[2]);
    const r = findApp(what);
    if (r.app) return say(tf(pick(S.opening), r.app.name), () => launch(r.app.pkg));
    if (r.ask) return say(tf(S.appAsk, r.ask[0].name, r.ask[1].name), null, {ms: 5200});
    return say(tf(S.appNone, what), null, {ms: 4200});
  }
  /* menyapa / mengobrol dengan karakter lain */
  if ((m = /^(?:sapa(?:in|kan)?|salam(?:kan)?|say hi to|greet|bilang halo (?:ke|sama|pada)|panggil)(?:\s+(.*))?$/.exec(cmd))) {
    if (!others.length) return say(t(S.alone), null, {ms: 4200});
    const hit = m[1] ? findPet(m[1], others, null) : null;
    if (!hit) return say(t(S.greetWho), null, {ms: 3600});
    return say(tf(S.greetOther, API().callName(hit.pet)), () => API().chat([p, hit.pet], {topic: false}), {delay: 1500});
  }
  if ((m = /^ajak\s+(.+?)\s+(?:ngobrol|mengobrol|bicara|berdiskusi|diskusi)$/.exec(cmd)) && others.length) {
    const hit = findPet(m[1], others, null);
    if (hit) return say(tf(S.chatGo2, API().callName(hit.pet)), () => API().chat([p, hit.pet]), {delay: 1500});
  }
  if ((m = /^(?:(?:ngobrol|mengobrol|bicara|berbicara|bercakap|bercakap cakap|berdiskusi|diskusi|ngomong|chat|talk|discuss)(?:\s+(?:dengan|sama|bareng|ke|kepada|with|to))?(?:\s+(.*))?|(?:kalian|semua|bertiga)\s.*(?:ngobrol|mengobrol|bicara|berdiskusi|diskusi))$/.exec(cmd))) {
    if (!others.length) return say(t(S.alone), null, {ms: 4200});
    const hit = m[1] ? findPet(m[1], others, null) : null;
    const group = hit ? [p, hit.pet] : [p, ...others.sort(() => Math.random() - .5)];
    return say(hit ? tf(S.chatGo2, API().callName(hit.pet)) : t(S.chatGo), () => API().chat(group), {delay: 1500});
  }
  /* pertanyaan */
  if (/(?:jam|pukul) berapa|sebutkan (?:jam|waktu)|jam sekarang|waktu sekarang|sekarang jam|^jam$|what time|current time|the time/.test(cmd)) return say(lines.time(), null, {ms: 4200});
  if (/(?:tanggal|hari) (?:berapa|apa)|tanggal sekarang|tanggal hari ini|hari ini hari apa|what(?:'s| is)? (?:the )?(?:date|day)|today s date/.test(cmd)) return say(lines.date(), null, {ms: 4200});
  if (/baterai|batre|battery|sisa daya|daya (?:hp|ponsel)/.test(cmd)) return say(lines.bat(), null, {ms: 4200});
  if (/siapa (?:kamu|namamu|nama kamu)|nama kamu|kamu siapa|who are you/.test(cmd)) return say(tf(S.who, me), null, {ms: 4200});
  if (/siapa saja|siapa aja|daftar karakter|who is here/.test(cmd)) return say(tf(S.roster, all.map(q => API().callName(q)).join(', ')), null, {ms: 4600});
  if (/apa kabar|how are you|kabarmu/.test(cmd)) return say(t(S.fine), null, {ms: 4200});
  if (/terima kasih|makasih|thanks?|thank you/.test(cmd)) return say(t(S.thanks), null, {ms: 3000});
  if (/bantuan|help|bisa apa|perintah apa|apa saja yang bisa/.test(cmd)) return say(tf(S.help, me, others.length ? API().callName(others[0]) : 'Hoshino'), null, {ms: 7000});
  /* perintah sistem */
  if (/^(?:tampilkan desktop|show desktop|minimalkan (?:semua )?(?:jendela|window)s?|sembunyikan (?:semua )?jendela|tutup (?:semua )?jendela)$/.test(cmd)) return say(t(S.hideAll), () => $('#bShow').click());
  if (/^(?:matikan layar|layar mati|mode layar mati|screen off|turn off (?:the )?screen|kunci layar|kunci hp|lock (?:the )?(?:screen|phone))$/.test(cmd)) return say(t(S.screenOff), () => sleepNow(), {delay: 1400});
  if (/(?:tema|mode) (?:gelap|dark)|(?:gelap|dark) mode|dark theme/.test(cmd)) return say(t(S.dark), () => setThemeMode('dark'));
  if (/(?:tema|mode) (?:terang|light)|(?:terang|light) mode|light theme/.test(cmd)) return say(t(S.light), () => setThemeMode('light'));
  if (/(?:tema|mode) (?:kaca|kaca|glass)|(?:kaca|glass) mode|glass theme/.test(cmd)) return say(t(S.glass), () => setThemeMode('glass'));
  /* basa-basi */
  if (/^(?:halo|hai|hallo|hello|hi|hey|hei|pagi|siang|sore|malam|selamat (?:pagi|siang|sore|malam))$/.test(cmd)) return say(tf(S.hi, me) + ' ' + lines.tod(), null, {ms: 5200});
  return {say: tf(S.unknown, cmd), ai: cmd};
}

/* ---------- alur mendengarkan ---------- */
function mark(on) { const p = V.pet; if (p && p.hit) p.hit.classList.toggle('listen', on); }
function stopUi() { clearTimeout(V.timer); mark(false); V.state = 'idle'; }
function stopListen() { const p = V.pet; stopUi(); native('micStop').catch(() => {}); return p; }
function startListen(p) {
  V.pet = p; V.state = 'listen'; V.retried = false;
  native('speakStop').catch(() => {});
  if (API().endChat) API().endChat();
  mark(true);
  API().say(p, t(S.listen), 20000, 3);
  clearTimeout(V.timer); V.timer = setTimeout(() => { if (V.state === 'listen') fail('nothing'); }, 17000);
  native('micListen', {lang: LANG === 'en' ? 'en-US' : 'id-ID', offline: true}).catch(() => fail('err'));
}
function tap(p) {
  if (!enabled()) return false;
  if (V.state === 'listen') {
    if (V.pet === p) { stopListen(); API().say(p, t(S.stopped), 2000, 3); return true; }
    stopUi();                       // pindah ke karakter lain: recognizer lama dimatikan oleh micListen berikutnya (hindari balapan micStop/micListen)
  }
  startListen(p); return true;
}
function fail(kind) {
  const p = V.pet; stopUi(); native('micStop').catch(() => {});
  if (kind === 'perm') { V.granted = false; redraw(); }
  if (p && !p.dead) API().say(p, t(S[kind] || S.err), 4200, 3);
}
function respond(p, r) {
  if (!p || p.dead) return;
  if (r.ai) return aiReply(p, r.ai);
  if (p.st === 'sleep') API().wake(p, performance.now());
  API().say(p, r.say, r.ms || 3800, 3); API().perk(p);
  if (r.act) setTimeout(() => { try { r.act(); } catch (e) { toast(e.message || String(e)); } }, r.delay ?? 900);
}
/* Kalimat yang bukan perintah dikirim ke AI (server OpenCode), jawabannya diucapkan karakter. */
function aiReply(p, text) {
  if (!window.aiAsk) return API().say(p, tf(S.unknown, text), 5200, 3);
  API().say(p, '…', 15000, 3);
  window.aiAsk(API().callName(p), text).then(r => {
    if (!p || p.dead) return;
    const out = r || '(tidak ada jawaban)';
    API().say(p, out, Math.max(4200, Math.min(12000, out.length * 80)), 3); API().perk(p);
    native('speak', {text: out, lang: LANG === 'en' ? 'en' : 'id'}).catch(() => {});
  }, e => { if (p && !p.dead) API().say(p, 'AI: ' + ((e && e.message) || e), 5200, 3); });
}
function handle(alts) {
  const tapped = V.pet, all = API().all();
  alts = alts.filter(a => a && a.trim());
  if (!alts.length || !tapped || tapped.dead) return fail('nothing');
  let hit = null, text = alts[0];
  for (const a of alts) { const h = findPet(a, all, tapped); if (h) { hit = h; text = a; break; } }
  if (!hit && all.length === 1) hit = {pet: all[0], from: -1, len: 0, tok: norm(alts[0]).split(' ')};      // satu karakter saja: nama boleh tidak disebut
  if (!hit) return API().say(tapped, tf(S.noname, API().callName(tapped)), 5200, 3);
  const cmd = hit.from < 0 ? without({tok: hit.tok, from: 0, len: 0}) : without(hit);
  const p = hit.pet, r = interpret(cmd, {p, all});
  if (p !== tapped && !tapped.dead) { API().say(tapped, tf(S.redirect, API().callName(p)), 2200, 3); setTimeout(() => respond(p, r), 1000); }
  else respond(p, r);
}
window.onVoice = (type, data) => {
  const cv = window.chatVoice;                 // mikrofon di jendela Chat AI
  if (cv && cv.on && cv.handle && cv.handle(type, data)) return;
  if (V.state !== 'listen') return;
  const p = V.pet;
  if (type === 'ready') { if (data === 'online' && !V.noted) { V.noted = true; toast(S.online); } }
  else if (type === 'partial') { if (data && p) API().say(p, '🎤 ' + data, 20000, 3); }
  else if (type === 'final') { let a = []; try { a = JSON.parse(data); } catch (e) {} stopUi(); handle(a); }
  else if (type === 'error') {
    const c = +data;
    if (c === 8 && !V.retried) { V.retried = true; native('micStop').catch(() => {}); setTimeout(() => { if (V.state === 'listen') native('micListen', {lang: LANG === 'en' ? 'en-US' : 'id-ID', offline: true}).catch(() => fail('err')); }, 700); return; }
    fail(c === 6 || c === 7 ? 'nothing' : c === 9 ? 'perm' : c === -1 ? 'unavail' : [1, 2, 4, 12, 13].includes(c) ? 'net' : 'err');
  }
};

/* ---------- izin & kartu pengaturan ---------- */
async function enable() {
  await sync();
  if (!V.available) { toast(S.unavail); return redraw(); }
  if (V.granted) { V.on = true; store.set('voice', true); toast('Interaksi suara aktif. Ketuk karakter lalu bicara.'); return redraw(); }
  ask('Izinkan akses mikrofon agar kamu bisa berbicara dengan karakter?', null, () => { V.reqAt = Date.now(); V.wantOn = true; native('micAsk').catch(() => {}); });
}
function disable() { V.on = false; store.set('voice', false); if (V.state === 'listen') stopListen(); toast('Interaksi suara dimatikan'); redraw(); }
window.onMicPerm = ok => {
  V.granted = !!ok;
  if (V.wantOn) {
    if (ok) { V.on = true; store.set('voice', true); toast('Interaksi suara aktif. Ketuk karakter lalu bicara.'); }
    else {
      toast('Izin mikrofon ditolak');
      if (Date.now() - V.reqAt < 700) ask('Izin mikrofon diblokir. Buka pengaturan aplikasi untuk mengizinkannya?', null, () => run('appInfo', {pkg: 'id.desk.launcher'}));   // sistem menolak langsung = sudah diblokir
    }
  }
  V.wantOn = false; redraw();
};
function help() {
  const win = openWin('Perintah suara', 'widgets', 460, 340), nm = (API().all()[0] && API().callName(API().all()[0])) || 'Hina';
  const row = (k, v) => el('div', 'spec', el('span', '', raw(k)), el('em', '', v));
  win.body.append(el('div', 'petinfo vhelp', el('div', 'dw-sub', 'Format: ucapkan nama karakter lalu perintah.'),
    el('b', '', 'Buka aplikasi'), row(nm + ', buka TikTok', 'Buka aplikasi mana pun'), row(nm + ', jalankan Gemini', ''),
    el('b', '', 'Buka halaman'), row(nm + ', buka pengaturan', 'Personalisasi'), row(nm + ', buka wallpaper', 'Latar belakang'), row(nm + ', buka Wi-Fi / Bluetooth', ''), row(nm + ', buka menu mulai / widget / kalender', ''), row(nm + ', buka komputer ini / tempat sampah', ''),
    el('b', '', 'Tanya'), row(nm + ', jam berapa sekarang?', ''), row(nm + ', hari apa / tanggal berapa?', ''), row(nm + ', baterai berapa persen?', ''),
    el('b', '', 'Lainnya'), row(nm + ', sapa ' + (API().all()[1] ? API().callName(API().all()[1]) : 'Hoshino'), 'Karakter lain dihampiri dan disapa'), row(nm + ', ngobrol sama yang lain', ''), row(nm + ', tema gelap / tema terang', ''), row(nm + ', tampilkan desktop', ''), row(nm + ', matikan layar', ''),
    el('div', 'dw-sub', 'Mode offline dipakai bila paket bahasa Indonesia sudah terpasang di HP (Setelan Google > Suara > Pengenalan suara offline). Kalau belum, otomatis memakai internet.')));
}
window.voiceCard = () => {
  sync().then(ch => { if (ch) redraw(); });
  const st = !V.available ? 'Layanan pengenalan suara tidak ditemukan di HP ini.' : enabled() ? 'Aktif. Ketuk karakter, lalu ucapkan “Nama, perintah”.' : V.on && !V.granted ? 'Izin mikrofon belum diberikan.' : 'Mati. Butuh izin mikrofon.';
  return el('div', 'card', el('b', '', 'Interaksi suara'), el('div', 'dw-sub', st),
    btn(V.on ? '' : 'primary', () => (V.on ? disable() : enable()), V.on ? 'Matikan interaksi suara' : 'Aktifkan interaksi suara'),
    btn('', () => { panels(); help(); }, 'Contoh perintah'));
};

window.Voice = {enabled, busy: () => V.state === 'listen', tap, gone: p => { if (V.pet === p && V.state === 'listen') stopListen(); }};
/* Dipakai chat AI: jalankan satu perintah suara tanpa mikrofon (mis. "buka pengaturan", "tema gelap"). */
window.voiceCommand = text => {
  const all = API().all(), p = all[0] || null;
  if (!p) { toast('Butuh karakter di desktop untuk menjalankan aksi'); return ''; }
  const r = interpret(norm(text), {p, all});
  if (r && r.act) { try { r.act(); } catch (e) { toast(e.message || String(e)); } }
  return r ? r.say : '';
};
setTimeout(sync, 900);
})();
