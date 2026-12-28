#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf


*Theorem (Second Moment Method).* Let $X >= 0$ be a random variable such that $0 < EE[X^2] < oo$. Then, we have
$
  PP(X > 0) >= EE[X]^2/(EE[X^2]).
$
_Proof (Discrete Case)._ First, note that
$
  EE[X thick II_{X>0}] = sum_(x in S_X) x med II_{x > 0} PP(X = x)
  = sum_(x in S_X) x PP(X = x) = EE[X].
$
It is important to remember that this holds because $X >= 0$. Also note that because the indicator function $II_{dot}$ can only take on values of zero or one, $II^2_{dot} = II_{dot}$. As a result of this, we also have
$
  EE[II^2_{X > 0}] = EE[II_{X > 0}] = PP(X > 0).
$
Moreover, the indicator function is _also_ a random variable. Thus, defining $Y := II_{X>0}$, we can
employ the Cauchy-Schwarz inequality alongside the derivations above to show that
$
  EE[X Y]^2 &<= EE[X^2] EE[Y^2] \
  ==> EE[X]^2 &<= EE[X^2] PP(X > 0) \
  ==> PP(X > 0) &>= EE[X]^2/(EE[X^2]),
$
which is the inequality we wished to show. #h(1fr) $square$