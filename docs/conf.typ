// Shared style for Applied Probability notes.
// Usage in another document:
//
//   #import "notes.typ": conf, Var, Cov, Corr, ind
//   #show: conf.with(title: "My Document Title")
//
//   = Heading
//   Body text and math using Var(X), Cov(X, Y), Corr(X, Y), ind.


#let conf(title: none, font-size: 12pt, body) = {
  set document(title: title) if title != none
  set text(font: "Times New Roman", size: font-size)
  set page(numbering: "I.", number-align: center, margin: (x: 25mm, y: 23mm))
  set heading(numbering: "1.1.1.1")
  set par(leading: 0.5em)
  set math.equation(numbering : "(1)")
  show math.equation.where(block: true): set block(above: 1em, below: 1em)
  show math.equation: set text(font: ("TeX Gyre Termes Math", "New Computer Modern Math"))
  show heading.where(level: 1): set text(size: 15pt)
  show heading.where(level: 2): set text(size: 13pt)
  body
}

#let hwide = h(1em)
#let Var = math.op("Var")
#let Cov = math.op("Cov")
#let Corr = math.op("Corr")
#let ind = math.bb("1")

// Wrap a drawing (such as a CeTZ canvas) in this so that the website's HTML build shows it too, as an SVG.
#let drawing(body) = if "html" in dictionary(std) {
  context if target() == "html" { html.frame(body) } else { body }
} else { body }
