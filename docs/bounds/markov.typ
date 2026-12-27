#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf
#show sym.integral: set text(size: 1.25em) // Website: same size set in style.css (#page-bound-markov).

*Theorem (Markov's Inequality).* Let $X$ be a non-negative random variable and fix a constant $k > 0$. Then, the following holds:
$
  PP(X >= k) <= EE[X]/k.
$
\ \ \
_Proof (Discrete Case)._
$
  EE[X] &= sum_(x in S_X) x med PP(X = x) \
  &>= sum_(x in S_X; \ x >= k) x med PP(X = x) \
  &>= sum_(x in S_X; \ x >= k) k med PP(X = x) = k PP(X >= k).
$
Dividing by $k$ for the final inequality yields
$
  PP(X >= k) <= EE[X]/k
$
which completes the proof. #h(1fr) $square$

\ \ \ \ \
_Proof (Continuous Case)._
$
  EE[X] &= integral_(S_X) x f_(X)(x) dif x \
  &>= integral_(S_X; x >=k) x f_(X)(x) dif x \
  &>= k integral_(S_X; x >=k) f_(X)(x) dif x \
  &= k PP(X >= k).
$
Dividing by $k$ for the final inequality yields
$
  PP(X >= k) <= EE[X]/k
$
which completes the proof. #h(1fr) $square$