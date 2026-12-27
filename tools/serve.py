#!/usr/bin/env python3
"""Local preview server with live reload.

    python3 tools/serve.py          then open http://localhost:8000

Serves the site (so the PDF.js previews work too) and watches the files: when any .typ file under docs/ is saved, the
articles are rebuilt into index.html with tools/build-articles.py, and any open tab reloads itself. They are also
rebuilt on start, to catch edits made while the server was off. Edits to index.html, style.css or other site files also
reload the tab. Typst errors are printed here, and an article that doesn't compile keeps its last good version.
"""
import http.server, os, pathlib, subprocess, sys, threading, time

ROOT = pathlib.Path(__file__).resolve().parent.parent
PORT = int(sys.argv[1]) if len(sys.argv) > 1 else 8000
WATCH = ("*.html", "*.css", "*.js", "docs/**/*.typ", "docs/*.pdf")
RELOAD = b"""<script>
(()=>{let v;const poll=async()=>{try{const r=await fetch("/__version",{cache:"no-store"});const n=await r.text();
if(v&&n!==v)return location.reload();v=n;}catch{}setTimeout(poll,700);};poll();})();
</script>"""
version = str(time.time())


def snapshot():
    times = {}
    for pat in WATCH:
        for p in ROOT.glob(pat):
            try:
                times[p] = p.stat().st_mtime_ns
            except FileNotFoundError:  # editors may replace a file while saving it
                pass
    return times


def build():
    subprocess.run([sys.executable, str(ROOT / "tools" / "build-articles.py")])


def watch():
    global version
    seen = snapshot()
    build()
    while True:
        time.sleep(0.4)
        now = snapshot()
        if now == seen:
            continue
        changed = {p for p in now.keys() | seen.keys() if now.get(p) != seen.get(p)}
        if any(p.suffix == ".typ" for p in changed):
            print("rebuilding articles...", flush=True)
            build()
            # The build changed index.html; don't treat that as a second edit. Anything else saved during the build
            # still counts as one, so it is picked up on the next round.
            index = ROOT / "index.html"
            now[index] = snapshot().get(index)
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
