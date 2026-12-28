
#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf

*Theorem (Jensen's Inequality).* Let $X$ be a random variable such that $EE[abs(X)] < oo$ and let
$phi : D -> RR$ be a convex function, where $D subset.eq RR$ is an interval and $S_X subset.eq D$. Then, the following holds:
$
  phi(EE[X]) <= EE[phi(X)].
$

_Proof (Finite Discrete Case)._ Recall that for a function $phi$ to be convex, we require that for all $x, y in D$ and $theta in [0, 1]$
$
  phi(theta x + (1 - theta)y) <= theta phi(x) + (1-theta) phi(y).
$
Suppose that $X$ is a discrete random variable with a _finite_ support $S_X := {x_1, x_2, ..., x_n}$ and probability mass function $p_i := PP(X = x_i)$. Then, the proof aims to show that
$
  phi(sum_(k=1)^(n) x_k med p_k) <= sum_(k=1)^(n) phi(x_k) med p_k.
$
In order to do this, we shall use mathematical induction on $n$. The case $n=1$ is immediate, as both sides equal $phi(x_1)$. Consider the base case of $n=2$, where $p_1 + p_2 = 1$. Then,
we have
$
  phi(x_1 p_1 + x_2 p_2) = phi(x_1 p_1 + (1 - p_1) x_2) \ 
  <= p_1 phi(x_1) + (1-p_1) phi(x_2) = p_1 phi(x_1) + p_2 phi(x_2) = EE[phi(X)],
$
thus showing that the base case holds. Next, we have the inductive hypothesis, assuming that for some arbitrary integer
$n >= 2$, and for any points $x_1, ..., x_n in D$ and weights $p_1, ..., p_n >= 0$, the inequality
$
  phi(sum_(k=1)^(n) x_k p_k) <= sum_(k=1)^(n) phi(x_k) p_k, wide sum_(k=1)^(n) p_k = 1
$
holds true. Then, we can perform the inductive step, now assuming that $p_1 + dots + p_(n+1) = 1$. This implies
$
  sum_(k=1)^(n) p_k = 1 - p_(n+1).
$
If $p_(n+1) = 1$, then all of the other weights are zero and both sides equal $phi(x_(n+1))$. Otherwise, $p_(n+1) < 1$ and we have
$
  sum_(k=1)^(n) p_k/(1-p_(n+1)) = 1.
$
These new weights are non-negative and sum to one, so the inductive hypothesis applies to them, and their weighted average of
$x_1, ..., x_n$ lies in the interval $D$. It follows from this that we have
$
  phi(EE[X]) = phi(sum_(k=1)^(n+1) x_k p_k) = phi(p_(n+1) x_(n+1) + sum_(k=1)^n p_k x_k) \
  = phi(p_(n+1) x_(n+1) + (1 - p_(n+1)) sum_(k=1)^(n) (p_k/(1-p_(n+1))) x_k) \
  <= p_(n+1) phi(x_(n+1)) + (1 - p_(n+1)) phi(sum_(k=1)^(n) (p_k/(1-p_(n+1))) x_k) \
  <= p_(n+1) phi(x_(n+1)) + sum_(k=1)^(n) phi(x_k) p_k wide ("inductive hypothesis") \
  = sum_(k=1)^(n+1) p_k phi(x_k) = EE[phi(X)] wide 
  therefore phi(EE[X]) <= EE[phi(X)].
$
This completes the proof. #h(1fr) $square$


// TODO: Continuous-Case Proof