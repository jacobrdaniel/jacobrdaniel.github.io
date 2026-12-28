
#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf

*Theorem (Gibbs' Inequality).* Consider two discrete probability _distributions_ $X := {x_k}_(1<=k<=n)$ and
$Y := {y_k}_(1<=k<=n)$. Then, 
$
  sum_(k=1)^(n) x_k ln x_k >= sum_(k=1)^(n) x_k ln y_k.
$
_Proof._ First, note that this inequality is equivalent to
$
  sum_(k=1)^(n) x_k (ln x_k - ln y_k) = sum_(k=1)^(n) x_k ln(x_k \/ y_k) >= 0.
$
Recall that the KL divergence of $X$ from $Y$ is defined as
$
  D(X || Y) := sum_(k=1)^(n) x_k ln(x_k \/ y_k).
$
Thus, it suffices to show that the KL divergence of $X$ from $Y$ is non-negative.

Let $S_X := {1 <= k <= n : x_k > 0}$, with the convention $0 ln 0 = 0$. If $y_k = 0$ for some $k in S_X$, then
$D(X || Y) = oo$ and the result is immediate, so assume $y_k > 0$ for all $k in S_X$. Using the fact that
$ln t <= t - 1$ for all $t > 0$, we have
$
  D(X || Y) &= sum_(k in S_X) x_k ln(x_k \/ y_k) = - sum_(k in S_X) x_k ln(y_k \/ x_k) \
  &>= - sum_(k in S_X) x_k (y_k/x_k - 1) = sum_(k in S_X) x_k - sum_(k in S_X) y_k \
  &= 1 - sum_(k in S_X) y_k >= 0,
$
where the last step holds because $sum_(k in S_X) y_k <= sum_(k=1)^(n) y_k = 1$. Thus, we have shown that
$D(X || Y) >= 0$, which, as mentioned beforehand, completes the proof. #h(1fr) $square$
