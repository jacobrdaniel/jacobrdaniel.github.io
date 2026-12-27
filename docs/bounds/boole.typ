
#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf

*Theorem (Boole's Inequality).* Let $(S, cal(A), PP)$ be a probability space and ${A_n}_(n>=1)$ be a countable collection of 
events. Then, the following holds:
$
  PP(union.big_(n=1)^(oo) A_n) <= sum_(n=1)^(oo) PP(A_n).
$
_Proof._ Define the collection of sets ${B_n}_(n>=1)$ such that $B_1 = A_1$ and 
$
  B_n := A_n without [union.big_(k=1)^(n-1) A_k] "for each integer" n >= 2.
$
Given that the collection ${B_n}_(n>=1)$ is disjoint and
$
  union.big_(n=1)^(oo) B_n = union.big_(n=1)^(oo) A_n,
$
we then find
$
  PP(union.big_(n=1)^(oo) A_n) = PP(union.big_(n=1)^(oo) B_n) 
  = sum_(n=1)^(oo) PP(B_n) <= sum_(n=1)^(oo) PP(A_n) 
$
thus completing the proof. #h(1fr) $square$.
