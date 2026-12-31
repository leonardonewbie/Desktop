/* ---------- kunci layar milik launcher (bukan kunci layar Android) ---------- */
Object.assign(TR.en, {'Kunci layar': 'Lock screen', 'Tampilan kunci layar launcher': 'Launcher lock screen', 'Aktif': 'On', 'Mati': 'Off',
  'Usap ke atas': 'Swipe up', 'Kata sandi': 'Password', 'Ketuk 1x': 'Tap once', 'Usap ke atas untuk membuka': 'Swipe up to unlock',
  'Ketuk untuk membuka': 'Tap to unlock', 'Masukkan kata sandi': 'Enter password', 'Kata sandi salah': 'Wrong password',
  'Buka': 'Open', 'Batal': 'Cancel', 'Simpan': 'Save', 'Wallpaper kunci layar': 'Lock screen wallpaper', 'Foto atau video': 'Photo or video',
  'Samakan dengan desktop': 'Same as desktop', 'Ubah kata sandi': 'Change password', 'Pratinjau kunci layar': 'Preview lock screen', 'Mengisi daya': 'Charging', 'Penuh': 'Full'});

let lockOn = false, lockClock = 0;
function lockShown() { return lockOn; }
const lockEnabled = () => store.get('lockOn', true);
const lockMode = () => store.get('lockMode', 'swipe');   // swipe | pass | tap

function lockBehind(on) { for (const s of ['#desk', '#bar', '#start', '#quick', '#calendar', '#widgets', '#tasks']) $(s).inert = on; }


/* Halaman pengaturan jam kunci layar: pratinjau wallpaper + jam yang bisa digeser & diukur. */
function lockClockPage(again) {
  const win = openWin('Posisi jam', 'clock', 640, 440);
  let c = Object.assign({x: 50, y: 10, s: 1}, store.get('lockClock', null) || {});
  const prev = el('div', 'lcprev'), clk = el('div', 'lcpclock', '12:45');
  prev.style.aspectRatio = innerWidth + ' / ' + innerHeight;
  const path = store.get('lockMedia', '') || store.get('media', '');
  if (path) {
    const bg = el('div', 'lcpbg');
    bg.style.background = "url('" + url('still', {path, w: 1280}) + "') center/cover no-repeat";
    prev.append(bg);
  }
  prev.append(clk);
  const size = el('input'), sizeV = el('b', '');
  size.type = 'range'; size.min = 50; size.max = 260; size.step = 5;
  const paint = () => {
    clk.style.left = c.x + '%'; clk.style.top = c.y + '%';
    clk.style.fontSize = Math.max(18, (prev.clientHeight || 220) * .2) + 'px';
    clk.style.transform = 'translate(-50%,-50%) scale(' + c.s + ')';
    size.value = Math.round(c.s * 100); sizeV.textContent = Math.round(c.s * 100) + '%';
  };
  size.oninput = () => { c.s = +size.value / 100; paint(); };
  clk.addEventListener('pointerdown', e => {
    e.preventDefault();
    try { clk.setPointerCapture(e.pointerId); } catch (x) { }
    const mv = ev => {
      const r = prev.getBoundingClientRect();
      c.x = Math.max(4, Math.min(96, (ev.clientX - r.left) / r.width * 100));
      c.y = Math.max(4, Math.min(96, (ev.clientY - r.top) / r.height * 100));
      paint();
    };
    const up = () => { clk.removeEventListener('pointermove', mv); clk.removeEventListener('pointerup', up); clk.removeEventListener('pointercancel', up); };
    clk.addEventListener('pointermove', mv); clk.addEventListener('pointerup', up); clk.addEventListener('pointercancel', up);
  });
  win.body.append(el('div', 'mwrap',
    el('div', 'note', 'Geser jam di pratinjau dan atur ukurannya. Posisi mengikuti wallpaper kunci layar.'),
    prev,
    el('div', 'lcsize', el('span', '', 'Ukuran'), size, sizeV),
    el('div', 'lcbtns',
      btn('primary', () => { store.set('lockClock', c); toast('Posisi jam disimpan'); closeWin(win); if (again) again(); }, 'Simpan'),
      btn('', () => { c = {x: 50, y: 10, s: 1}; paint(); }, 'Atur ulang'),
      btn('', () => closeWin(win), 'Batal'))));
  paint();
}

function lockShow() {
  if (lockOn) return;
  lockOn = true;
  panels(); $('#menu').style.display = 'none'; $('#modal').style.display = 'none';
  if (document.activeElement) document.activeElement.blur();
  killWall(); lockBehind(true);

  const box = el('div'); box.id = 'lock';
  const path = store.get('lockMedia', '') || store.get('media', '');
  box.style.background = WALLS[store.get('wall', 0)] || 'var(--wall)';   // warna dasar selalu ada: lock screen tidak pernah transparan walau wallpaper gagal dimuat
  let bg = null;
  const base = box.style.background;
  let nat = !!(path && window.Native && !nativeFail && !isHemat() && VID.includes(ext(path)));   // video diputar native di belakang halaman
  const natSet = on => {
    document.documentElement.classList.toggle('lockv', on);     // sembunyikan desktop supaya video di belakang terlihat
    box.style.background = on ? 'transparent' : base;
  };
  const loadBg = n => {                                                  // coba lagi beberapa kali (izin penyimpanan bisa belum siap saat app baru dibuka), sama seperti wallpaper desktop
    if (!path || !lockOn || bg || nat) return;
    if (isHemat() && VID.includes(ext(path))) { const i = el('img'); i.className = 'lbg'; i.src = url('still', {path, w: 1920}); i.onerror = () => i.remove(); bg = i; box.prepend(i); return; }   // Mode hemat: gambar diam
    const m = media(path, n || undefined); m.className = 'lbg'; bg = m;
    m.onerror = () => {
      m.remove(); if (bg === m) bg = null;
      if (n < 2) setTimeout(() => loadBg(n + 1), 800 * (n + 1));
      else if (lockOn && !bg) { const i = el('img'); i.className = 'lbg'; i.src = url('still', {path, w: 1920}); i.onerror = () => i.remove(); bg = i; box.prepend(i); }   // cadangan: gambar diam
    };
    box.prepend(m);
  };
  window.lockWallFail = () => { nat = false; natSet(false); nativeWall('').catch(() => {}); loadBg(0); };
  window.lockBgRetry = () => { if (lockOn && path && !bg) loadBg(0); };

  const time = el('div', 'ltime'), date = el('div', 'ldate'), bpct = el('b', ''), bsub = el('small', ''), batt = el('div', 'lbatt', el('div', 'lring', bpct), bsub);
  const draw = () => {
    const n = new Date();
    const [h, min, ap] = fmtTime(n).split(/[: ]/);
    time.replaceChildren(el('span', '', h), el('i', '', ':'), el('span', 'lmin', min), ap ? el('small', '', ap) : '');
    date.textContent = n.toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long'});
    const lv = stat.battery;
    batt.hidden = lv === undefined;
    if (!batt.hidden) {
      batt.style.setProperty('--lv', lv);
      batt.classList.toggle('charging', !!stat.charging);
      batt.classList.toggle('low', lv <= 20 && !stat.charging);
      bpct.textContent = lv + '%';
      bsub.textContent = stat.charging ? (lv >= 100 ? t('Penuh') : t('Mengisi daya')) : '';
    }
  };
  const style = store.get('lockFont', 'modern');
  draw(); lockClock = setInterval(draw, 1000);

  const mode = lockMode();
  const hint = el('div', 'lhint', el('i', mode === 'tap' ? 'dot' : 'up'),
    el('span', '', mode === 'tap' ? 'Ketuk untuk membuka' : 'Usap ke atas untuk membuka'));
  const clock = el('div', 'lclock f-' + style, time, date);
  {                                                       // posisi & ukuran jam yang disimpan
    const c = store.get('lockClock', null);
    if (c) {
      clock.style.left = c.x + '%'; clock.style.top = c.y + '%';
      clock.style.transform = 'translate(-50%,-50%) scale(' + (c.s || 1) + ')';
    }
  }
  const front = el('div', 'lfront', clock, hint);
  box.append(el('div', 'lshade'), front, batt);

  let auth = null, fails = 0, until = 0;
  const openAuth = () => {
    if (auth) return;
    const input = el('input'), msg = el('div', 'lmsg');
    input.type = 'password'; input.maxLength = 64; input.placeholder = t('Masukkan kata sandi'); input.autocomplete = 'off';
    let busy = false;
    const submit = async () => {
      if (busy || !input.value) return;
      const wait = Math.ceil((until - Date.now()) / 1000);
      if (wait > 0) { msg.textContent = (LANG === 'en' ? 'Wait ' : 'Tunggu ') + wait + (LANG === 'en' ? 's' : ' detik'); return; }
      busy = true;
      const ok = await run('lockVerify', {p: input.value}).catch(() => false);
      busy = false;
      if (ok) return lockHide();
      input.value = '';
      if (++fails >= 5) { fails = 0; until = Date.now() + 30000; }
      msg.textContent = t('Kata sandi salah'); window.sfx && sfx('warn');
      auth.classList.remove('shake'); void auth.offsetWidth; auth.classList.add('shake');
    };
    const cancel = () => { input.blur(); auth.remove(); auth = null; box.classList.remove('authing'); };
    input.onkeydown = e => { if (e.key === 'Enter') submit(); };
    auth = el('div', 'lauth', avatar('lg'), el('b', '', raw(userName())), el('div', 'lfield', input, btn('', submit, '➜')), msg, btn('lcancel', cancel, 'Batal'));
    box.append(auth); box.classList.add('authing'); input.focus();
  };
  const unlock = () => mode === 'pass' ? openAuth() : lockHide();

  let y0 = null, x0 = 0, dy = 0;
  box.addEventListener('pointerdown', e => {
    if (e.target.closest('.lauth')) return;
    y0 = e.clientY; x0 = e.clientX; dy = 0; front.style.transition = 'none';
    box.setPointerCapture(e.pointerId);
  });
  box.addEventListener('pointermove', e => {
    if (y0 === null || mode === 'tap') return;
    dy = Math.min(0, e.clientY - y0);
    front.style.transform = 'translateY(' + dy + 'px)'; front.style.opacity = 1 + dy / (innerHeight * 0.6);
    if (bg) { const k = Math.min(1, -dy / (innerHeight * 0.4)); bg.style.transition = 'none'; bg.style.filter = k ? 'blur(' + (k * 14).toFixed(1) + 'px) brightness(' + (1 - k * .25).toFixed(2) + ')' : ''; }
  });
  const end = e => {
    if (y0 === null) return;
    const moved = Math.hypot(e.clientX - x0, e.clientY - y0), up = -dy;
    y0 = null; front.style.transition = ''; front.style.transform = ''; front.style.opacity = '';
    if (bg) { bg.style.transition = ''; bg.style.filter = ''; }
    if (e.type === 'pointercancel') return;
    if (mode === 'tap' ? moved < 12 : up > Math.min(120, innerHeight * 0.22)) unlock();
  };
  box.addEventListener('pointerup', end);
  box.addEventListener('pointercancel', end);
  document.body.append(box);
  natSet(nat);
  if (nat) {
    const bad = () => { if (lockOn && box.isConnected) lockWallFail(); };
    nativeWall(path).then(r => { if (r !== 'ok') bad(); }, bad);
  } else { nativeWall('').catch(() => {}); loadBg(0); }
}

function lockHide() {
  if (!lockOn) return;
  window.sfx && sfx('unlock');
  const box = $('#lock');
  lockOn = false; clearInterval(lockClock); lockBehind(false);
  if (document.activeElement) document.activeElement.blur();
  if (document.documentElement.classList.contains('lockv')) {        // lepas video native, tampilkan desktop lagi
    document.documentElement.classList.remove('lockv');
    box.style.background = WALLS[store.get('wall', 0)] || 'var(--wall)';
    nativeWall('').catch(() => {});
  }
  box.classList.add('gone');                 // tetap menutupi selama animasi supaya ketukan tidak tembus ke ikon
  setTimeout(() => { box.remove(); wallpaper(true); }, Math.round(380 * animScale()));
}

/* Dipanggil dari MainActivity saat layar HP dimatikan. */
window.onScreenOff = () => { if (!lockEnabled()) return; if (lockOn) { $('#lock').remove(); lockOn = false; clearInterval(lockClock); } lockShow(); };

/* ---------- halaman Personalisasi > Kunci layar ---------- */
function lockPage({show, row, browse, home}) {
  const again = () => lockPage({show, row, browse, home});
  const mode = lockMode(), on = lockEnabled();

  // formulir kata sandi: fields = label, done(nilai) mengembalikan pesan error atau ''
  const form = (title, fields, done) => {
    const inputs = fields.map(f => { const i = el('input'); i.type = 'password'; i.maxLength = 64; i.placeholder = f; return i; });
    const msg = el('div', 'note');
    const ok = async () => { msg.textContent = await done(inputs.map(i => i.value)) || ''; };
    show(title, el('div', 'lform', ...inputs), msg, btn('primary', ok, 'Simpan'), btn('', again, 'Batal'));
  };
  const newPass = () => form('Kata sandi', ['Kata sandi baru (min. 4)', 'Ulangi kata sandi'], async ([a, b]) => {
    if (a.length < 4) return 'Minimal 4 karakter';
    if (a !== b) return 'Kata sandi tidak sama';
    await run('lockPass', {p: a}); store.set('lockMode', 'pass'); toast('Kata sandi tersimpan'); again();
  });
  // kalau sedang pakai kata sandi, minta dulu sebelum diubah / dimatikan
  const guard = next => {
    if (lockMode() !== 'pass' || !lockEnabled()) return next();
    form('Masukkan kata sandi', ['Kata sandi sekarang'], async ([p]) => {
      if (!await run('lockVerify', {p})) return 'Kata sandi salah';
      next();
    });
  };
  const method = (key, title, sub) => row((mode === key ? '● ' : '○ ') + t(title), sub, () => {
    if (key === mode) return;
    if (key === 'pass') return newPass();
    guard(() => { store.set('lockMode', key); again(); });
  });

  const own = store.get('lockMedia', ''), path = own || store.get('media', '');
  const preview = el('div', 'preview');
  preview.style.background = WALLS[store.get('wall', 0)] || 'var(--wall)';
  if (path) preview.append(media(path));

  show('Kunci layar', preview,
    row((on ? '● ' : '○ ') + t('Kunci layar'), on ? 'Aktif' : 'Mati', () => on ? guard(() => { store.set('lockOn', false); again(); }) : (store.set('lockOn', true), again())),
    method('swipe', 'Usap ke atas', 'Geser layar ke atas untuk membuka'),
    method('pass', 'Kata sandi', 'Usap ke atas lalu masukkan kata sandi'),
    method('tap', 'Ketuk 1x', 'Sekali ketuk langsung terbuka'),
    mode === 'pass' ? row('Ubah kata sandi', 'Ganti dengan yang baru', () => guard(newPass)) : null,
    el('b', '', 'Gaya jam'),
    el('div', 'lfonts', ...[['modern', 'Modern'], ['tipis', 'Tipis'], ['bulat', 'Bulat'], ['elegan', 'Elegan']].map(([k, label]) =>
      btn('f-' + k + (store.get('lockFont', 'modern') === k ? ' on' : ''), () => { store.set('lockFont', k); again(); }, el('span', '', '12:45'), el('small', '', label)))),
    row('Wallpaper kunci layar', 'Foto atau video', () => browse(roots.internal, 'lock')),
    row('Posisi jam', 'Geser jam di pratinjau agar cocok dengan wallpaper', () => lockClockPage(again)),
    own ? row('Samakan dengan desktop', 'Hapus wallpaper khusus kunci layar', async () => { store.set('lockMedia', ''); await run('delLockWall'); again(); }) : null,
    row('Pratinjau kunci layar', 'Coba sekarang', lockShow),
    btn('', home, '‹ Kembali'));
}

/* Kunci layar TIDAK dipasang saat launcher dibuka / dimuat ulang (mis. kembali dari aplikasi lain). Hanya saat HP baru dimatikan: onScreenOff dari MainActivity. */
