
#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf

*Lemma.* Let $X, Y$ be two random variables. Then,
$
  abs(EE[X Y]) <= EE[abs(X Y)].
$
_Proof._
$
  EE[abs(X Y)] = sum_(x in S_X) sum_(y in S_Y) abs(x y) PP(X = x, Y = y)
  >= sum_(x in S_X) sum_(y in S_Y) x y PP(X = x, Y = y) = EE[X Y].
$
and
$
  EE[X Y] = sum_(x in S_X) sum_(y in S_Y) x y PP(X = x, Y = y) >= sum_(x in S_X) sum_(y in S_Y) -abs(x y) PP(X = x, Y = y)
  = - EE[abs(X Y)].
$
Therefore,
$
  -EE[abs(X Y)] <= EE[X Y] <= EE[abs(X Y)] wide therefore EE[X Y] <= EE[abs(X Y)]
$
finishing the lemma (_Note: the continuous case is essentially the same_). #h(1fr) $square$

*Theorem (Cauchy-Schwartz Inequality).* Let $X, Y$ be random variables. Then,
$
  abs(EE[X Y]) <= abs(EE[X]) med abs(EE[Y]).
$
_Proof._ First, using the lemma above, we know that
$
  abs(EE[X Y]) <= EE[abs(X Y)],
$
so by showing that the inequality
$
  EE[abs(X Y)] <= abs(EE[X]) med abs(EE[Y])
$
holds, we complete the proof. Note that the inequality above is simply Hölder's inequality with the case of
$p = q = 2$. Thus, we have completed the proof. #h(1fr) $square$
