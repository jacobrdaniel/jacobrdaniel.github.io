
#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf

*Lemma.* Let $X, Y$ be two random variables such that $EE[abs(X Y)] < oo$. Then,
$
  abs(EE[X Y]) <= EE[abs(X Y)].
$
_Proof (Discrete Case)._
$
  EE[abs(X Y)] &= sum_(x in S_X) sum_(y in S_Y) abs(x y) PP(X = x, Y = y) \
  &>= sum_(x in S_X) sum_(y in S_Y) x y PP(X = x, Y = y) = EE[X Y]
$
and
$
  EE[X Y] &= sum_(x in S_X) sum_(y in S_Y) x y PP(X = x, Y = y) \
  &>= sum_(x in S_X) sum_(y in S_Y) -abs(x y) PP(X = x, Y = y) = - EE[abs(X Y)].
$
Therefore,
$
  -EE[abs(X Y)] <= EE[X Y] <= EE[abs(X Y)] wide therefore abs(EE[X Y]) <= EE[abs(X Y)]
$
finishing the lemma (_Note: the continuous case is essentially the same_). #h(1fr) $square$

*Theorem (Cauchy-Schwarz Inequality).* Let $X, Y$ be random variables such that $EE[X^2] < oo$ and $EE[Y^2] < oo$. Then,
$
  abs(EE[X Y]) <= {EE[X^2]}^(1/2) med {EE[Y^2]}^(1/2).
$
_Proof._ First, using the lemma above, we know that
$
  abs(EE[X Y]) <= EE[abs(X Y)],
$
so by showing that the inequality
$
  EE[abs(X Y)] <= {EE[X^2]}^(1/2) med {EE[Y^2]}^(1/2)
$
holds, we complete the proof. Note that the inequality above is simply Hölder's inequality with the case of
$p = q = 2$. Its right hand side is finite by assumption, so $EE[abs(X Y)] < oo$ and the lemma does apply. Thus, we have completed the proof. #h(1fr) $square$
