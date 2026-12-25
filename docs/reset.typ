
#set text(font : "Times New Roman", size : 12pt)
#set page(numbering : "I.", number-align : center)
#set heading(numbering : "1.1.1.1")

#align(center)[#title[Optimal Resetting of Random Searches on the Integer Lattice: Analysis and Simulations]]


= Introduction
Consider a discrete-time Markov chain (DTMC) ${X_n}_(n>=0)$ which is attempting to perform a random search on the
integer lattice (that is, the state space of the chain is $cal(S) = ZZ$) with the transition probabilities
$
  p(x, 0) = r wide p(x, x+1) = p wide p(x, x-1) = q wide "for all" x in cal(S) 
$ 
such that $p + q + r = 1$ and $p != q$ necessarily. In addition, define the _first hitting-time_ as
$
  sigma_x := inf{n >= 0 : X_n = x} wide "for each" x in cal(S).
$
The overall goal of a random search over the integer lattice is to eventually arrive at some desired state $x_"final"$
by traversing across the state space $cal(S)$, beginning this process at some initial state $x_"init"$. So, the value of $sigma_x_"final"$
serves as a benchmark, providing a metric on the "waiting time" for our search to finally complete. Given that $sigma_((dot))$ is 
indeed a random variable, the best means of benchmarking the performance of this random search is to inquire about the _expected_
time until we reach this desired state, denoted mathematically with:
$
  EE[sigma_(x_"final") | X_0 = x_"init"].
$
In my research, I have discussed the various values and properties of a random search traversing the integer lattice 
in the case wherein $p(x, 0) = 0$ for all $x in cal(S)$ (i.e. there is no "return-to-zero" mechanic involved). However, 
three interesting questions which arise from having this nonzero $p(x, 0)$ are the following:

+ _Is having a p(x, 0) > 0 potentially beneficial to this random search?_
+ _Is there some optimal value of $p(x, 0)$ which maximizes this benefit in speed?_ 
+ _If there is an optimal $p(x, 0)$, is there some analytical means of determining it?_

This paper aims to clearly answer all three of these questions.

#pagebreak()

= Derivations

Consider the case wherein the initial and (desired) final states of this random search are denoted by $x, y in cal(S)$
respectively. As shorthand, we will use the following notation(s):
$
  EE[sigma_y | X_0 = x] = EE_(x)[sigma_y] = mu_x.
$
Now, using the total law of expectation, we begin to derive some results for $mu_x$.
$
    mu_x = EE[mu_x | X_1] &= sum_(z in cal(S)) EE_(x)[sigma_y | X_1 = z] PP(X_1 = z | X_0 = x) \
    &= sum_(z in cal(S)) (1 + EE_(z)[sigma_y]) p(x, z) = sum_(z in cal(S)) (1 + mu_z) p(x, z) \
    &= (1 + mu_0)p(x, 0) + (1 + mu_(x+1))p(x, x+1) + (1 + mu_(x-1))p(x, x-1) \
    &= 1 + r mu_0 + p mu_(x+1) + q mu_(x-1) \
    therefore mu_x &= 1 + r mu_0 + p mu_(x+1) + q mu_(x-1).
$
The final line of this simplification, when combined with the conditions of
$
  p, q, r > 0 wide p + q + r = 0 wide mu_y = y,
$
actually can (and will) be treated as _difference equation_, allowing for us to solve for a more useful
expression for $mu_x = EE[sigma_y | X_0 = x]$. In order to do so, we must find $mu_x$ in the form
$
  mu_x = mu^((p))_(x) + mu^((h))_(x),
$
where $mu^((p))_x$ and $mu^((h))_(x)$ are the particular and homogeneous solutions, respectively. Rearraging the original
expression for $mu_x$, we begin by solving for the homogeneous solution:
$
  p mu_(x+1) - mu_x + q mu_(x-1) = -(1 + r mu_0),
$
and assuming a form of $mu^((h))_(x) = lambda^(x)$, we continue with
$
  p lambda^(x+1) - lambda^x + q lambda^(x-1) &= 0 \
  p lambda^2 - lambda + q &= 0 \
  therefore lambda_(1,2) &= (1 plus.minus sqrt(1 - 4 p q))/(2 p).
$

// PUT NOTE HERE ABOUT ROOTS BEING REAL AND DISTINCT LATER
// ALSO STATE THAT IT IS C_1 LAMBDA_1 + C_2 LAMBDA_2

#pagebreak()
Next, we solve for the particular solution of the difference equation by assuming the form of  $mu^((p))_(x) = K$. Then,
we are left with the equation
$
  p K - K + q K &= -(1 + r mu_0) \
  K &= 1/r + a_0 \
  therefore mu^((p))_(x) &= a_0 + 1/r.
$
Combining the homogeneous and particular solutions of the difference equations yields
$
  mu_x = C_1 lambda^(x)_(1) + C_2 lambda^(x)_2 + 1/r + mu_(0).
$
Next, using the boundary conditions and the values of $lambda_(1,2)$, we can find the particular values for the coefficients.
Firstly, consider 

#lorem(100)