#import "@local/evan:1.0.0":*

= Trace <ch-trace>

In @ch-dets, we extracted a single basis-independent number---the determinant---from an endomorphism
$T : V -> V$ of an $n$-dimensional vector space $V$ by looking at how $T$ acts on the one-dimensional space $Lam^n V$.
In this short chapter, we extract a second basis-independent number from $T$ in the same spirit:
the *trace*, denoted $op("tr")(T)$.

== Defining the trace without a basis

Let $V$ be an $n$-dimensional vector space and let $T : V -> V$ be an endomorphism.
When we defined the determinant, we applied $T$ to _all_ $n$ vectors in a wedge product simultaneously:
$bf(v)_1 and dots.c and bf(v)_n |-> T(bf(v)_1) and dots.c and T(bf(v)_n)$.
Now try something gentler: apply $T$ to _one_ vector at a time, and sum over all $n$ positions.

#defn[The derivation map $D_T$ and the trace][
  Let $V$ be an $n$-dimensional vector space and let $T : V -> V$ be an endomorphism.
  Define a linear map $D_T : Lam^n V -> Lam^n V$ on $n$-wedges by
  $ D_T (bf(v)_1 and bf(v)_2 and dots.c and bf(v)_n)
    := &T(bf(v)_1) and bf(v)_2 and dots.c and bf(v)_n \
       &+ bf(v)_1 and T(bf(v)_2) and dots.c and bf(v)_n \
       &+ dots.c + bf(v)_1 and bf(v)_2 and dots.c and T(bf(v)_n). $
  (When $n = 0$, the empty sum gives $D_T = 0$ and $op("tr")(T) = 0$.)
  Because $Lam^n V$ is one-dimensional, the linear map $D_T$ is multiplication by a single scalar.
  We define the *trace* of $T$, denoted $op("tr")(T)$, to be that scalar:
  $ D_T (bf(v)_1 and dots.c and bf(v)_n) = op("tr")(T) dot (bf(v)_1 and dots.c and bf(v)_n). $
] <defn-trace>

Let's pause and verify that $D_T$ really respects the wedge product axioms, so $D_T$ is well-defined and @defn-trace is valid:
- *Distributivity and scaling:* Each of the $n$ summands on the right-hand side is linear in every slot
  because $T$ and the wedge product are linear.
- *Anticommutativity:* Suppose that two input vectors coincide, say $bf(v)_i = bf(v)_j$ with $i < j$.
  In every summand in which $T$ acts on a slot $k$ different from $i$ and $j$,
  the vectors $bf(v)_i$ and $bf(v)_j$ remain untouched and equal, so that summand vanishes.
  Only two summands remain: the $i$th summand (with $T(bf(v)_i)$ in slot $i$ and $bf(v)_i$ in slot $j$)
  and the $j$th summand (with $bf(v)_i$ in slot $i$ and $T(bf(v)_i)$ in slot $j$).
  Swapping slots $i$ and $j$ turns one of these two wedges into the other with a minus sign,
  so they cancel.

Just like our definition of the determinant, this definition makes _no_ mention of a basis.
So whatever number $op("tr")(T)$ turns out to be, it is an intrinsic property of the linear map $T$.

== Computing the trace: the sum of the diagonal entries

If you have seen traces before, you were probably told that the trace of a square matrix is the sum
of its diagonal entries.
Let's prove that our intrinsic definition reproduces that exact formula in _every_ basis.

#thm[Trace as the diagonal sum][
  If an endomorphism $T : V -> V$ of an $n$-dimensional vector space $V$ is encoded in some basis of $V$
  by the $n times n$ matrix $(a_(i j))$, then
  $ op("tr")(T) = a_(11) + a_(22) + dots.c + a_(n n) = sum_(i=1)^n a_(i i). $
] <thm-trace-diag>

#proof[
  Let $bf(v)_1, ..., bf(v)_n$ be the chosen basis of $V$.
  In this basis, each output expands as $T(bf(v)_j) = sum_(i=1)^n a_(i j) bf(v)_i$.
  Substitute this expansion into the $j$th summand of $D_T (bf(v)_1 and dots.c and bf(v)_n)$:
  $ bf(v)_1 and dots.c and T(bf(v)_j) and dots.c and bf(v)_n
    = sum_(i=1)^n a_(i j) (bf(v)_1 and dots.c and underbrace(bf(v)_i, "slot" j) and dots.c and bf(v)_n). $
  Every term with $i != j$ repeats the basis vector $bf(v)_i$ and vanishes.
  Only the $i = j$ term survives, contributing $a_(j j) (bf(v)_1 and dots.c and bf(v)_n)$.
  Summing over all $j = 1, ..., n$ gives
  $ D_T (bf(v)_1 and dots.c and bf(v)_n)
    = (a_(11) + a_(22) + dots.c + a_(n n)) (bf(v)_1 and dots.c and bf(v)_n). $
  Comparing with @defn-trace yields $op("tr")(T) = a_(11) + a_(22) + dots.c + a_(n n)$.
]

#idea[
  If you change basis for an endomorphism $T : V -> V$, the matrix entries can scramble completely---yet
  the sum of the diagonal entries never changes.
]

#example(title: [Concrete trace calculations])[
  - *Identity map:* On an $n$-dimensional space $V$, the identity $op("id")_V$ has matrix $I_n$
    with $n$ ones on the diagonal, so $op("tr")(op("id")_V) = n = dim V$.
  - *Rotation in $RR^2$:* Counterclockwise rotation by an angle $theta$ has matrix $mat(cos theta, -sin theta; sin theta, cos theta)$,
    so its trace is $2 cos theta$.
  - *Shift on $PP_2$:* Earlier we encoded the shift map $S : PP_2 -> PP_2$, given by $(S f)(x) = f(x + 1)$, in the basis $(1, x, x^2)$
    as $mat(1, 1, 1; 0, 1, 2; 0, 0, 1)$, so $op("tr")(S) = 1 + 1 + 1 = 3$.
  - *Cyclic shift on $x + y + z = 0$:* In @ch-dets, we encoded the map $T$ given by $T(⟨x, y, z⟩) = ⟨y, z, x⟩$ in the basis
    $bf(v)_1 = ⟨1, 0, -1⟩$ and $bf(v)_2 = ⟨0, 1, -1⟩$ via $T(bf(v)_1) = -bf(v)_2$ and $T(bf(v)_2) = bf(v)_1 - bf(v)_2$.
    That matrix is $mat(0, 1; -1, -1)$, so $op("tr")(T) = 0 + (-1) = -1$.
    Notice that this trace matches $2 cos(120 degree) = -1$!
]

== Properties of the trace

Unlike the determinant, the trace is _linear_ in the map $T$.
And although matrix multiplication is not commutative, the trace cannot distinguish $A B$ from $B A$
for matrices $A$ and $B$ of compatible sizes.

#propn[Fundamental properties of the trace][
  1. *Linearity:* For every finite-dimensional vector space $V$, all endomorphisms $S, T : V -> V$, and every scalar $c$,
     $ op("tr")(S + T) = op("tr")(S) + op("tr")(T) #h(2em) "and" #h(2em) op("tr")(c T) = c dot op("tr")(T). $
  2. *Commutativity inside the trace:* If $A$ is an $m times n$ matrix and $B$ is an $n times m$ matrix,
     then $A B$ (an $m times m$ matrix) and $B A$ (an $n times n$ matrix) have the same trace:
     $ op("tr")(A B) = op("tr")(B A). $
] <propn-trace-props>

#proof[
  Linearity follows immediately either from $D_(S+T) = D_S + D_T$ and $D_(c T) = c D_T$
  or from adding and scaling diagonal entries of matrices.

  For the second identity, write out the diagonal entries of $A B$ and $B A$ using the entrywise
  multiplication formula from @sec-matrix-mult:
  $ op("tr")(A B) = sum_(i=1)^m (A B)_(i i) = sum_(i=1)^m sum_(j=1)^n A_(i j) B_(j i)
    = sum_(j=1)^n sum_(i=1)^m B_(j i) A_(i j) = sum_(j=1)^n (B A)_(j j) = op("tr")(B A). $
  Switching the order of summation does the entire job.
]

#example(title: [Testing $op("tr")(A B) = op("tr")(B A)$ on rectangular matrices])[
  Take the $2 times 3$ matrix $A = mat(1, 2, 3; 4, 5, 6)$ and the $3 times 2$ matrix
  $B = mat(1, 0; 0, 1; 2, -1)$.
  Then
  $ A B = mat(7, -1; 16, -1) #h(1.5em) "and" #h(1.5em) B A = mat(1, 2, 3; 4, 5, 6; -2, -1, 0). $
  The two products do not even have the same _size_, yet
  $op("tr")(A B) = 7 + (-1) = 6$ and $op("tr")(B A) = 1 + 5 + 0 = 6$!
]

== $star.filled$ The link between trace and determinant

Wait: why did our basis-free definition of trace use the same space $Lam^n V$ as our definition of the determinant?
Let $T : V -> V$ be an endomorphism of an $n$-dimensional vector space $V$, and consider perturbing the identity map
by a small multiple of $T$, forming $op("id")_V + t T$ for a real variable $t$.
Evaluating $Lam^n (op("id")_V + t T)$ on a wedge $bf(v)_1 and dots.c and bf(v)_n$ gives
$ (bf(v)_1 + t T(bf(v)_1)) and (bf(v)_2 + t T(bf(v)_2)) and dots.c and (bf(v)_n + t T(bf(v)_n)). $
Expand this product in powers of $t$:
- The $t^0$ term picks $bf(v)_i$ from every factor, giving $1 dot (bf(v)_1 and dots.c and bf(v)_n)$.
- The $t^1$ term picks $t T(bf(v)_i)$ from exactly one factor and $bf(v)_j$ from all the rest,
  giving precisely $t dot D_T (bf(v)_1 and dots.c and bf(v)_n) = t op("tr")(T) (bf(v)_1 and dots.c and bf(v)_n)$.
- The $t^n$ term picks $t T(bf(v)_i)$ from every factor, giving $t^n det(T) (bf(v)_1 and dots.c and bf(v)_n)$.

Hence, as a polynomial in $t$ (for $n >= 2$; when $n = 1$, we simply have $det(op("id")_V + t T) = 1 + op("tr")(T) t$ since $op("tr")(T) = det(T)$),
$ det(op("id")_V + t T) = 1 + op("tr")(T) t + dots.c + det(T) t^n. $
In calculus language, the trace is the derivative of $det(op("id")_V + t T)$ at $t = 0$:
whereas $det(T)$ measures how $T$ scales volume, $op("tr")(T)$ measures the _first-order rate of change_
of volume when you nudge the identity map in the direction of $T$.
In Phase IV, we will see this exact polynomial again in a slight disguise---the characteristic polynomial.

== Exercises

#exer[
  For every positive integer $n$, prove that no $n times n$ real matrices $A$ and $B$ satisfy
  $ A B - B A = I_n. $
  What happens if we replace $RR$ with $FF_2$ (try $n = 2$)?
]

#exer[
  Let $V$ be a finite-dimensional vector space, and let $T : V -> V$ be an idempotent endomorphism
  (meaning that $T compose T = T$; a projection is a typical example).
  Recall from Chapter 11 that $V = ker T plus.o op("im") T$.
  By choosing a basis adapted to this direct sum, prove that $op("tr")(T) = rank(T)$.
]

#exer[
  Let $A, B, C$ be $n times n$ matrices.
  #set enum(numbering: "(a)")
  + Prove the cyclic property $op("tr")(A B C) = op("tr")(B C A) = op("tr")(C A B)$.
  + Give an explicit example of three $2 times 2$ matrices
    showing that $op("tr")(A B C)$ need _not_ equal $op("tr")(A C B)$.
]

#exer[
  Suppose that $A$ is an $m times n$ real matrix and $B$ is an $n times m$ real matrix with $m > n$.
  Show that $A B$ cannot equal the $m times m$ identity matrix $I_m$.
  (Can you prove this fact in two ways---once using rank, and once using trace?)
]

#exer[
  For a nonnegative integer $n$, compute $op("tr")(T)$ for the "write a polynomial backwards" map $T : PP_n -> PP_n$ defined by
  $ T(a_0 + a_1 x + dots.c + a_n x^n) = a_n + a_(n-1) x + dots.c + a_0 x^n. $
  (Be careful about the parity of $n$.)
]
