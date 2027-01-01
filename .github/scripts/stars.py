"""Gambar grafik pertumbuhan star ke docs/stars.svg (tanpa layanan pihak ketiga)."""
import json, os, urllib.request
from datetime import datetime, timezone

def fetch(repo, token):
    out, page = [], 1
    while True:
        req = urllib.request.Request(f"https://api.github.com/repos/{repo}/stargazers?per_page=100&page={page}",
            headers={"Accept": "application/vnd.github.star+json", "Authorization": f"Bearer {token}", "User-Agent": "stars"})
        data = json.load(urllib.request.urlopen(req))
        out += [datetime.fromisoformat(s["starred_at"].replace("Z", "+00:00")) for s in data]
        if len(data) < 100: return sorted(out)
        page += 1

def draw(dates, now):
    W, H, L, R, T, B = 800, 340, 56, 28, 70, 44
    n = len(dates); top = max(5, -(-n // 5) * 5)
    t0 = (dates[0] if dates else now).timestamp() - 86400; t1 = max(now.timestamp(), t0 + 86400)
    x = lambda t: L + (t - t0) / (t1 - t0) * (W - L - R)
    y = lambda v: H - B - v / top * (H - T - B)
    path = f"M{L},{y(0):.1f}"
    for i, d in enumerate(dates):
        path += f" H{x(d.timestamp()):.1f} V{y(i + 1):.1f}"
    path += f" H{W - R}"
    s = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" font-family="Segoe UI,Arial,sans-serif">',
         '<defs><linearGradient id="a" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#22d3ee" stop-opacity=".45"/><stop offset="1" stop-color="#22d3ee" stop-opacity="0"/></linearGradient></defs>',
         f'<rect width="{W}" height="{H}" rx="16" fill="#0f172a"/>',
         f'<text x="{L}" y="36" fill="#f8fafc" font-size="20" font-weight="700">Pertumbuhan Star</text>',
         f'<text x="{W - R}" y="36" fill="#fbbf24" font-size="20" font-weight="700" text-anchor="end">★ {n}</text>']
    for i in range(6):
        v = top * i // 5
        s.append(f'<line x1="{L}" x2="{W - R}" y1="{y(v):.1f}" y2="{y(v):.1f}" stroke="#334155"/><text x="{L - 10}" y="{y(v) + 4:.1f}" fill="#94a3b8" font-size="12" text-anchor="end">{v}</text>')
    for i in range(5):
        t = t0 + (t1 - t0) * i / 4
        s.append(f'<text x="{x(t):.1f}" y="{H - 16}" fill="#94a3b8" font-size="12" text-anchor="{["start","middle","middle","middle","end"][i]}">{datetime.fromtimestamp(t, timezone.utc):%d/%m/%y}</text>')
    s.append(f'<path d="{path} V{y(0):.1f} Z" fill="url(#a)"/><path d="{path}" fill="none" stroke="#22d3ee" stroke-width="3" stroke-linejoin="round"/></svg>')
    return "".join(s)

if __name__ == "__main__":
    dates = fetch(os.environ["GITHUB_REPOSITORY"], os.environ["GITHUB_TOKEN"])
    open("docs/stars.svg", "w", encoding="utf-8").write(draw(dates, datetime.now(timezone.utc)))
