

#set text(font : "Times New Roman", size : 10pt)
#set page(numbering : "I.", number-align : center)
#set heading(numbering : "1.1.1.1")
#set math.equation(numbering : "(1)")

= Random Walks on the Integer Lattice

== Introduction
Consider a discrete-time Markov chain (DTMC) with a countable state space $cal(S) = ZZ$ and a transition probability matrix $P := [p(x, y)]_(x, y in cal(S))$ such that $p(x, x+1) = p$ and $p(x, x-1) = q = 1 - p$ for all $x in cal(S)$. We wish to discuss the properties and behavior of this random walk on the integer lattice. 

=== Defining the Traversal Random Variables 

Consider the sequence of iid random variables ${R_n}_(n>=0)$ which represent the number of steps in
the (literal) right direction, where $R_n ~ "Bin"(n, p)$. Then, it becomes obvious that the number
of steps in the (again, literally) left direction can also be described as the sequence of iid random variables ${L_n}_(n>=0)$, where we have $L_n ~ n - R_n$. Note that the number of left steps has
the associated expectation of
$
  EE[L_n] = EE[n - R_n] = EE[n] - EE["Bin"(n, p)] = n - n p = n (1 - p) = n q.
$ <expected-left-steps>
By inspection of @expected-left-steps, one can see that $L_n ~ "Bin"(n, q)$. Using these definitions, we can derive some expressions related to the value of $X_n$. Using the random variables representing
the steps in either direction, we find that
$
  X_n = X_0 + R_n - L_n = 2 R_n + X_0 - n,
$ <nth-state-without-given>
and if given the initial state $X_0 = i$ for some arbitrary $i in ZZ$,
$
  X_n = i + R_n - L_n = 2 R_n + i - n.
$ <nth-state-with-given>


=== Defining the First-Visit Time
The _first-visit_ time for a state $x in cal(S)$ is defined as
$
  sigma_x := inf{n >= 0 : X_n = x},
$ <first-visit-time>
and the first-visit time for a _collection_ of states in $cal(S)$, say $V subset.eq cal(S)$ is defined as
$
  sigma_(V) := inf{n >= 0 : X_n in V}.
$ <first-visit-time-set>

=== Defining First-Return Times
The _first-return_ time for a state $x in cal(S)$ is defined as
$
  eta_x := inf{n > sigma_x : X_n = x}.
$ <first-return-time>
In a similar fashion to our notation regarding the first-visit times, we denote the first return time to a collection of states $V subset.eq cal(S)$ with
$
 eta_V := inf{n > sigma_V : X_n in V}. 
$ <first-return-time-set>


== Closed-Form Probability Expressions
In this section, we begin to derive some analytical forms for the probability mass functions and cumulative distribution
functions for a collection of random variables of particular interest.

=== Expressions Relating to $X_n$
==== Conditional Probability of $X_n$
By @nth-state-with-given, we find:
$
  PP(X_n = X_0 + k | X_0 = i) = binom(n, (n+k)/2) p^((n+k)/2) (1-p)^((n-k)/2), thick "and" \
  PP(X_n = X_0 - k | X_0 = i) = binom(n ,(n-k)/2) p^((n-k)/2) (1-p)^((n+k)/2).
$ <nth-state-cond-prob-unfull>

Given the setup of the problem, one limitation of this form is the fact that both $(n+k)\/2$ and
$(n-k)\/2$ must be integers. Additionally, both of these above terms must also be less than or equal
to $n$. Thus, the conditional probabilities given in @nth-state-cond-prob-unfull are better
described by the equation:
$
  PP(X_n = X_0 + k | X_0 = i) = 
  cases(
    binom(n, (n+k)/2) p^((n+k)/2) (1-p)^((n-k)/2) & "for" abs(k) <= n "and" abs(k) equiv n med (mod 2)",",
    0 & "otherwise".
  ) 
$ <nth-state-cond-prob-full>

// NOTE: The (mod 2) limitation is best explained if you include the fact that the period of each state is d = 2,
// meaning that once you move to a state in some even or odd number of moves, you require some integer multiple of 2 in order
// to return back to it, which would then cause the total number of moves to be also even or add, as even + odd -> odd and
// obviously even + even -> even.
// 
// I need to include the expression for the transition matrix and mention the period of each state before doing this, 
// but I find it incredibly important that I include this.


==== Cumulative Conditional Probability of $X_n$.
With @nth-state-cond-prob-full, we can find the (conditional) cumulative probability to be:
$
  PP(X_n <= X_0 + k | X_0 = i) 
  = PP(X_n <= i + k) \
  = PP(2 R_n + i - n <= i + k)  
  = PP(R_n <= (n+k)\/2) \
  = sum_(l = 0)^((n+k)\/2) PP(R_n = l) 
  = sum_(l=0)^(floor((n+k)\/2)) PP(R_n = l) 
  = sum_(l=0)^(floor((n+k)\/2)) binom(n, l) p^(l) (1-p)^(n-l).
$ <nth-state-cond-cumprod-full>

=== Expressions Relating to $sigma_((dot))$
==== Conditional Probability of $sigma_((dot))$

Every path that begins with the initial state $i$ and terminates at state $j := i + k$ after $n$ steps has exactly
$
  R_n := (n+k)/2, wide L_n = (n-k)/2.
$ <path-required-steps>




#pagebreak()

== Closed-Form Conditional Expectations
=== Conditional Expectation of $X_n$
$
  EE[X_n | X_0 = i] = sum_(x in ZZ) x med PP(X_n = x | X_0 = i) 
  = sum_(abs(k) <= n) (i + k) med PP(X_n = i + k) \
  = sum_(abs(k) <= n) (i + k) med PP(2 R_n + i - n = i + k) 
  = sum_(abs(k) <= n) (i + k) med PP(R_n = (n + k)\/2) \
  = sum_(abs(k) <= n \ k equiv n (mod 2)) binom(n, (n+k)/2) p^((n+k)/2) (1-p)^((n-k)/2) (i + k).
$ <nth-state-cond-mean-unfull>

To find a simpler expression for @nth-state-cond-mean-unfull, we perform the change of variable $j = (n+k)/2 ==> k = 2j - n$
to find
$
  EE[X_n | X_0 = i] = sum_(j=0)^(n) binom(n, j) p^(j) (1-p)^(n-j) (i + 2j - n) \
  = (i - n) sum_(j=0)^(n) binom(n, j) p^j (1-p)^(n-j) + 2 sum_(j=0)^(n) binom(n, j) j med p^(j) (1-p)^(n-j) \
  = (i - n) + 2 n p = i + n (2p - 1).
$ <nth-state-cond-mean-full>


