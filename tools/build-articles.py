#!/usr/bin/env python3
"""Rebuild the Typst articles embedded in index.html.

Each article sits in index.html between
    <!-- typst-article src="docs/NAME.typ" -->
    <!-- /typst-article -->
and this script replaces what is between the markers with the document compiled to HTML (math as MathML).
Headings move down one level so the article's "=" headings sit under the page title (a lone "=" heading that opens
the document is taken as its title and dropped, since the page shows the title). Numbered equations get their numbers.

Probability Bounds articles are made for you: each docs/bounds/ID.typ (ID being an entry's id in the tree's data, see
docs/bounds/README.md) gets its own article page, generated between the "bound-articles" markers in index.html, titled
with the entry's name from the tree, and linked from the tree. Remove the file and its page goes too. Files whose names
start with "_" (such as _template.typ) are skipped. The tree's formulas (the "f" values in that data, in Typst math) are
compiled between the "bound-formulas" markers.

Run it after editing a .typ file:   python3 tools/build-articles.py
The pre-commit hook in .githooks runs it for you whenever a .typ file is committed.
Needs Typst 0.15 or newer (HTML export).
"""
import html, json, pathlib, re, shutil, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
INDEX = ROOT / "index.html"
BOUNDS = re.compile(r"(<!-- bound-articles:[^\n]*-->\n)(.*?)(<!-- /bound-articles -->)", re.S)
FORMULAS = re.compile(r"(<!-- bound-formulas:[^\n]*-->\n)(.*?)(<!-- /bound-formulas -->)", re.S)
BLOCK = re.compile(r'(<!-- typst-article src="([^"]+)" -->)(.*?)(\n[ \t]*<!-- /typst-article -->)', re.S)


def typst_body(src, text=None):
    """The <body> of a Typst file compiled to HTML; with text, src is only a name for that Typst source."""
    # The snap build of Typst can only read and write non-hidden folders under home, not /tmp or stdout.
    tmp = ROOT / "tools" / "build-tmp"
    tmp.mkdir(exist_ok=True)
    out = tmp / "out.html"
    try:
        if text is not None:
            src = "tools/build-tmp/" + src
            (ROOT / src).write_text(text, encoding="utf-8")
        r = subprocess.run(["typst", "compile", "--root", str(ROOT), "--features", "html", "--format", "html", str(ROOT / src), str(out)],
                           capture_output=True, text=True)
        if r.returncode or not out.exists():
            sys.exit(f"build-articles: Typst could not compile {src}\n{r.stderr}")
        html = out.read_text(encoding="utf-8")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    return re.search(r"<body>(.*)</body>", html, re.S).group(1)


# Typst's HTML export drops "#h(1fr)", the space that pushes the rest of a line to the right (such as the square that ends
# a proof). Articles are compiled through this wrapper, which leaves a marker in its place for push_right below.
FILL = """#show h: it => if it.amount == 1fr { html.elem("span", attrs: (class: "h-fill")) } else { it }
#include "/%s"
"""


def push_right(body):
    """Wrap what follows an "#h(1fr)" in its paragraph in <span class="push-right">, which style.css sets to the right."""
    return re.sub(r'\s*<span class="h-fill"></span>\s*((?:(?!</?p\b|<span class="h-fill">).)*?)\s*</p>',
                  r' <span class="push-right">\1</span></p>', body, flags=re.S)


def compile_html(src):
    body = push_right(typst_body("article.typ", FILL % src))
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
    # The rule may also come from a local file the document imports, such as docs/conf.typ.
    source = (ROOT / src).read_text(encoding="utf-8")
    for imp in re.findall(r'^\s*#import\s+"([^"]+\.typ)"', source, re.M):
        f = (ROOT / src).parent / imp
        if f.is_file():
            source += "\n" + f.read_text(encoding="utf-8")
    numbered = re.search(r"^\s*#?set\s+math\.equation\([^)]*numbering", source, re.M)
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


def bounds_data(text):
    """The entries of the Probability Bounds tree, from the JSON in index.html."""
    data = re.search(r'<script type="application/json" id="bounds-data">(.*?)</script>', text, re.S)
    return json.loads(data[1])["nodes"] if data else []


def bound_formulas(text):
    """One <span data-f="ID"> per entry with its formula as MathML, one <math> per line of the formula."""
    source = '#let Var = math.op("Var")\n'
    for n in bounds_data(text):
        lines = n["f"] if isinstance(n["f"], list) else [n["f"]]
        source += f'#html.elem("span", attrs: ("data-f": "{n["id"]}"))[' + "".join(f"${f}$" for f in lines) + "]\n"
    body = typst_body("formulas.typ", source)
    return "".join(s + "\n" for s in re.findall(r'<span data-f=.*?</span>', body, re.S))


def bound_pages(text):
    """The generated article pages for docs/bounds/*.typ, one <section> each, in tree order."""
    names = {n["id"]: n["n"] for n in bounds_data(text)}
    order = list(names)
    files = sorted((ROOT / "docs" / "bounds").glob("[!_]*.typ"),
                   key=lambda f: (order.index(f.stem) if f.stem in names else len(order), f.stem))
    pages = []
    for f in files:
        slug = f.stem
        if slug not in names:
            print(f"build-articles: docs/bounds/{f.name} matches no entry in the tree; it gets a page, but nothing links to it")
        title = html.escape(names.get(slug, slug.replace("-", " ").capitalize()), quote=False)
        pages.append(f"""<section class="page article bound-article" id="page-bound-{slug}" data-parent="bounds" hidden>
  <a class="back-link" href="#bounds:{slug}">&larr; Probability Bounds</a>
  <h2>{title}</h2>
  <p class="article-meta">Probability Bounds</p>
  <p class="bound-lineage" data-bound="{slug}"></p>
  <div class="article-body">
    <!-- typst-article src="docs/bounds/{f.name}" -->
    <!-- /typst-article -->
  </div>
</section>
""")
    return "".join(pages)


def main():
    text = INDEX.read_text(encoding="utf-8")
    # First lay out the Probability Bounds article pages (empty), then fill every article below.
    text0 = text
    text = BOUNDS.sub(lambda m: m[1] + bound_pages(text0) + m[3], text)
    text = FORMULAS.sub(lambda m: m[1] + bound_formulas(text0) + m[3], text)
    old = {m[2]: m[3] for m in BLOCK.finditer(text0)}
    found, failed = [], []

    # An article that doesn't compile keeps its last good version, so it doesn't hold up the others.
    def rebuild(m):
        found.append(m[2])
        try:
            return m[1] + "\n" + compile_html(m[2]) + m[4]
        except SystemExit as e:
            print(e, file=sys.stderr)
            failed.append(m[2])
            return m[1] + old.get(m[2], "") + m[4]

    new = BLOCK.sub(rebuild, text)
    if not found:
        sys.exit("build-articles: no typst-article markers found in index.html")
    text = text0
    if new != text:
        INDEX.write_text(new, encoding="utf-8")
    print("build-articles: " + ", ".join(found) + (" (updated)" if new != text else " (unchanged)"))
    if failed:  # still an error for the pre-commit hook and the deploy
        sys.exit("build-articles: NOT updated, fix the errors above: " + ", ".join(failed))


main()
