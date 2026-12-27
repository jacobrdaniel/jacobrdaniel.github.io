
#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf

= Probability Spaces, $sigma$-Fields, and Random Variables

Before beginning our discussion on the axioms of probability, we must first _attempt_ to outline a rigorous
and suitable mathematical representation of what randomness even is. In probability theory, a random experiment is any
repeatable observation or procedure wherein the outcome does not have some purely deterministic behavior (i.e. we cannot
surely predict it), although the set of possible outcomes is known beforehand. 

== Probability Spaces
It follows to discuss the choice of rigorous definition of these random experiments: the _probability space._ A probability 
space is usually denoted by a tuple $(Omega, cal(F), PP)$. Each element of this tuple is outlined below.

- The *sample space* ($Omega$) is the set of all possible outcomes within a random experiment.
  - For example, if the random experiment is rolling a dice, we have $Omega := {1, 2, 3, 4, 5, 6}$.

- The *event space* ($cal(F)$) is the set of all possible _events_ within a random experiment.
  - An _event_ is a collection of possible _outcomes_. For example, an _event_ when rolling a die would be
    rolling an even or odd number.
  - Each element of the sample space is a subset of the event space.
  - The event space is a $sigma$-field.

- The *probability measure* ($PP$) is a mapping from $cal(F)$ to $(0, oo]$ which satisifies Kolmogorov's axioms of
  of probability, which will be discussed later.

_Note: Most literature uses the notation of $(Omega, cal(F), PP)$ or $(S, cal(A), PP)$ interchangeably._

== $sigma$-Fields
The event space $cal(F)$ is a $sigma$-field with respect to the sample space $Omega$, meaning it satisfies the following:

+ $Omega in cal(F)$.

+ If $B in cal(F)$, then $B^c in cal(F)$.

+ If ${B_n}_(n>=1)$ is such that $B_n in cal(F)$ for all $n >= 1$, then we $union.big_(n=1)^(oo) B_n in cal(F)$. 


== Random Variables
#v(1em)
#figure(
  drawing(cetz.canvas({
    import cetz.draw: *
    set-style(stroke: 0.7pt)

    // The sample space, with three outcomes in it.
    hobby(
      (-1.5, 0.1), (-0.9, 1.35), (0.4, 1.5), (1.4, 0.7), (1.2, -0.8), (0, -1.3), (-1.2, -0.95),
      close: true, fill: luma(50%, 12%),
    )
    content((-1.55, 1.35), $Omega$)

    // The real number line.
    line((2.6, -1), (8.6, -1), mark: (start: "stealth", end: "stealth", fill: black))
    content((8.95, -1), $RR$)

    // Each outcome is sent to one point of the line; the last two share theirs.
    let outcomes = (
      (at: (0.3, -0.7), to: 3.9, bend: 0.5, label: $omega_1$),
      (at: (-0.1, 0.1), to: 6.7, bend: 1.0, label: $omega_2$),
      (at: (0.2, 0.9), to: 6.7, bend: 1.4, label: $omega_3$),
    )
    for (at, to, bend, label) in outcomes {
      bezier(
        at, (to, -0.9), (2.2, at.at(1) + bend), (to - 0.3, at.at(1) + bend),
        mark: (end: "stealth", fill: black),
      )
      circle(at, radius: 0.06, fill: black)
      circle((to, -1), radius: 0.06, fill: black)
      content(at, label, anchor: "east", padding: 0.14)
    }
    content((3.9, -1.4), $X(omega_1)$)
    content((6.7, -1.4), $X(omega_2) = X(omega_3)$)
    content((4, 2.15), $X : Omega -> RR$)
  })),
  caption: [
    A random variable $X$ maps each outcome $omega$ in the sample space $Omega$ to a real number $X(omega)$.
    Different outcomes may be mapped to the same number.
  ],
) <random-variable-map>
=== Supports of Random Variables
The support of a random variable $X$ (denoted $S_X$), is the set of all values $X$ can take on, more formally defined as
the smallest set $S subset.eq RR$ such that $PP(X in S) = 1$.

#pagebreak()
= Kolmogorov's Axioms and Some Consequences
\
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

#pagebreak()

= Functions Related to Random Variables
== Discrete Random Variables
Let $X : Omega mapsto RR$ be some random variable. Then, $X$ is more specifically referred to as a _discrete random_ variable
if and only if its support $S_X$ is _countable_ (i.e. it is either finite or countably infinite). Recall that a countably
infinite set is one such that all of its elements can be paired/mapped one-to-one with the set of natural numbers $NN$.

=== Probability Mass Functions (PMFs)




== Continuous Random Variables