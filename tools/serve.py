#!/usr/bin/env python3
"""Local preview server with live reload.

    python3 tools/serve.py          then open http://localhost:8000

Serves the site (so the PDF.js previews work too) and watches the files: when a docs/*.typ or docs/bounds/*.typ file is saved, the article
is rebuilt into index.html with tools/build-articles.py, and any open tab reloads itself. Edits to index.html,
style.css or other site files also reload the tab. Typst errors are printed here and the old page is kept.
"""
import http.server, os, pathlib, subprocess, sys, threading, time

ROOT = pathlib.Path(__file__).resolve().parent.parent
PORT = int(sys.argv[1]) if len(sys.argv) > 1 else 8000
WATCH = ("*.html", "*.css", "*.js", "docs/*.typ", "docs/bounds/*.typ", "docs/*.pdf")
RELOAD = b"""<script>
(()=>{let v;const poll=async()=>{try{const r=await fetch("/__version",{cache:"no-store"});const n=await r.text();
if(v&&n!==v)return location.reload();v=n;}catch{}setTimeout(poll,700);};poll();})();
</script>"""
version = str(time.time())


def snapshot():
    return {p: p.stat().st_mtime for pat in WATCH for p in ROOT.glob(pat) if "build-tmp" not in p.parts}


def watch():
    global version
    seen = snapshot()
    while True:
        time.sleep(0.4)
        now = snapshot()
        if now == seen:
            continue
        changed = {p for p in now.keys() | seen.keys() if now.get(p) != seen.get(p)}
        if any(p.suffix == ".typ" for p in changed):
            print("rebuilding articles...", flush=True)
            subprocess.run([sys.executable, str(ROOT / "tools" / "build-articles.py")])
            now = snapshot()  # index.html just changed; don't treat that as a second edit
        seen = now
        version = str(time.time())
        print("reload:", ", ".join(sorted(str(p.relative_to(ROOT)) for p in changed)), flush=True)


class Handler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *a, **k):
        super().__init__(*a, directory=str(ROOT), **k)

    def log_message(self, *a):
        pass

    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

    def do_GET(self):
        path = self.path.split("?")[0].split("#")[0]
        if path == "/__version":
            return self.reply(version.encode(), "text/plain")
        if path in ("/", "/index.html"):
            html = (ROOT / "index.html").read_bytes().replace(b"</body>", RELOAD + b"</body>", 1)
            return self.reply(html, "text/html; charset=utf-8")
        super().do_GET()

    def reply(self, body, ctype):
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


threading.Thread(target=watch, daemon=True).start()
print(f"Serving {ROOT} at http://localhost:{PORT}  (live reload on; Ctrl+C to stop)", flush=True)
http.server.ThreadingHTTPServer(("127.0.0.1", PORT), Handler).serve_forever()
