
#import "../conf.typ" : *
#show: conf

*Kolmogorov's Axioms of Probability*

$
  PP(Omega) = 1 wide ("Axiom One").
$ <axiom-one>

$
  PP(A) >= 0 "for all" A in cal(F) wide ("Axiom Two").
$ <axiom-two>

$
  PP(union.big_(n=1)^(oo) A_n) = sum_(n=1)^(oo) PP(A_n) "whenever" A_i inter A_j = emptyset hwide "for all" i != j hwide ("Axiom Three").
$ <axiom-three>
Note that the third axiom is often (and will be) referred to as _countable additivity._

*Theorem.* $PP(emptyset) = 0$.

_Proof._ Define the sequence of events ${A_n}_(n>=1)$ by $A_1 = Omega$ and $A_n = emptyset$ for all $n > 1$. Then $union.big_(n=1)^(oo) A_n = Omega$, and $A_i inter A_j = emptyset$ for all $i != j$, so Axiom Three applies to this sequence. Together with Axiom One, it gives
$
  1 = PP(Omega) &= PP(union.big_(n=1)^(oo) A_n) \
  &= sum_(n=1)^(oo) PP(A_n) = PP(A_1) + sum_(n=2)^(oo) PP(A_n) \
  &= PP(Omega) + sum_(n=2)^(oo) PP(emptyset) = 1 + sum_(n=2)^(oo) PP(emptyset).
$
Subtracting $1$ from both sides leaves
$
  sum_(n=2)^(oo) PP(emptyset) = 0.
$ <empty-sum>

By Axiom Two, every term of this sum satisfies $PP(emptyset) >= 0$. A sum of nonnegative terms is zero only if each term is zero, so $PP(emptyset) = 0$. #h(1fr) $square$ 

*Theorem.* A collection of events $A_1, A_2, ..., A_n in cal(F)$ such that $A_i inter A_j = emptyset$ for all $i != j$ is such that
$
  PP(union.big_(k=1)^(n) A_k) = sum_(k=1)^(n) PP(A_k).
$
_Proof._ Define a sequence of events ${B_(k)}_(k>=1)$ such that $B_k = A_k$ for all $1 <= k <= n$ and $B_k = emptyset$ for all $k > n$. Then, using Axiom Three
and the previously proved fact that $PP(emptyset) = 0$, we have
$
  PP(union.big_(k=1)^(n) A_k) = PP(union.big_(k=1)^(oo) B_k) = sum_(k=1)^(oo) PP(B_k) \ 
  = sum_(k=1)^(n) PP(A_k) + sum_(k=n+1)^(oo) PP(B_k) = sum_(k=1)^(n) PP(A_k) + sum_(k=n+1)^(oo) PP(emptyset) 
  = sum_(k=1)^(n) PP(A_k).
$
Giving us the result of
$
  PP(union.big_(k=1)^(n) A_k) = sum_(k=1)^(n) PP(A_k),
$
completing the proof. #h(1fr) $square$

#pagebreak()

*Theorem.* For an event $A in cal(F)$, let $A^c$ denote its complement. Then, we have
$
  PP(A^c) = 1 - PP(A).
$
_Proof._ From the proof above, we know that the set of events ${A, A^c}$ is obviously pairwise disjoint, which allows us to
perform
$
  1 = PP(Omega) = PP(A union A^c) = PP(A) + PP(A^c)
$
which obviously yields the result
$
  PP(A^c) = 1 - PP(A)
$
completing the proof. #h(1fr) $square$

*Theorem.* Consider two events $A, B in cal(F)$ such that $A subset.eq B$. Then, we have
$
  PP(A) <= PP(B).
$
_Proof._ Using a combination of the fact that $B = A union (A^c inter B)$ and $A inter (A ^C inter B) = emptyset$, we have
$
  PP(B) = PP(A union (A^c inter B)) = PP(A) + PP(A^c inter B) >= P(A) wide square.
$

*Theorem (Boole's Inequality).*
$
  PP(union.big_(n=1)^(oo) A_n) <= sum_(n=1)^(oo) PP(A_n).
$
_Proof._ Define the collection of sets ${B_n}_(n>=1)$ such that $B_1 = A_1$ and 
$
  B_k := A_k without [union.big_(k=1)^(n-1) A_k] "for each integer" n >= 2.
$
Given that the collection ${B_n}_(n>=1)$ is disjoint and
$
  union.big_(n=1)^(oo) B_n = union.big_(n=1)^(oo) A_n,
$
we then find
$
  PP(union.big_(n=1)^(oo) A_n) = PP(union.big_(n=1)^(oo) B_n) 
  = sum_(n=1)^(oo) PP(B_n) <= sum_(n=1)^(oo) PP(B_n)
$
thus proving the original theorem's claim. #h(1fr) $square$


#pagebreak()
*Theorem.* Consider a countable collection of events ${A_n}_(n>=1)$. Then
$
  A_n subset.eq A_(n+1) "for all" n >=1 ==> lim_(n->oo) PP(A_n) = PP(union.big_(n=1)^(oo) A_n).
$
_Proof._ Define a collection of events ${B_n}_(n>=1)$ such that
$
  B_1 := A_1 wide B_k := A_k without A_(k-1) "for all" k >= 2.
$
Then, the following is true (and relevant) with respect to ${B_n}_(n>=1)$:

+ ${B_n}_(n>=1)$ is a pariwise disjoint collection of events,
+ $union.big_(k=1)^(n) B_k = union.big_(k=1)^(n) A_k$, and
+ $union.big_(n=1)^(oo) B_n = union.big_(n=1)^(oo) A_n$.

Then, our proof follows rather easily from these attributes:
$
  PP(union.big_(k=1)^(oo) A_k) &= PP(union.big_(k=1)^(oo) C_k) \
  &= sum_(k=1)^(oo) PP(C_k) = lim_(n->oo) sum_(k=1)^(n) PP(C_k) \
  &= lim_(n->oo) PP(union.big_(k=1)^(n) C_k) = lim_(n->oo) PP(A_n).
$
#h(1fr) $square$

*Corollary.* Consider a countable collection of events ${A_n}_(n>=1)$. Then,
$
  A_n supset.eq A_(n+1) "for all" n >= 1 ==> lim_(n->oo) PP(A_n) = PP(inter.big_(n=1)^(oo) A_n).
$
_Proof._ Recall that 
$
  A_(n) supset.eq A_(n+1) "for all" n >= 1 "also means" A^c_n subset.eq A^c_(n+1) "for all" n >= 1, "too".
$
As a result of this, we can use the theorem to show
$
  lim_(n->oo) PP(A_n) = PP(union.big_(n=1)^(oo) A^(c)_(n)) 
  = PP((union.big_(n=1)^(oo) A_n)^c) = PP(inter.big_(n=1)^(oo) A_n),
$
quickly completing this corollary. #h(1fr) $square$