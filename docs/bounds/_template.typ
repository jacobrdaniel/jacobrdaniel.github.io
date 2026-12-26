// Template for a Probability Bounds article. Copy it to docs/bounds/<id>.typ, where <id> is the entry's id from
// docs/bounds/README.md (for example markov.typ for Markov's inequality), and write the article.
// tools/build-articles.py (run by tools/serve.py on save, and by the pre-commit hook) then gives the entry an article
// page titled with its name from the tree, and the tree links to it instead of showing "Article coming soon".
// Files whose names start with "_", like this one, are skipped.
//
// No title is needed: the page shows the entry's name. Use more than one "=" heading, since a lone "=" heading at
// the top is taken to be a title and dropped.

#import "../conf.typ": conf, Var, Cov, Corr, ind
#show: conf

= Statement

Let $X$ be a random variable with $X >= 0$. For every $a > 0$,
$ PP(X >= a) <= (EE[X]) / a. $

= Proof

= Discussion
