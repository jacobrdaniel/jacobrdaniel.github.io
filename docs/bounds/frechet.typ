
#import "../conf.typ" : *
#import "@preview/cetz:0.5.3"
#show: conf

*Theorem (Fréchet Inequalities)*. Consider two logical propositions $A, B$ with associated probabilities of being true. Then, 
$
  max{0, PP(A) + PP(B) - 1} <= PP(A and B) <= min{PP(A), PP(B)}
$ <conjunction-part>
and
$
  max{PP(A), PP(B)} <= PP(A or B) <= min{1, PP(A) + PP(B)}.
$ <disjunction-part> \

_Proof._ Obviously, we have
$
  PP(A) + PP(B) - PP(A or B) = PP(A and B)
$
and because $PP(A or B) <= 1$, we can then say
$
  PP(A) + PP(B) - 1 <= PP(A and B).
$
Additionally, given that $0 <= PP(A and B)$ but $PP(A) + PP(B) - 1$ is not guaranteed to be greater
than zero, we know that:
$
  PP(A and B) >= 0 "for all" PP(A) + PP(B) - 1 < 0, hwide "and" \
  PP(A and B) >= PP(A) + PP(B) - 1 "for all" PP(A) + PP(B) - 1 >= 0.
$
These conditions can be restated as
$
  max{PP(A) + PP(B) - 1, 0} <= PP(A and B).
$
Next, recall the identities
$
  PP(A and B) = PP(A | B) PP(B), hwide "and" \
  PP(A and B) = PP(B and A) = PP(B | A) PP(A).
$
Using the fact that $PP(B | A) <= 1$ and $PP(A | B) <= 1$, we know that
$
  PP(A and B) <= PP(A) hwide "and" hwide PP(B and A) <= PP(B).
$
Given the fact that $PP(A and B) = PP(B and A)$, however, we can establish the _tighest_ upper bound
to be
$
  PP(A and B) <= min{PP(A), PP(B)}.
$
Thus, the overall inequality becomes
$
  max{0, PP(A) + PP(B) - 1} <= PP(A and B) <= min{PP(A), PP(B)}
$
which is the same as the @conjunction-part. #h(1fr) $square$

#pagebreak()

Next, we wish to show the inequality as seen in @disjunction-part. First, consider that
$
  PP(A or B) = PP(A) + PP(B) - PP(A and B),
$
and the fact that
$
  PP(A) + PP(B) - min{PP(A), PP(B)} &<= PP(A) + PP(B) - PP(A and B) \
  &<= PP(A) + PP(B) - max{0, PP(A) + PP(B) - 1}.
$
Note that the leftmost term
$
  PP(A) + PP(B) - min{PP(A), PP(B)} = cases(
    PP(A) &" if" min{PP(A), PP(B)} = PP(B),
    PP(B) &" if" min{PP(A), PP(B)} = PP(B),
).
$
Thus, we can rewrite this term as
$
  PP(A) + PP(B) - min{PP(A), PP(B)} = max{PP(A), PP(B)},
$
and thus
$
  max{PP(A), PP(B)} <= PP(A or B.)
$
On the other hand, we go through similar steps to find
$
  PP(A) + PP(B) - max{0, PP(A) + PP(B) - 1} &= cases(
    PP(A) + PP(B) &" if" PP(A) + PP(B) < 1,
    1 &" if" PP(A) + PP(B) > 1.
  ) \
  &= min{1, PP(A) + PP(B)}.
$
Thus, the full inequality for $PP(A or B)$ becomes
$
  max{PP(A), PP(B)} <= PP(A or B) <= min{1, PP(A) + PP(B)}
$
which is the same as @disjunction-part. #h(1fr) $square$
