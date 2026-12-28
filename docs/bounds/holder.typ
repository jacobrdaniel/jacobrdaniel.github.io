#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf


*(Young's Inequality).* Fix $a, b > 0$ and $p, q > 1$ such that
$
  1/p + 1/q = 1.
$
Then,
$
  a^p/p + b^q/q >= a b.
$
By using this famous inequality, some results to come will be much easier to prove.

*Theorem (Hölder's Inequality).* Let $X, Y$ be random variables and fix $p, q > 1$ such that
$
  1/p + 1/q = 1.
$
Then,
$
  EE[abs(X Y)] <= {EE[abs(X)^p]}^(1/p) thick {EE[abs(Y)^q]}^(1/q).
$
_Proof._ Define $a, b > 0$ as
$
  a := abs(X)/{EE[abs(X)^p]}^(1/p), wide b := abs(Y)/{EE[abs(Y)^q]}^(1/q).
$
Then, by using Young's inequality, we have
$
  abs(X)^p/(p EE[abs(X)^p]) + abs(Y)^q/(q EE[abs(Y)^q]) >= (abs(X Y))/({EE[abs(X)^p]}^(1/p) med {EE[abs(Y)^q]}^(1/q)).
$
By taking the expectation on the left hand side of the inequality, we have
$
 EE[abs(X)^p]/(p EE[abs(X)^p]) + EE[abs(Y)^q]/(q EE[abs(Y)^q]) = 1/p + 1/q = 1.
$
And on the right hand, side we have
$
  EE[abs(X Y)]/({EE[abs(X)^p]}^(1/p) med {EE[abs(Y)^q]}^(1/q)).
$
Thus, the total inequality becomes
$
  EE[abs(X Y)]/({EE[abs(X)^p]}^(1/p) med {EE[abs(Y)^q]}^(1/q)) <= 1,
$
which obviously becomes
$
  EE[abs(X Y)] <= {EE[abs(X)^p]}^(1/p) med {EE[abs(Y)^q]}^(1/q)
$
which is the desired result. #h(1fr) $square$