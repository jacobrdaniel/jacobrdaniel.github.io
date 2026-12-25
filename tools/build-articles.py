#!/usr/bin/env python3
"""Rebuild the Typst articles embedded in index.html.

Each article sits in index.html between
    <!-- typst-article src="docs/NAME.typ" -->
    <!-- /typst-article -->
and this script replaces what is between the markers with the document compiled to HTML (math as MathML).
Headings move down one level so the article's "=" headings sit under the page title (a lone "=" heading that opens
the document is taken as its title and dropped, since the page shows the title). Numbered equations get their numbers.
Run it after editing a .typ file:   python3 tools/build-articles.py
The pre-commit hook in .githooks runs it for you whenever a .typ file is committed.
Needs Typst 0.15 or newer (HTML export).
"""
import pathlib, re, shutil, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
INDEX = ROOT / "index.html"
BLOCK = re.compile(r'(<!-- typst-article src="([^"]+)" -->)(.*?)(\n[ \t]*<!-- /typst-article -->)', re.S)


def compile_html(src):
    # The snap build of Typst can only write to non-hidden folders under home, not /tmp or stdout.
    tmp = ROOT / "tools" / "build-tmp"
    tmp.mkdir(exist_ok=True)
    out = tmp / "out.html"
    try:
        r = subprocess.run(["typst", "compile", "--features", "html", "--format", "html", str(ROOT / src), str(out)],
                           capture_output=True, text=True)
        if r.returncode or not out.exists():
            sys.exit(f"build-articles: Typst could not compile {src}\n{r.stderr}")
        html = out.read_text(encoding="utf-8")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    body = re.search(r"<body>(.*)</body>", html, re.S).group(1)
    # Typst writes "=" headings as <h2>. A document whose only "=" heading opens it is a title over the whole document:
    # the page already shows the title, so drop that heading, move the rest up a level and take its "1." off their numbers.
    first = re.match(r"\s*<h2>.*?</h2>", body, re.S)
    if first and body.count("<h2>") == 1:
        body = body[first.end():]
        body = re.sub(r"<(/?)h([3-6])\b", lambda m: f"<{m[1]}h{int(m[2]) - 1}", body)
        body = re.sub(r"(<h\d>)1\.(?=\d)", r"\1", body)
    body = re.sub(r"<(/?)h([1-5])\b", lambda m: f"<{m[1]}h{int(m[2]) + 1}", body)
    # All articles share one page, so prefix the ids of labels (and the links to them) with the file's name.
    stem = pathlib.Path(src).stem
    body = re.sub(r'\b(id="|href="#)(?!' + re.escape(stem) + '-)', rf"\g<1>{stem}-", body)
    # Display equations scroll sideways on narrow screens. The scrolling is on a wrapper because overflow on <math> itself
    # makes Firefox wrap the equation like text. With "#set math.equation(numbering: ...)" every display equation is
    # numbered (Typst's HTML export leaves the number out), and a label's id moves to the wrapper, the target of its links.
    numbered = re.search(r"^\s*#set\s+math\.equation\([^)]*numbering", (ROOT / src).read_text(encoding="utf-8"), re.M)
    count = 0

    def wrap(m):
        nonlocal count
        attrs = m[1]
        if 'display="block"' not in attrs:
            return m[0]
        label = re.search(r' id="[^"]*"', attrs)
        math = "<math" + attrs.replace(label[0], "") + ">" + m[2] + "</math>" if label else m[0]
        block = f'<div class="math-block">{math}</div>'
        if not numbered:
            return block.replace('<div class="math-block"', '<div class="math-block"' + label[0], 1) if label else block
        count += 1
        return f'<div class="equation"{label[0] if label else ""}>{block}<span class="eq-num">({count})</span></div>'

    body = re.sub(r"<math\b([^>]*)>(.*?)</math>", wrap, body, flags=re.S)
    # One block element per line, for readable diffs. Only between blocks, so no space appears inside a paragraph.
    body = re.sub(r"(</(?:p|h\d|ol|ul|li|blockquote|figure|div)>)(?!\n)", r"\1\n", body)
    return body.strip()


def main():
    text = INDEX.read_text(encoding="utf-8")
    found = []

    def rebuild(m):
        found.append(m[2])
        return m[1] + "\n" + compile_html(m[2]) + m[4]

    new = BLOCK.sub(rebuild, text)
    if not found:
        sys.exit("build-articles: no typst-article markers found in index.html")
    if new != text:
        INDEX.write_text(new, encoding="utf-8")
    print("build-articles: " + ", ".join(found) + (" (updated)" if new != text else " (unchanged)"))


main()
