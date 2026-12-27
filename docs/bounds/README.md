# Probability Bounds articles

Each entry on the Probability Bounds tree can have an article written in Typst. Save it here as `<id>.typ`, using
the file name from the table below (start from `_template.typ`). `tools/build-articles.py` turns every such file
into an article page titled with the entry's name, and the tree links to it. Entries without a file show
"Article coming soon".

`python3 tools/serve.py` rebuilds the page whenever a file here is saved, and the pre-commit hook rebuilds it when
a `.typ` file is committed. The ids and
the formulas come from the tree's data in `index.html` (`<script id="bounds-data">`). After changing a formula there
(the `f` values, in Typst math), run `python3 tools/build-articles.py`.

| File | Entry |
|---|---|
| `azuma.typ` | Azuma's inequality |
| `bennett.typ` | Bennett's inequality |
| `bernstein.typ` | Bernstein inequalities |
| `berry-esseen.typ` | Berry–Esseen theorem |
| `bobkov.typ` | Bobkov's inequality |
| `boole.typ` | Boole's inequality (union bound) |
| `borell-tis.typ` | Borell–TIS inequality |
| `bretagnolle-huber.typ` | Bretagnolle–Huber inequality |
| `brs.typ` | BRS inequality |
| `cantelli.typ` | Cantelli's inequality |
| `cauchy-schwarz.typ` | Cauchy–Schwarz inequality |
| `chebyshev.typ` | Chebyshev's inequality |
| `cheeger.typ` | Cheeger bound |
| `chernoff.typ` | Chernoff bound |
| `chung-erdos.typ` | Chung–Erdős inequality |
| `concentration.typ` | Concentration inequality |
| `correlation.typ` | Correlation inequality |
| `doob-martingale.typ` | Doob martingale |
| `doob.typ` | Doob's martingale inequality |
| `eaton.typ` | Eaton's inequality |
| `entropy-power.typ` | Entropy power inequality |
| `etemadi.typ` | Etemadi's inequality |
| `frechet.typ` | Fréchet inequalities |
| `gauss.typ` | Gauss's inequality |
| `gaussian-correlation.typ` | Gaussian correlation inequality |
| `gaussian-isoperimetric.typ` | Gaussian isoperimetric inequality |
| `gibbs.typ` | Gibbs' inequality |
| `gronwall.typ` | Grönwall's inequality |
| `hoeffding.typ` | Hoeffding's inequality |
| `hoeffding-lemma.typ` | Hoeffding's lemma |
| `hsu-robbins-erdos.typ` | Hsu–Robbins–Erdős theorem |
| `holder.typ` | Hölder's inequality |
| `janson.typ` | Janson inequality |
| `jensen.typ` | Jensen's inequality |
| `khintchine.typ` | Khintchine inequality |
| `kolmogorov.typ` | Kolmogorov's inequality |
| `kunita-watanabe.typ` | Kunita–Watanabe inequality |
| `le-cam.typ` | Le Cam's theorem |
| `lenglart.typ` | Lenglart's inequality |
| `lorden.typ` | Lorden's inequality |
| `marcinkiewicz-zygmund.typ` | Marcinkiewicz–Zygmund inequality |
| `markov.typ` | Markov's inequality |
| `mcdiarmid.typ` | McDiarmid's inequality |
| `multi-chebyshev.typ` | Multidimensional Chebyshev inequality |
| `paley-zygmund.typ` | Paley–Zygmund inequality |
| `pinsker.typ` | Pinsker's inequality |
| `axioms.typ` | Axioms of Probability |
| `ross.typ` | Ross's conjecture |
| `sanov.typ` | Sanov's theorem |
| `second-moment.typ` | Second moment method |
| `stochastic-gronwall.typ` | Stochastic Gronwall inequality |
| `talagrand.typ` | Talagrand's concentration inequality |
| `titu.typ` | Titu's lemma |
| `van-den-berg-kesten.typ` | Van den Berg–Kesten inequality |
| `ville.typ` | Ville's inequality |
| `vitale.typ` | Vitale's random Brunn–Minkowski inequality |
| `vysochanskij-petunin.typ` | Vysochanskij–Petunin inequality |
