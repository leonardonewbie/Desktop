/* ---------- terminal Kali (proot): menu bar, banyak tab, preferensi tampilan ---------- */
let termUI = null, xt = null, fit = null, termQueue = Promise.resolve(), termWin = null;
let tabs = [], cur = null, tabSeq = 0, tabsBar = null, screensBox = null, keysBar = null, railBox = null, imgLayer = null, colLayer = null, prefWin = null;
const mods = {ctrl: false, alt: false};
const termSendTo = (id, s) => { termQueue = termQueue.then(() => native('termIn', {id, s})).catch(() => {}); };
const termSend = s => { if (cur) termSendTo(cur.id, s); };

/* ---------- keyboard HP: hanya muncul saat pengguna mengetuk kursor ----------
   Selama keyboard tidak diminta, textarea terminal ber-inputmode="none": fokus (untuk keyboard fisik) tidak memunculkan keyboard HP. */
let kbOn = false, kbHintAt = 0;
const tFocus = () => { if (xt) xt.focus(); };
function kbSet(on) {
  kbOn = on;
  for (const t of tabs) if (t.xt.textarea) t.xt.textarea.setAttribute('inputmode', on ? 'text' : 'none');
  if (on) { if (xt) { xt.blur(); xt.focus(); } setTimeout(() => native('termIme', {on: true}).catch(() => {}), 60); }
  else native('termIme', {on: false}).catch(() => {});
}
/* apakah ketukan (koordinat layar) mengenai baris kursor (dengan toleransi satu baris di atas/bawah)? */
function tapHitsCursor(cx, cy) {
  const sc = xt && xt.element && xt.element.querySelector('.xterm-screen');
  if (!sc) return false;
  const r = sc.getBoundingClientRect(), b = xt.buffer.active;
  if (b.viewportY < b.baseY) return false;                  // log sedang digulir ke atas: kursor tidak terlihat
  const row = Math.floor((cy - r.top) / (r.height / xt.rows));
  return Math.abs(row - b.cursorY) <= 1;
}
function termTap(cx, cy) {
  if (tpref().kbtap === 'any' || tapHitsCursor(cx, cy)) return kbSet(true);
  tFocus();
  if (!kbOn && Date.now() - kbHintAt > 8000) { kbHintAt = Date.now(); toast('Tap the cursor line to type'); }
}

/* ---------- preferensi tampilan ---------- */
const TFONTS = {
  monospace: ['Default (monospace)', 'monospace'],
  dsm: ['Droid Sans Mono', '"Droid Sans Mono",monospace'],
  cutive: ['Cutive Mono', '"Cutive Mono",monospace'],
  courier: ['Courier New', '"Courier New",Courier,monospace'],
  user: ['My own font (Settings > Font)', 'UserFont,monospace']
};
const ANSI = ['black', 'red', 'green', 'yellow', 'blue', 'magenta', 'cyan', 'white', 'brightBlack', 'brightRed', 'brightGreen', 'brightYellow', 'brightBlue', 'brightMagenta', 'brightCyan', 'brightWhite'];
const TSCHEMES = {
  kali: {n: 'Kali Dark', bg: '#0c0f12', fg: '#e6edf3', cur: '#e6edf3', sel: '#3b5b7a'},
  dracula: {n: 'Dracula', bg: '#282a36', fg: '#f8f8f2', cur: '#f8f8f2', sel: '#44475a', ansi: ['#21222c', '#ff5555', '#50fa7b', '#f1fa8c', '#bd93f9', '#ff79c6', '#8be9fd', '#f8f8f2', '#6272a4', '#ff6e6e', '#69ff94', '#ffffa5', '#d6acff', '#ff92df', '#a4ffff', '#ffffff']},
  nord: {n: 'Nord', bg: '#2e3440', fg: '#d8dee9', cur: '#d8dee9', sel: '#434c5e', ansi: ['#3b4252', '#bf616a', '#a3be8c', '#ebcb8b', '#81a1c1', '#b48ead', '#88c0d0', '#e5e9f0', '#4c566a', '#bf616a', '#a3be8c', '#ebcb8b', '#81a1c1', '#b48ead', '#8fbcbb', '#eceff4']},
  solar: {n: 'Solarized Dark', bg: '#002b36', fg: '#93a1a1', cur: '#93a1a1', sel: '#073642', ansi: ['#073642', '#dc322f', '#859900', '#b58900', '#268bd2', '#d33682', '#2aa198', '#eee8d5', '#586e75', '#cb4b16', '#859900', '#b58900', '#268bd2', '#6c71c4', '#2aa198', '#fdf6e3']},
  gruv: {n: 'Gruvbox', bg: '#282828', fg: '#ebdbb2', cur: '#ebdbb2', sel: '#504945', ansi: ['#282828', '#cc241d', '#98971a', '#d79921', '#458588', '#b16286', '#689d6a', '#a89984', '#928374', '#fb4934', '#b8bb26', '#fabd2f', '#83a598', '#d3869b', '#8ec07c', '#ebdbb2']},
  tokyo: {n: 'Tokyo Night', bg: '#1a1b26', fg: '#c0caf5', cur: '#c0caf5', sel: '#33467c'},
  mono: {n: 'Monokai', bg: '#272822', fg: '#f8f8f2', cur: '#f8f8f0', sel: '#49483e'},
  matrix: {n: 'Matrix', bg: '#000000', fg: '#00ff41', cur: '#00ff41', sel: '#003b00'},
  light: {n: 'Light (Tango)', bg: '#ffffff', fg: '#2e3436', cur: '#2e3436', sel: '#b8d4f0', ansi: ['#2e3436', '#cc0000', '#4e9a06', '#c4a000', '#3465a4', '#75507b', '#06989a', '#d3d7cf', '#555753', '#ef2929', '#8ae234', '#b8860b', '#729fcf', '#ad7fa8', '#34e2e2', '#eeeeec']}
};
const TDEF = {font: 'monospace', size: 12, lh: 1, ls: 0, cursor: 'block', blink: true, scheme: 'kali', fg: '#e6edf3', bg: '#0c0f12', cur: '#e6edf3', sel: '#3b5b7a', mode: 'solid', alpha: 45, shade: 55, imgv: 0, keys: true, rail: true, kbtap: 'cursor'};
const tpref = () => Object.assign({}, TDEF, store.get('termPref', {}), {size: (store.get('termPref', {}) || {}).size || store.get('termFont', 12)});
const tsave = p => { store.set('termPref', p); termSkin(); };

function hexRgba(h, a) {
  h = String(h || '').trim().replace('#', '');
  if (h.length === 3) h = h.split('').map(c => c + c).join('');
  if (!/^[0-9a-fA-F]{6}$/.test(h)) h = '000000';
  return 'rgba(' + parseInt(h.slice(0, 2), 16) + ',' + parseInt(h.slice(2, 4), 16) + ',' + parseInt(h.slice(4, 6), 16) + ',' + a + ')';
}
const hexOk = h => /^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$/.test(String(h).trim());
const hexFix = h => { h = String(h).trim().replace('#', ''); if (h.length === 3) h = h.split('').map(c => c + c).join(''); return '#' + h.toLowerCase(); };
const tColors = p => p.scheme === 'custom' ? {bg: p.bg, fg: p.fg, cur: p.cur, sel: p.sel} : (TSCHEMES[p.scheme] || TSCHEMES.kali);
function tTheme(p) {
  const c = tColors(p), th = {background: 'rgba(0,0,0,0)', foreground: c.fg, cursor: c.cur, cursorAccent: c.bg, selectionBackground: hexRgba(c.sel, .75)};
  if (c.ansi) ANSI.forEach((k, i) => { th[k] = c.ansi[i]; });
  return th;
}
function tFamily(p) {
  if (p.font === 'user' && window.applyFont) { try { applyFont(); document.fonts.load('12px UserFont').then(() => { for (const t of tabs) t.xt.options.fontFamily = TFONTS.user[1]; termFit(); }).catch(() => {}); } catch (e) {} }
  return (TFONTS[p.font] || TFONTS.monospace)[1];
}
function tApply(t, p) {
  const x = t.xt;
  x.options.fontSize = p.size; x.options.fontFamily = tFamily(p); x.options.lineHeight = p.lh; x.options.letterSpacing = p.ls;
  x.options.cursorStyle = p.cursor; x.options.cursorBlink = p.blink; x.options.theme = tTheme(p);
}
/* latar: lapisan gambar + lapisan warna (alfa) di bawah layar; mode "transparent" membuat jendela tembus ke desktop */
function termSkin() {
  if (!termUI) return;
  const p = tpref(), c = tColors(p);
  const img = p.mode === 'image' && p.imgv;
  const a = p.mode === 'transparent' ? p.alpha / 100 : img ? p.shade / 100 : 1;
  colLayer.style.background = hexRgba(c.bg, a);
  imgLayer.style.display = img ? 'block' : 'none';
  if (img) imgLayer.style.backgroundImage = 'url(' + url('termbg', {v: p.imgv}) + ')';
  termUI.style.setProperty('--tfg', c.fg);
  keysBar.style.display = p.keys ? '' : 'none';
  railBox.style.display = p.rail ? '' : 'none';
  if (termWin) termWin.node.classList.toggle('tclear', p.mode === 'transparent');
  for (const t of tabs) tApply(t, p);
  termFit();
}

/* ---------- tab ---------- */
function termMake() {
  if (termUI) return;
  // tombol tidak boleh mengambil fokus, supaya keyboard tidak tertutup
  const tb = (label, fn) => { const b = btn('', () => { fn(b); }, label); b.onpointerdown = e => e.preventDefault(); return b; };
  const send = (label, seq) => tb(label, () => { let q = seq; if (mods.ctrl && /^\x1b\[[ABCD]$/.test(q)) q = '\x1b[1;5' + q[2]; if (mods.alt) q = '\x1b' + q; modClear(); termSend(q); tFocus(); });
  const arrow = (label, c) => tb(label, () => { const app = xt.modes.applicationCursorKeysMode; const q = mods.ctrl ? '\x1b[1;5' + c : (mods.alt ? '\x1b' : '') + (app ? '\x1bO' : '\x1b[') + c; modClear(); termSend(q); tFocus(); });
  const mod = (label, name) => { const b = tb(label, () => { mods[name] = !mods[name]; b.classList.toggle('on', mods[name]); tFocus(); }); b.dataset.mod = name; return b; };
  keysBar = el('div', 'tkeys',
    send('ESC', '\x1b'), mod('CTRL', 'ctrl'), mod('ALT', 'alt'), send('TAB', '\t'), send('/', '/'), send('-', '-'), send('|', '|'), send('~', '~'), send('HOME', '\x1b[H'), arrow('↑', 'A'), send('END', '\x1b[F'), send('PGUP', '\x1b[5~'), tb('PILIH', termSelect),
    send('^C', '\x03'), send('^D', '\x04'), send('^Z', '\x1a'), send('^L', '\x0c'), send('^R', '\x12'), tb('TEMPEL', termPaste), tb('A−', () => termZoom(-1)), tb('A+', () => termZoom(1)), arrow('←', 'D'), arrow('↓', 'B'), arrow('→', 'C'), send('PGDN', '\x1b[6~'), tb('⌨', () => kbSet(!kbOn)));
  const thumb = el('i'); railBox = el('div', 'tscroll', thumb);
  const rail = railBox;
  const paint = () => { if (!xt) return; const b = xt.buffer.active, total = b.baseY + xt.rows; thumb.style.height = Math.max(12, xt.rows / total * 100) + '%'; thumb.style.top = (b.baseY ? b.viewportY / b.baseY : 1) * (100 - parseFloat(thumb.style.height)) + '%'; };
  termPaint = paint;
  const jump = e => { if (!xt) return; const r = rail.getBoundingClientRect(); xt.scrollToLine(Math.round(Math.max(0, Math.min(1, (e.clientY - r.top) / r.height)) * xt.buffer.active.baseY)); paint(); };
  rail.onpointerdown = e => { e.preventDefault(); rail.setPointerCapture(e.pointerId); jump(e); rail.onpointermove = jump; };
  rail.onpointerup = rail.onpointercancel = () => { rail.onpointermove = null; };
  setInterval(() => rail.isConnected && paint(), 300);
  imgLayer = el('div', 'tbgimg'); colLayer = el('div', 'tbgcol');
  screensBox = el('div', 'tscreens'); tabsBar = el('div', 'ttabs');
  termUI = el('div', 'term', imgLayer, colLayer, termMenuBar(), tabsBar, el('div', 'tmain', screensBox, rail), keysBar);
  document.addEventListener('pointerdown', e => { if (kbOn && termUI && !termUI.contains(e.target) && !e.target.closest('#menu,#modal')) kbSet(false); }, true);
}
let termPaint = () => {};

function tabNew() {
  const id = ++tabSeq, screen = el('div', 'tscreen'), p = tpref();
  const x = new Terminal({scrollback: 5000, allowTransparency: true, fontSize: p.size});
  x.onBell(() => window.sfx && sfx('bell'));
  const f = new FitAddon.FitAddon(); x.loadAddon(f);
  const tab = {id, screen, xt: x, fit: f, title: '', again: null};
  tabs.push(tab); screensBox.append(screen);
  x.onData(d => {
    termFollow();
    if ((mods.ctrl || mods.alt) && d[0] !== '\x1b') {              // berlaku untuk karakter pertama yang diketik
      let c = d[0];
      if (mods.ctrl) c = ctrlCode(c);
      if (mods.alt) c = '\x1b' + c;
      d = c + d.slice(1); modClear();
    }
    termSendTo(id, d);
  });
  x.onResize(({cols, rows}) => { clearTimeout(tab.rt); tab.rt = setTimeout(() => native('termSize', {id, cols, rows}).catch(() => {}), 300); });
  x.onScroll(() => termPaint()); x.onWriteParsed(() => termPaint());
  x.onTitleChange(s => { tab.title = s; if (cur === tab) tabTitle(); tabDraw(); });
  tabShow(tab);
  x.open(screen);
  // keyboard HP tidak muncul sendiri: hanya lewat kbSet(true) (ketuk kursor / tombol ⌨)
  x.textarea.setAttribute('inputmode', kbOn ? 'text' : 'none');
  x.textarea.addEventListener('focus', () => { if (!kbOn) native('termIme', {on: false}).catch(() => {}); });
  termTouch(screen);
  tApply(tab, p);
  return tab;
}
function tabTitle() { if (termWin && wins.includes(termWin)) termWin.setTitle(cur && cur.title ? 'Terminal - ' + cur.title : 'Terminal Kali'); }
function tabShow(tab) {
  cur = tab; xt = tab.xt; fit = tab.fit;
  for (const t of tabs) { t.screen.style.display = t === tab ? '' : 'none'; if (t.again) t.again.style.display = t === tab ? '' : 'none'; }
  tabDraw(); tabTitle();
  setTimeout(() => { termFit(); tFocus(); termPaint(); }, 30);
}
function tabDraw() {
  if (!tabsBar) return;
  tabsBar.style.display = tabs.length > 1 ? 'flex' : 'none';
  tabsBar.replaceChildren(...tabs.map((t, i) => el('div', 'ttab' + (t === cur ? ' on' : ''),
    btn('', () => tabShow(t), raw((i + 1) + ': ' + (t.title || 'Terminal').slice(0, 22))),
    btn('', () => tabClose(t), '×'))), btn('tnew', () => tabAdd(), '+'));
  setTimeout(termFit, 30);
}
function tabStart(tab) { tab.xt.reset(); native('termStart', {id: tab.id, cols: tab.xt.cols, rows: tab.xt.rows}).catch(e => tab.xt.write('\r\nGagal: ' + e.message + '\r\n')); }
async function tabAdd() {
  const s = await native('termState');
  if (s !== 'siap' && s !== 'jalan') return toast('Kali Linux is not installed');
  const tab = tabNew(); setTimeout(() => { termFit(); tabStart(tab); }, 60);
}
function tabClose(tab) {
  native('termClose', {id: tab.id}).catch(() => {});
  clearTimeout(tab.rt); if (tab.again) tab.again.remove();
  try { tab.xt.dispose(); } catch (e) {}
  tab.screen.remove(); tabs.splice(tabs.indexOf(tab), 1);
  if (!tabs.length) { kbSet(false); cur = xt = fit = null; if (termWin && wins.includes(termWin)) termWin.node.querySelector('.title button.x').click(); return; }
  if (cur === tab) tabShow(tabs[Math.max(0, tabs.length - 1)]); else tabDraw();
}
const tabStep = d => { if (tabs.length > 1) tabShow(tabs[(tabs.indexOf(cur) + d + tabs.length) % tabs.length]); };

/* ---------- menu bar: File Edit View Terminal Tabs Help ---------- */
function termMenuBar() {
  const copy = () => { const s = xt.getSelection(); if (s) native('clipSet', {s}).then(() => toast('Tersalin')); else termSelect(); };
  const tick = (on, label) => (on ? '✓ ' : '    ') + t(label);
  const defs = [
    ['File', () => [['New Tab', tabAdd], ['Close Tab', () => cur && tabClose(cur)], ['Close Window', () => termWin && wins.includes(termWin) && termWin.node.querySelector('.title button.x').click()]]],
    ['Edit', () => [['Copy', copy], ['Paste', termPaste], ['Select All', () => { xt.selectAll(); toast('Selected. Tap Edit > Copy to copy'); }], ['Select Text…', termSelect], ['Preferences…', termPrefs]]],
    ['View', () => { const p = tpref(); return [['Zoom In', () => termZoom(1)], ['Zoom Out', () => termZoom(-1)], ['Normal Size', () => termZoom(0)],
      [tick(p.keys, 'Show Key Bar'), () => tsave({...p, keys: !p.keys})], [tick(p.rail, 'Show Scrollbar'), () => tsave({...p, rail: !p.rail})],
      [tick(termWin && termWin.node.classList.contains('max'), 'Fullscreen'), () => { termWin.node.classList.toggle('max'); setTimeout(termFit, 60); }]]; }],
    ['Terminal', () => [['Set Title…', () => ask('Set Title', cur.title || '', v => { cur.title = v.trim(); tabTitle(); tabDraw(); })],
      ['Reset', () => { xt.reset(); tFocus(); }], ['Reset and Clear', () => { xt.reset(); xt.clear(); termSend('\x0c'); tFocus(); }],
      ['Restart Session', () => { const t = cur; if (!t) return; if (t.again) { t.again.remove(); t.again = null; return tabStart(t); } t.restarting = true; native('termClose', {id: t.id}).catch(() => {}); }]]],
    ['Tabs', () => [['New Tab', tabAdd], ['Close Tab', () => cur && tabClose(cur)], ['Previous Tab', () => tabStep(-1)], ['Next Tab', () => tabStep(1)],
      ...tabs.map((t, i) => [(t === cur ? '● ' : '○ ') + (i + 1) + ': ' + (t.title || 'Terminal'), () => tabShow(t)])]],
    ['Help', () => [['descer Guide', termGuide], ['Hide Kali login message', () => { termSend('touch ~/.hushlogin\r'); tFocus(); }], ['Preferences…', termPrefs], ['About', () => ask('Terminal Kali · xterm.js · proot', null, () => {})]]]
  ];
  return el('div', 'tmenu', ...defs.map(([name, items]) => {
    const b = btn('', () => { if (!cur) return; if (kbOn) kbSet(false); const r = b.getBoundingClientRect(); menu(r.left, r.bottom + 2, items()); }, name);
    b.onpointerdown = e => e.preventDefault();
    return b;
  }));
}

/* ---------- jendela Terminal Preferences ---------- */
let prefTab = 'appearance', prefDir = null;
function termPrefs() {
  if (prefWin && wins.includes(prefWin)) { prefWin.space = space; focus(prefWin); return; }
  prefWin = openWin('Terminal Preferences', 'term', 560, 400);
  prefDir = null; render();
  function render() {
    const p = tpref(), set = (k, v) => { const q = tpref(); q[k] = v; tsave(q); render(); };
    const sec = (title, ...kids) => el('div', 'tpsec', el('b', '', title), ...kids);
    const choice = (items, value, fn) => el('div', 'tpchoice', ...items.map(([v, l]) => btn(v === value ? 'on' : '', () => fn(v), l)));
    const slider = (min, max, step, val, fn, fmt) => {
      const i = el('input'); i.type = 'range'; i.min = min; i.max = max; i.step = step; i.value = val;
      const out = el('span', '', fmt(val));
      i.oninput = () => { out.textContent = fmt(+i.value); fn(+i.value); };
      i.onchange = () => render();
      return el('div', 'tprange', i, out);
    };
    const stepper = (val, min, max, step, fn, fmt = String) => el('div', 'tpstep', btn('', () => fn(Math.max(min, +(val - step).toFixed(2))), '−'), el('span', '', fmt(val)), btn('', () => fn(Math.min(max, +(val + step).toFixed(2))), '+'));
    const toggle = (label, on, fn) => btn('tpcheck' + (on ? ' on' : ''), () => fn(!on), (on ? '☑ ' : '☐ ') + label);
    let body;
    if (prefTab === 'general') {
      body = [sec('Interface', toggle('Show key bar at the bottom', p.keys, v => set('keys', v)), toggle('Show scrollbar', p.rail, v => set('rail', v))),
        sec('Phone keyboard', choice([['cursor', 'Tap the cursor line'], ['any', 'Tap anywhere on the screen']], p.kbtap, v => set('kbtap', v)),
          el('div', 'tpnote', 'The keyboard only appears when you tap. The ⌨ key on the key bar also shows/hides it.')),
        sec('Reset', btn('tpwide', () => ask('Reset all terminal preferences?', null, () => { store.set('termPref', {}); run('delTermBg').catch(() => {}); termSkin(); render(); }), 'Restore defaults'))];
    } else if (prefTab === 'appearance') {
      const fonts = Object.entries(TFONTS).filter(([k]) => k !== 'user' || store.get('ufont', null)).map(([k, v]) => [k, v[0]]);
      body = [sec('Font', choice(fonts, p.font, v => set('font', v))),
        sec('Font size', stepper(p.size, 8, 28, 1, v => { store.set('termFont', v); set('size', v); })),
        sec('Line spacing', stepper(p.lh, 1, 2, 0.1, v => set('lh', v), v => v.toFixed(1))),
        sec('Letter spacing', stepper(p.ls, 0, 6, 1, v => set('ls', v), v => v + ' px')),
        sec('Cursor shape', choice([['block', 'Block'], ['underline', 'Underline'], ['bar', 'I-Beam']], p.cursor, v => set('cursor', v)), toggle('Cursor blinks', p.blink, v => set('blink', v))),
        el('div', 'tpnote', 'Preview: root@localhost:~# ls -la  0O1lI')];
    } else if (prefTab === 'colors') {
      const hexRow = (key, label) => {
        const c = tColors(p)[key], chip = el('i', 'tpchip'), inp = el('input'); chip.style.background = c; inp.value = c; inp.maxLength = 7;
        inp.onchange = () => { if (!hexOk(inp.value)) { inp.value = tColors(tpref())[key]; return toast('Invalid color'); } const q = tpref(), cc = tColors(q); q.scheme = 'custom'; q.bg = cc.bg; q.fg = cc.fg; q.cur = cc.cur; q.sel = cc.sel; q[key] = hexFix(inp.value); tsave(q); render(); };
        return el('div', 'tphex', el('span', '', label), chip, inp);
      };
      body = [sec('Presets', el('div', 'tpschemes', ...Object.entries(TSCHEMES).map(([k, s]) => {
        const b = btn(p.scheme === k ? 'on' : '', () => { const q = tpref(); q.scheme = k; tsave(q); render(); }, el('i', 'tpsw'), s.n);
        b.firstChild.style.background = s.bg; b.firstChild.style.color = s.fg; b.firstChild.textContent = 'A'; return b;
      }))),
        sec('Custom colors (hex, e.g. #1e1e2e)', hexRow('fg', 'Text'), hexRow('bg', 'Background'), hexRow('cur', 'Cursor'), hexRow('sel', 'Selection'))];
    } else {
      const modes = [['solid', 'Solid color'], ['image', 'Image'], ['transparent', 'Transparent']];
      body = [sec('Background', choice(modes, p.mode, v => {
        const q = tpref(); q.mode = v;
        if (v === 'image' && !q.imgv) { tsave(q); prefDir = prefDir || roots.internal; return render(); }
        tsave(q); render();
      }))];
      if (p.mode === 'transparent') body.push(sec('Opacity of the background color (lower = more see-through)', slider(0, 95, 5, p.alpha, v => { const q = tpref(); q.alpha = v; tsave(q); }, v => v + '%')),
        el('div', 'tpnote', 'The terminal window shows your desktop wallpaper through it.'));
      if (p.mode === 'image') {
        body.push(sec('Image shade (lower = clearer picture)', slider(0, 90, 5, p.shade, v => { const q = tpref(); q.shade = v; tsave(q); }, v => v + '%')));
        body.push(prefPicker(p, render));
      }
    }
    const tabsRow = el('div', 'tptabs', ...[['general', 'General'], ['appearance', 'Appearance'], ['colors', 'Colors'], ['background', 'Background']].map(([k, l]) => btn(prefTab === k ? 'on' : '', () => { prefTab = k; render(); }, l)));
    prefWin.body.replaceChildren(tabsRow, el('div', 'tpbody', ...body));
  }
}
/* pemilih gambar latar: jelajah folder HP, simpan salinan kecil di penyimpanan privat app */
function prefPicker(p, render) {
  const box = el('div', 'tpsec', el('b', '', 'Image'));
  const status = el('div', 'tpnote', p.imgv ? 'Image set. Tap a picture below to change it.' : 'Choose a picture from your phone storage.');
  box.append(status);
  if (p.imgv) box.append(btn('tpwide', async () => { await run('delTermBg'); const q = tpref(); q.imgv = 0; q.mode = 'solid'; tsave(q); render(); }, 'Remove image'));
  const grid = el('div', 'tpfiles'); box.append(grid);
  const load = async dir => {
    if (!stat.access) { grid.replaceChildren(btn('tpwide', () => run('askStorage'), 'Izinkan akses semua file')); return; }
    prefDir = dir;
    let files = [];
    try { files = (await run('list', {path: dir})).filter(f => !f.name.startsWith('.') && (f.dir || IMG.includes(ext(f.name)))).sort((a, b) => b.dir - a.dir || b.time - a.time); } catch (e) { return; }
    const up = btn('tpup', () => load(dir === roots.internal ? roots.internal : dir.slice(0, dir.lastIndexOf('/')) || '/'), '‹ ' + (dir.length > 34 ? '…' + dir.slice(-33) : dir));
    grid.replaceChildren(up, el('div', 'tpthumbs', ...files.map(f => {
      const b = btn('tptile', async () => {
        if (f.dir) return load(f.path);
        toast('Saving image…');
        await run('termBg', {path: f.path});
        const q = tpref(); q.imgv = Date.now(); q.mode = 'image'; tsave(q); render();
      });
      if (f.dir) b.append(svg('folder')); else { const i = el('img'); i.loading = 'lazy'; i.src = url('thumb', {path: f.path}); b.append(i); }
      b.append(el('span', '', raw(f.name))); return b;
    })));
  };
  load(prefDir || roots.internal);
  return box;
}

/* ---------- tombol & salin ---------- */
function ctrlCode(c) {
  if (c === ' ') return '\x00';
  if (c === '/') return '\x1f';
  const n = c.toUpperCase().charCodeAt(0);
  return n >= 64 && n <= 95 ? String.fromCharCode(n & 31) : c;
}
function modClear() { mods.ctrl = mods.alt = false; if (termUI) for (const b of termUI.querySelectorAll('[data-mod]')) b.classList.remove('on'); }
function termZoom(step) { const p = tpref(); p.size = step ? Math.max(8, Math.min(28, p.size + step)) : 12; store.set('termFont', p.size); tsave(p); }
async function termPaste() { const s = await native('clipGet').catch(() => ''); if (s && xt) xt.paste(s); if (xt) tFocus(); }

/* salin teks: tampilkan isi log sebagai teks biasa yang bisa diblok seperti di Android */
function termSelect() {
  if (!xt) return;
  const buf = xt.buffer.active; let text = '';
  for (let i = 0; i < buf.length; i++) { const l = buf.getLine(i); if (!l) continue; const next = buf.getLine(i + 1); text += l.translateToString(!(next && next.isWrapped)) + (next && next.isWrapped ? '' : '\n'); }
  text = text.replace(/\s+$/, '');
  const pre = el('pre'); pre.textContent = text;
  const box = el('div', 'tselect', el('div', 'tselbar',
    btn('', () => { const sel = String(getSelection()); native('clipSet', {s: sel || text}).then(() => toast('Tersalin')); box.remove(); }, 'Salin'),
    btn('', () => box.remove(), 'Tutup')), pre);
  box.addEventListener('contextmenu', e => e.stopPropagation());
  kbSet(false); xt.blur(); termUI.append(box); pre.scrollTop = pre.scrollHeight;
}

/* geser layar dengan jari: log ikut bergulir (dengan sisa laju); di nano/less/man dikirim sebagai tombol panah */
function termTouch(screen) {
  let y = null, x0 = 0, rest = 0, moved = false, speed = 0, last = 0, fling = 0, held = 0;
  const cell = () => (screen.clientHeight - 4) / xt.rows || 16;
  const scroll = px => {
    if (screensBox.classList.contains('kbpan')) {               // keyboard tampil: geser tampilannya dulu, sisanya baru ke riwayat
      const before = screensBox.scrollTop; screensBox.scrollTop = before + px; px -= screensBox.scrollTop - before;
      if (Math.abs(px) < 1) return;
    }
    rest += px / cell();
    const n = Math.trunc(rest); if (!n) return;
    rest -= n;
    if (xt.buffer.active.type === 'alternate') { const q = (xt.modes.applicationCursorKeysMode ? '\x1bO' : '\x1b[') + (n > 0 ? 'B' : 'A'); termSend(q.repeat(Math.min(10, Math.abs(n)))); }
    else xt.scrollLines(n);
  };
  const stop = e => { e.preventDefault(); e.stopPropagation(); };
  const opt = {capture: true, passive: false};
  screen.addEventListener('touchstart', e => { stop(e); cancelAnimationFrame(fling); y = e.touches[0].clientY; x0 = e.touches[0].clientX; rest = speed = 0; moved = false; last = performance.now(); clearTimeout(held); held = setTimeout(() => { if (!moved) { y = null; termSelect(); } }, 550); }, opt);
  screen.addEventListener('touchmove', e => {
    stop(e); if (y === null) return;
    const ny = e.touches[0].clientY, d = y - ny;
    if (!moved && Math.abs(d) < 8) return;
    moved = true; clearTimeout(held);
    const now = performance.now(); speed = d / Math.max(8, now - last); last = now; y = ny; scroll(d);
  }, opt);
  screen.addEventListener('touchend', e => {
    stop(e); clearTimeout(held); if (y === null) return; y = null;
    if (!moved) { const c = e.changedTouches[0] || {}; return termTap(c.clientX ?? x0, c.clientY ?? 0); }
    if (performance.now() - last > 80) return;
    let v = speed * 16;
    const step = () => { v *= 0.93; if (Math.abs(v) < 1 || xt.buffer.active.type === 'alternate') return; scroll(v); fling = requestAnimationFrame(step); };
    step();
  }, opt);
  screen.addEventListener('touchcancel', () => { clearTimeout(held); y = null; }, opt);
}
function termFit() { if (termUI && fit && !screensBox.classList.contains('kbpan') && termUI.isConnected && termUI.offsetHeight && cur && cur.screen.offsetHeight) try { fit.fit(); } catch (e) {} }

/* keyboard HP muncul: jendela TIDAK digeser / diubah ukurannya. Hanya isi yang tertutup keyboard disisihkan (tombol bantu naik ke atas
   keyboard), sedangkan layar terminal tetap setinggi semula dan bisa digeser, lengkap dengan bilah penanda posisi. */
let termKbH = 0;
function termPlace() {
  if (!termWin || !wins.includes(termWin) || !termUI || !screensBox) return;
  const was = screensBox.classList.contains('kbpan');
  screensBox.classList.remove('kbpan'); termUI.style.paddingBottom = '';
  const full = screensBox.clientHeight;
  const over = termKbH > 0 ? Math.min(termUI.offsetHeight, termUI.getBoundingClientRect().bottom - (innerHeight - termKbH)) : 0;
  if (over > 0 && full) {
    screensBox.style.setProperty('--fullh', full + 'px'); screensBox.classList.add('kbpan'); termUI.style.paddingBottom = over + 'px';
    requestAnimationFrame(termFollow);
  } else { screensBox.scrollTop = 0; if (was) termFit(); }
}
/* geser tampilan sampai baris kursor terlihat */
function termFollow() {
  if (!xt || !cur || !screensBox.classList.contains('kbpan')) return;
  const h = (cur.screen.clientHeight - 4) / xt.rows, top = xt.buffer.active.cursorY * h, view = screensBox.clientHeight;
  if (top < screensBox.scrollTop || top + 2 * h > screensBox.scrollTop + view) screensBox.scrollTop = top + 2 * h - view;
}
window.termKb = px => { termKbH = px / (devicePixelRatio * dpiZoom); if (!px && kbOn) kbSet(false); termPlace(); };   // keyboard ditutup lewat sistem: ketuk kursor lagi untuk memunculkannya

async function termOpen() {
  if (termWin && wins.includes(termWin) && cur) { termWin.space = space; focus(termWin); return tFocus(); }
  termMake();
  termWin = openWin('Terminal Kali', 'term', 620, 340);
  termWin.node.classList.add('max');
  // Lepas berkas dari File Explorer: path ditempel ke prompt (dikutip untuk shell), tidak langsung dijalankan.
  termWin.node._drop = paths => {
    if (!xt) return;
    const sh = p => "'" + String(p).replace(/'/g, "'\\''") + "'";
    xt.paste(paths.map(sh).join(' ') + ' ');
    tFocus();
    toast(tf('{0} path ditempel', paths.length));
  };
  termWin.body.append(termUI);
  termSkin();
  setTimeout(termPlace, 100);
  new ResizeObserver(termFit).observe(termWin.node);
  setTimeout(async () => {
    const s = await native('termState');
    if (!tabs.length) tabNew(); else tabShow(cur || tabs[0]);
    tabTitle();
    termFit(); tFocus();
    if (s === 'siap' || s === 'jalan') { if (!tabs[0].started) { tabs[0].started = true; tabStart(tabs[0]); } }
    else if (s === 'kosong') {
      xt.write('Kali Linux belum terpasang.\r\nPerlu internet dan ruang kosong minimal 2 GB.\r\n');
      const first = cur, go = btn('tinstall', () => { go.remove(); first.again = null; native('termInstall'); }, 'Unduh & pasang Kali');
      first.again = go; termUI.append(go);
    }
  }, 60);
}
window.termStatus = s => xt && xt.write('\r\x1b[2K' + s);
window.termInstalled = err => {
  if (!err) refreshFiles();        // Kali langsung muncul di File Explorer
  if (!xt) return;
  if (err) xt.write('\r\n\x1b[31mGagal: ' + err + '\x1b[0m\r\nTutup jendela lalu buka lagi untuk mengulang.\r\n');
  else if (tabs[0]) { tabs[0].started = true; tabStart(tabs[0]); }
};
window.termData = (id, b64) => { const t = tabs.find(x => x.id === id); if (t) t.xt.write(Uint8Array.from(atob(b64), c => c.charCodeAt(0))); };
window.termExit = id => {
  const t = tabs.find(x => x.id === id);
  if (!t) return;
  if (t.restarting) { t.restarting = false; return tabStart(t); }
  t.xt.write('\r\n[sesi selesai]\r\n');
  if (t.again) t.again.remove();
  const again = btn('tinstall', () => { again.remove(); t.again = null; tabStart(t); }, 'Mulai lagi');
  t.again = again; again.style.display = t === cur ? '' : 'none'; termUI.append(again);
};

/* ---------- Bantuan > Panduan descer: belajar perintah descer langkah demi langkah ---------- */
/* [perintah, penjelasan ID, penjelasan EN, 1 = aman dijalankan langsung] */
const GUIDE = [
  {t: ['1. Mulai di sini', '1. Start here'],
   p: ['descer adalah perintah untuk mengendalikan HP asli dari terminal Kali ini. Sebelum dipakai, nyalakan jembatannya sekali di Pengaturan > Jembatan Kali (tombol di bawah). Setelah itu coba tiga perintah ini berurutan.',
       'descer is the command that controls your real phone from this Kali terminal. Before using it, turn the bridge on once in Settings > Kali bridge (button below). Then try these three commands in order.'],
   c: [['descer status', 'Cek jembatan jalan dan lihat keadaan HP: baterai, volume, kecerahan, senter.', 'Check the bridge works and see the phone state: battery, volume, brightness, torch.', 1],
       ['descer help', 'Daftar semua perintah (versi singkat).', 'List of all commands (short version).', 1],
       ['descer panduan', 'Tur singkat langsung di terminal, berguna kalau layar panduan ini sedang tidak dibuka.', 'A short tour right in the terminal, handy when this guide is not open.', 1]],
   open: 1},
  {t: ['2. Senter & getar', '2. Torch & vibration'],
   p: ['Perintah paling mudah untuk mengecek apakah semuanya sudah tersambung.', 'The easiest commands to check that everything is connected.'],
   c: [['descer torch', 'Nyalakan/matikan senter (tanpa argumen = ganti).', 'Toggle the flashlight (no argument = toggle).', 1],
       ['descer torch on', 'Paksa senter menyala. Pakai off untuk mematikan.', 'Force the torch on. Use off to turn it off.', 1],
       ['descer vibrate 500', 'Getarkan HP 500 milidetik. Angka boleh diganti.', 'Vibrate the phone for 500 ms. Change the number freely.', 1]]},
  {t: ['3. Volume & kecerahan', '3. Volume & brightness'],
   p: ['Angka 0-100 = nilai pas. Pakai +N atau -N untuk naik/turun dari nilai sekarang. Tanpa angka = cuma lihat nilai sekarang. Kecerahan butuh izin "Ubah setelan sistem".',
       '0-100 = exact value. Use +N or -N to go up/down from now. No number = just show the current value. Brightness needs the "Modify system settings" permission.'],
   c: [['descer volume', 'Lihat volume media sekarang.', 'Show the current media volume.', 1],
       ['descer volume 40', 'Set volume media ke 40%.', 'Set media volume to 40%.', 1],
       ['descer volume +10', 'Naikkan volume 10 poin.', 'Raise the volume by 10 points.', 1],
       ['descer brightness 70', 'Set kecerahan layar ke 70%.', 'Set screen brightness to 70%.', 1],
       ['descer brightness -10', 'Redupkan 10 poin.', 'Dim by 10 points.', 1]]},
  {t: ['4. Notifikasi', '4. Notifications'],
   p: ['Membaca notifikasi HP butuh izin Aksesibilitas Desktop Launcher. Kebalikannya juga bisa: kirim notifikasi dari terminal ke desktop launcher.',
       'Reading phone notifications needs the Accessibility permission for Desktop Launcher. The reverse works too: send a notification from the terminal to the launcher desktop.'],
   c: [['descer notif 5', 'Tampilkan 5 notifikasi terakhir.', 'Show the last 5 notifications.', 1],
       ['descer notif --watch', 'Pantau notifikasi baru secara live. Berhenti dengan tombol ^C di bar tombol.', 'Watch new notifications live. Stop with the ^C key on the key bar.', 1],
       ['descer notif clear', 'Hapus riwayat notifikasi yang tercatat.', 'Clear the recorded notification history.', 0],
       ['descer notify "Judul" "Isi pesan"', 'Munculkan kartu notifikasi di desktop launcher (geser ke kanan untuk menutupnya).', 'Show a notification card on the launcher desktop (swipe right to dismiss).', 0],
       ['descer toast "Halo dari Kali"', 'Pesan singkat di bawah layar desktop.', 'A short message at the bottom of the desktop.', 0]]},
  {t: ['5. Aplikasi & clipboard', '5. Apps & clipboard'],
   p: ['descer apps menampilkan "nama paket" lalu nama aplikasi. Nama paket itulah yang dipakai descer launch.',
       'descer apps prints "package name" then the app name. The package name is what descer launch uses.'],
   c: [['descer apps', 'Daftar semua aplikasi di HP.', 'List all apps on the phone.', 1],
       ['descer apps | grep -i whatsapp', 'Cari aplikasi tertentu: gabungkan dengan grep.', 'Find a specific app: combine it with grep.', 0],
       ['descer launch com.whatsapp', 'Buka aplikasi lewat nama paketnya.', 'Open an app by its package name.', 0],
       ['descer clip', 'Baca isi clipboard HP (hanya saat launcher sedang tampil).', 'Read the phone clipboard (only while the launcher is shown).', 1],
       ['echo "halo" | descer clip set', 'Isi clipboard HP dari keluaran perintah lain.', 'Fill the phone clipboard from another command\'s output.', 0]]},
  {t: ['6. Koneksi & kunci', '6. Connectivity & lock'],
   p: ['Wi-Fi, data seluler, dan mode pesawat butuh root. Tanpa root, perintahnya cuma membuka pengaturan Android-nya. Kosongkan on/off untuk mengganti keadaan.',
       'Wi-Fi, mobile data and airplane mode need root. Without root the command only opens the Android settings. Leave on/off empty to toggle.'],
   c: [['descer bt', 'Nyalakan/matikan Bluetooth.', 'Toggle Bluetooth.', 0],
       ['descer wifi off', 'Matikan Wi-Fi (butuh root).', 'Turn Wi-Fi off (needs root).', 0],
       ['descer lock', 'Kunci layar HP seperti menekan tombol power.', 'Lock the phone screen like the power button.', 0]]},
  {t: ['7. Tips & kalau error', '7. Tips & troubleshooting'],
   p: ['• "jembatan mati": nyalakan di Pengaturan > Jembatan Kali.\n• "tidak bisa tersambung": biarkan Desktop Launcher tetap jalan di latar belakang.\n• Perintah bisa digabung pipa, misalnya: descer notif 20 | grep -i otp\n• Mau ngetik perintah sendiri? Ketuk baris kursor di terminal supaya keyboard HP muncul.',
       '• "bridge is off": turn it on in Settings > Kali bridge.\n• "cannot reach": keep Desktop Launcher running in the background.\n• Commands can be piped, e.g.: descer notif 20 | grep -i otp\n• Want to type your own command? Tap the cursor line in the terminal so the phone keyboard appears.'],
   c: []}
];
function termGuide() {
  if (!termUI || termUI.querySelector('.tguide')) return;
  const en = LANG === 'en', pick = a => a[en ? 1 : 0];
  const close = () => box.remove();
  const use = (cmd, go) => { close(); termSend(cmd + (go ? '\r' : '')); tFocus(); };
  const rows = [];
  for (const g of GUIDE) {
    rows.push(el('h3', '', pick(g.t)), el('p', '', pick(g.p)));
    if (g.open) rows.push(btn('tgopen', () => { close(); settings('ctl'); }, en ? 'Open Settings > Kali bridge' : 'Buka Pengaturan > Jembatan Kali'));
    for (const [cmd, id, enTxt, safe] of g.c) {
      rows.push(el('div', 'tgrow',
        el('code', '', cmd),
        el('span', '', en ? enTxt : id),
        el('div', 'tgbtn', btn('', () => use(cmd, false), en ? 'Type' : 'Ketik'), safe ? btn('go', () => use(cmd, true), en ? 'Run' : 'Jalankan') : null)));
    }
  }
  const box = el('div', 'tselect tguide',
    el('div', 'tselbar', el('b', '', en ? 'descer Guide' : 'Panduan descer'), btn('', close, en ? 'Close' : 'Tutup')),
    el('div', 'tgbody', el('div', 'tgnote', en ? '"Type" puts the command at the prompt so you can edit it; "Run" sends it with Enter.' : '"Ketik" menaruh perintah di prompt supaya bisa diubah dulu; "Jalankan" langsung mengirimnya dengan Enter.'), ...rows));
  box.addEventListener('contextmenu', e => e.stopPropagation());
  if (kbOn) kbSet(false);
  termUI.append(box);
}

Object.assign(TR, {id: {"File": "File", "Edit": "Edit", "View": "Tampilan", "Terminal": "Terminal", "Tabs": "Tab", "Help": "Bantuan", "New Tab": "Tab Baru", "Close Tab": "Tutup Tab", "Close Window": "Tutup Jendela", "Copy": "Salin", "Paste": "Tempel", "Select All": "Pilih Semua", "Select Text…": "Pilih Teks…", "Preferences…": "Preferensi…", "Zoom In": "Perbesar", "Zoom Out": "Perkecil", "Normal Size": "Ukuran Normal", "Show Key Bar": "Tampilkan Bar Tombol", "Show Scrollbar": "Tampilkan Scrollbar", "Fullscreen": "Layar Penuh", "Set Title…": "Atur Judul…", "Set Title": "Atur Judul", "Reset": "Reset", "Reset and Clear": "Reset dan Bersihkan", "Restart Session": "Mulai Ulang Sesi", "Previous Tab": "Tab Sebelumnya", "Next Tab": "Tab Berikutnya", "Hide Kali login message": "Sembunyikan pesan login Kali", "About": "Tentang", "Terminal Preferences": "Preferensi Terminal", "Selected. Tap Edit > Copy to copy": "Terpilih. Ketuk Edit > Salin untuk menyalin", "Kali Linux is not installed": "Kali Linux belum terpasang", "Invalid color": "Warna tidak valid", "Saving image…": "Menyimpan gambar…", "General": "Umum", "Appearance": "Tampilan", "Colors": "Warna", "Background": "Latar", "Interface": "Antarmuka", "Show key bar at the bottom": "Tampilkan bar tombol di bawah", "Reset all terminal preferences?": "Reset semua preferensi terminal?", "Restore defaults": "Kembalikan ke bawaan", "Font": "Font", "Font size": "Ukuran font", "Line spacing": "Jarak baris", "Letter spacing": "Jarak huruf", "Cursor shape": "Bentuk kursor", "Block": "Blok", "Underline": "Garis bawah", "I-Beam": "Garis tegak", "Cursor blinks": "Kursor berkedip", "Default (monospace)": "Bawaan (monospace)", "My own font (Settings > Font)": "Font sendiri (Pengaturan > Font)", "Presets": "Preset", "Custom colors (hex, e.g. #1e1e2e)": "Warna kustom (hex, mis. #1e1e2e)", "Text": "Teks", "Cursor": "Kursor", "Selection": "Seleksi", "Solid color": "Warna polos", "Image": "Gambar", "Transparent": "Transparan", "Opacity of the background color (lower = more see-through)": "Opasitas warna latar (makin kecil makin tembus)", "The terminal window shows your desktop wallpaper through it.": "Jendela terminal menampilkan wallpaper desktop di belakangnya.", "Image shade (lower = clearer picture)": "Kegelapan gambar (makin kecil makin jelas)", "Image set. Tap a picture below to change it.": "Gambar terpasang. Ketuk gambar di bawah untuk mengganti.", "Choose a picture from your phone storage.": "Pilih gambar dari penyimpanan HP.", "Remove image": "Hapus gambar", "Show scrollbar": "Tampilkan scrollbar", "descer Guide": "Panduan descer", "Phone keyboard": "Keyboard HP", "Tap the cursor line": "Ketuk baris kursor", "Tap anywhere on the screen": "Ketuk di mana saja pada layar", "The keyboard only appears when you tap. The ⌨ key on the key bar also shows/hides it.": "Keyboard hanya muncul saat kamu mengetuk. Tombol ⌨ di bar tombol juga menampilkan/menyembunyikannya.", "Tap the cursor line to type": "Ketuk baris kursor untuk mengetik"}});
Object.assign(TR.en, {"PILIH": "SELECT", "TEMPEL": "PASTE", "Salin": "Copy", "Tutup": "Close", "Tersalin": "Copied", "Unduh & pasang Kali": "Download & install Kali", "Mulai lagi": "Start again", "Menyimpan gambar…": "Saving image…"});
Object.assign(TR.en, {"Jembatan Kali": "Kali bridge", "Jembatan Kali ke HP": "Kali to phone bridge", "Di terminal Kali ketik: descer help (panduan: menu Bantuan > Panduan descer)": "In the Kali terminal type: descer help (guide: menu Help > descer Guide)", "Bisa menyalakan senter, mengatur kecerahan dan volume, melihat dan memantau notifikasi, mengirim notifikasi ke desktop, clipboard, dan membuka aplikasi.": "Turn on the flashlight, set brightness and volume, view and watch notifications, send notifications to the desktop, use the clipboard and open apps.", "Wi-Fi dan data seluler butuh root; tanpa root hanya membuka pengaturan. Hanya Kali di launcher ini yang bisa memakainya (pakai token acak, hanya lewat 127.0.0.1).": "Wi-Fi and mobile data need root; without root it only opens settings. Only Kali inside this launcher can use it (random token, 127.0.0.1 only)."});
