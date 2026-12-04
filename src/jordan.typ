#import "@local/evan:1.0.0":*

= Jordan form <ch-jordan>

In @ch-eigen, we saw that diagonalizable endomorphisms are a dream:
in an eigenbasis, the matrix of a diagonalizable map is simply diagonal.
Unfortunately, not every endomorphism over $CC$ is diagonalizable---for example,
the matrices $mat(2, 9; -1, 8)$ and $mat(6, 1; 0, 6)$ from @ch-eigen each have only a single line of eigenvectors.

In this chapter, we prove the *Jordan canonical form theorem*, which tells us that our dream
is _almost_ true: every endomorphism of a finite-dimensional $CC$-vector space can be written,
in a suitable basis, as a block-diagonal matrix made of almost-diagonal pieces called Jordan blocks.

== The Jordan form

So that you know exactly where we are heading, let's define Jordan blocks and state the main theorem right away.

#defn[Jordan block][
  For a positive integer $n$ and a scalar $lambda$, a *Jordan block* of size $n$ with eigenvalue $lambda$ is the $n times n$ matrix
  $
    mat(
      lambda, 1, 0, 0, dots.c, 0, 0;
      0, lambda, 1, 0, dots.c, 0, 0;
      0, 0, lambda, 1, dots.c, 0, 0;
      0, 0, 0, lambda, dots.c, 0, 0;
      dots.v, dots.v, dots.v, dots.v, dots.down, dots.v, dots.v;
      0, 0, 0, 0, dots.c, lambda, 1;
      0, 0, 0, 0, dots.c, 0, lambda
    ),
  $
  having $lambda$ on the main diagonal, $1$ on the superdiagonal (the entries immediately above the main diagonal),
  and $0$ everywhere else.
  We allow $n = 1$, so the $1 times 1$ matrix $mat(lambda)$ is a Jordan block.
]

#thm[Jordan canonical form][
  For every endomorphism $T : V -> V$ of a finite-dimensional $CC$-vector space $V$ with $dim V >= 1$,
  there exists a basis of $V$ in which the matrix of $T$ is block-diagonal with Jordan blocks on the diagonal;
  moreover, this matrix is unique up to permuting the blocks.
] <thm-jordan>

A matrix of this shape is said to be in *Jordan form*,
and a basis in which the matrix of $T$ takes Jordan form is called a *Jordan basis*.

Visually, a matrix in Jordan form looks like this (with blank entries equal to $0$):
$
  mat(
    lambda_1, 1;
    0, lambda_1;
    , , lambda_2;
    , , , lambda_3, 1, 0;
    , , , 0, lambda_3, 1;
    , , , 0, 0, lambda_3;
    , , , , , , dots.down;
    , , , , , , , lambda_m, 1;
    , , , , , , , 0, lambda_m
  ).
$

#exer[
  Check that diagonal matrices are precisely the Jordan forms in which every block has size $1 times 1$.
]

Conceptually, @thm-jordan says that $V$ breaks apart as a direct sum
$ V = J_1 plus.o J_2 plus.o dots.c plus.o J_m $
such that $T$ acts independently on each subspace $J_i$ as a single Jordan block with eigenvalue $lambda_i$.
When $dim J_i = 1$, the subspace $J_i$ is spanned by a single $lambda_i$-eigenvector.
When $dim J_i >= 2$, we still get one $lambda_i$-eigenvector (the first basis vector of the block),
while the remaining basis vectors of $J_i$ form a chain linked by the $1$s on the superdiagonal.

#example(title: [Reading off eigenvectors from Jordan form])[
  Let $T : CC^6 -> CC^6$ be given in the standard basis by the Jordan-form matrix
  $
    T = mat(
      5, 0, 0, 0, 0, 0;
      0, 2, 1, 0, 0, 0;
      0, 0, 2, 0, 0, 0;
      0, 0, 0, 7, 0, 0;
      0, 0, 0, 0, 3, 0;
      0, 0, 0, 0, 0, 3
    ).
  $
  Reading the columns directly gives all eigenvectors: for complex scalars $a$ and $b$
  (with $a != 0$ in the first three equations and $(a, b) != (0, 0)$ in the fourth),
  $
    T(a bf(e)_1) &= 5 a bf(e)_1, \
    T(a bf(e)_2) &= 2 a bf(e)_2, \
    T(a bf(e)_4) &= 7 a bf(e)_4, \
    T(a bf(e)_5 + b bf(e)_6) &= 3 (a bf(e)_5 + b bf(e)_6).
  $
  The vector $bf(e)_3$, however, is _not_ an eigenvector, because $T(bf(e)_3) = bf(e)_2 + 2 bf(e)_3$.
]

== Nilpotent maps

To understand those off-diagonal $1$s, we first study the cleanest special case:
endomorphisms whose only eigenvalue is $0$.

#defn[Nilpotent map][
  An endomorphism $T : V -> V$ of a vector space $V$ is *nilpotent* if $T^m = 0$ (the zero map) for some positive integer $m$.
]

#example(title: [The "descending staircase"])[
  Let $V = CC^3$ have basis $bf(e)_1, bf(e)_2, bf(e)_3$.
  The map $T : V -> V$ sending
  $ bf(e)_3 |-> bf(e)_2 |-> bf(e)_1 |-> bf(0) $
  is nilpotent: we have $T(bf(e)_1) = T^2(bf(e)_2) = T^3(bf(e)_3) = bf(0)$, so $T^3 = 0$.
  Its matrix encoding is the $3 times 3$ Jordan block with eigenvalue $0$:
  $ T = mat(0, 1, 0; 0, 0, 1; 0, 0, 0). $
]

#exer[
  Show that the descending staircase above has $0$ as its only eigenvalue.
]

We can also stack multiple staircases side by side:

#example(title: [Double staircase])[
  On $CC^5$ with basis $bf(e)_1, ..., bf(e)_5$, the map
  $ bf(e)_3 |-> bf(e)_2 |-> bf(e)_1 |-> bf(0) #h(1.5em) "and" #h(1.5em) bf(e)_5 |-> bf(e)_4 |-> bf(0) $
  is nilpotent, with matrix (zeros outside the blocks omitted)
  $
    S = mat(
      0, 1, 0, , ;
      0, 0, 1, , ;
      0, 0, 0, , ;
      , , , 0, 1;
      , , , 0, 0
    ).
  $
]

In fact, _every_ nilpotent map looks like a collection of independent descending staircases:

#thm[Nilpotent Jordan][
  Let $V$ be a finite-dimensional vector space and let $T : V -> V$ be a nilpotent map.
  Then $V$ decomposes as $V = V_1 plus.o dots.c plus.o V_m$ (with $m = 0$ if $dim V = 0$),
  where each nonzero subspace $V_i$ has dimension $d_i >= 1$ and a basis
  $T^(d_i - 1)(bf(v)_i), ..., T(bf(v)_i), bf(v)_i$ for some vector $bf(v)_i$ in $V_i$ satisfying $T^(d_i)(bf(v)_i) = bf(0)$.
] <thm-nilpotent-jordan>

#idea[
  Every nilpotent map decomposes into independent descending staircases.
]

Why does @thm-nilpotent-jordan practically finish the whole Jordan theorem?
For a scalar $lambda$, take the double staircase $S$ above and add $lambda op("id")$:
$
  S + lambda op("id") = mat(
    lambda, 1, 0, , ;
    0, lambda, 1, , ;
    0, 0, lambda, , ;
    , , , lambda, 1;
    , , , 0, lambda
  ).
$
The two diagonal blocks are literally $lambda$-Jordan blocks!
So our master plan is crystal clear: split $V$ into independent subspaces on each of which
$T - lambda op("id")$ is nilpotent, then apply @thm-nilpotent-jordan on each piece.

== Reducing to the nilpotent case

To split $V$ into independent pieces, we introduce two standard terms:

#defn[Invariant subspace][
  Let $T : V -> V$ be an endomorphism of a vector space $V$.
  A subspace $W subset.eq V$ is *$T$-invariant* if $T(bf(w)) in W$ for every $bf(w)$ in $W$.
  Equivalently, we can restrict $T$ to an endomorphism $T : W -> W$.
]

#defn[Indecomposable map][
  An endomorphism $T : V -> V$ of a vector space $V$ with $dim V >= 1$ is *indecomposable*
  if $V$ cannot be written as $V = W_1 plus.o W_2$ for nonzero $T$-invariant subspaces $W_1$ and $W_2$.
]

When $V$ _does_ decompose as $V = W_1 plus.o W_2$ into nonzero $T$-invariant subspaces, choosing a basis for $W_1$
followed by a basis for $W_2$ gives a block-diagonal matrix.
For example, if $dim W_1 = 2$ and $dim W_2 = 3$, then the matrix has the shape
$
  mat(
    ast, ast, 0, 0, 0;
    ast, ast, 0, 0, 0;
    0, 0, ast, ast, ast;
    0, 0, ast, ast, ast;
    0, 0, ast, ast, ast
  ),
$
where the upper-left $2 times 2$ block records $T$ on $W_1$ and the lower-right $3 times 3$ block records $T$ on $W_2$.

Just as every integer greater than $1$ factors into primes, every nonzero finite-dimensional space splits into
indecomposable invariant pieces for a given endomorphism $T$:

#propn[Invariant subspace decomposition][
  Let $V$ be a finite-dimensional vector space with $dim V >= 1$, and let $T : V -> V$ be a linear map.
  Then $V$ decomposes as
  $ V = V_1 plus.o V_2 plus.o dots.c plus.o V_m, $
  where each $V_i$ is a nonzero $T$-invariant subspace on which $T : V_i -> V_i$ is indecomposable.
] <propn-indecomp>
#proof[
  Induct on $dim V >= 1$.
  If $T : V -> V$ is already indecomposable (which holds automatically in the base case $dim V = 1$),
  then take $m = 1$ and $V_1 = V$.
  Otherwise, write $V = W_1 plus.o W_2$ with nonzero $T$-invariant subspaces $W_1$ and $W_2$.
  Since $dim W_1 < dim V$ and $dim W_2 < dim V$, the inductive hypothesis splits both $W_1$ and $W_2$
  into indecomposable $T$-invariant pieces; taking those pieces together decomposes $V$.
]

We need one small lemma about iterating an endomorphism:

#lem[Fitting's lemma][
  Let $V$ be a finite-dimensional vector space and let $S : V -> V$ be a linear map.
  Then there exists a positive integer $N$ such that
  $ V = ker S^N plus.o op("im") S^N, $
  and both $ker S^N$ and $op("im") S^N$ are $S$-invariant subspaces.
] <lem-endomorphism-eventual>

#proof[
  Consider the nested chains of subspaces
  $
    {bf(0)} subset.eq ker S subset.eq ker S^2 subset.eq ker S^3 subset.eq dots.c
    #h(2em) "and" #h(2em)
    V supset.eq op("im") S supset.eq op("im") S^2 supset.eq op("im") S^3 supset.eq dots.c.
  $
  Because $dim V$ is finite, the dimensions of these subspaces cannot grow or shrink forever.
  Hence there exists a positive integer $N$ (in fact $N = dim V$ suffices whenever $dim V >= 1$)
  such that both chains stabilize: $ker S^N = ker S^(2N)$ and $op("im") S^N = op("im") S^(2N)$.

  We claim that $ker S^N inter op("im") S^N = {bf(0)}$.
  Indeed, suppose that $bf(w) in ker S^N inter op("im") S^N$.
  Since $bf(w) in op("im") S^N$, we can write $bf(w) = S^N (bf(u))$ for some vector $bf(u)$ in $V$.
  Then $S^(2N)(bf(u)) = S^N (bf(w)) = bf(0)$, so $bf(u) in ker S^(2N) = ker S^N$,
  and therefore $bf(w) = S^N (bf(u)) = bf(0)$.

  By @thm-rank-nullity, $dim ker S^N + dim op("im") S^N = dim V$.
  Because the two subspaces meet only at $bf(0)$, joining a basis of $ker S^N$ with a basis of $op("im") S^N$
  produces $dim V$ linearly independent vectors; by @propn-50-off-basis, these vectors form a basis of $V$.
  Hence $V = ker S^N plus.o op("im") S^N$.
  Finally, if $bf(v) in ker S^N$, then $S^N (S(bf(v))) = S(S^N (bf(v))) = bf(0)$, so $S(bf(v)) in ker S^N$.
  Likewise, if $bf(v) in op("im") S^N$, write $bf(v) = S^N (bf(u))$ for some vector $bf(u)$ in $V$;
  then $S(bf(v)) = S^N (S(bf(u))) in op("im") S^N$.
  Thus both subspaces are $S$-invariant.
]

With @lem-endomorphism-eventual in hand, the existence half of @thm-jordan falls in five lines!
By @propn-indecomp, decompose $V = V_1 plus.o dots.c plus.o V_m$ into indecomposable $T$-invariant subspaces,
and focus on one piece $T : V_1 -> V_1$.
By @thm-eigen-exist, $T$ restricted to $V_1$ has at least one complex eigenvalue $lambda_1$.
Set $S := T - lambda_1 op("id")_(V_1)$ on $V_1$, so $ker S != {bf(0)}$.

#exer[
  Verify that $S$ maps $V_1$ into itself (so $S : V_1 -> V_1$ is an endomorphism) and that a subspace $W subset.eq V_1$
  is $S$-invariant if and only if $W$ is $T$-invariant.
]

Applying @lem-endomorphism-eventual to $S : V_1 -> V_1$ yields
$ V_1 = ker S^N plus.o op("im") S^N $
for some positive integer $N$, with both summands $T$-invariant.
Because ${bf(0)} != ker S subset.eq ker S^N$, we have $ker S^N != {bf(0)}$.
Indecomposability of $T$ on $V_1$ therefore forces $op("im") S^N = {bf(0)}$ and $ker S^N = V_1$.
Thus $S$ is nilpotent on $V_1$.
By @thm-nilpotent-jordan, $V_1$ decomposes into staircases for $S$;
again by indecomposability, there can be only _one_ staircase,
so $T = S + lambda_1 op("id")_(V_1)$ acts on $V_1$ as a single Jordan block with eigenvalue $lambda_1$.

(We omit the proof of uniqueness, leaving it as a counting exercise:
for every scalar $lambda$ and every integer $k >= 1$---with the $0$th power equal to $op("id")_V$---the
number of Jordan blocks with eigenvalue $lambda$ and size at least $k$ equals the basis-free integer
$dim ker (T - lambda op("id")_V)^k - dim ker (T - lambda op("id")_V)^(k-1)$.)

== $star.filled$ Proof of nilpotent Jordan (@thm-nilpotent-jordan)

We prove @thm-nilpotent-jordan by induction on $dim V$.
The base case $dim V = 0$ is vacuous, so assume that $dim V >= 1$ and let $W := op("im") T$.
Because $T$ is nilpotent, $T$ cannot be surjective (otherwise $T^m$ would be surjective for every positive integer $m$,
contradicting $T^m = 0$ on a nonzero space), so $dim W < dim V$.
If $W = {bf(0)}$ (so $T$ is the zero map), then every basis of $V$ consists of one-step staircases and we are done.

Assume now that ${bf(0)} subset.neq W subset.neq V$.
The subspace $W$ is $T$-invariant, and $T$ restricted to $W$ is still nilpotent.
By the inductive hypothesis applied to $T : W -> W$, the space $W$ has a staircase basis
$
  cal(B)' =
  {
    & T(bf(v)_1), T^2(bf(v)_1), ..., T^(d_1)(bf(v)_1), \
    & T(bf(v)_2), T^2(bf(v)_2), ..., T^(d_2)(bf(v)_2), \
    & dots.v \
    & T(bf(v)_ell), T^2(bf(v)_ell), ..., T^(d_ell)(bf(v)_ell)
  },
$
where $ell >= 1$ is the number of staircases, each staircase in $W$ has length $d_i >= 1$,
each top element in $W = op("im") T$ has been written as $T(bf(v)_i)$ for some chosen vector $bf(v)_i$ in $V$,
and the bottom vector $T^(d_i)(bf(v)_i)$ of each staircase lies in $ker T$.

The $ell$ bottom vectors $T^(d_1)(bf(v)_1), ..., T^(d_ell)(bf(v)_ell)$ are linearly independent elements
of $ker T$ (because they belong to the basis $cal(B)'$).
Set $m := dim ker T$.
By @thm-basis-completion, we can extend these $ell$ vectors to a basis of $ker T$ by adjoining $m - ell$
vectors $bf(u)_1, ..., bf(u)_(m - ell)$ in $ker T$ (none if $m = ell$).

Now prepend $bf(v)_i$ to the top of each staircase and toss in the new kernel vectors as one-step staircases:
$
  cal(B) =
  {
    & bf(v)_1, T(bf(v)_1), ..., T^(d_1)(bf(v)_1), \
    & dots.v \
    & bf(v)_ell, T(bf(v)_ell), ..., T^(d_ell)(bf(v)_ell), \
    & bf(u)_1, bf(u)_2, ..., bf(u)_(m - ell)
  }.
$
Let's check that $cal(B)$ is a basis of $V$:
- *Count of vectors:* By @thm-rank-nullity, the list $cal(B)$ has
  $ell + dim W + (dim ker T - ell) = rank(T) + dim ker T = dim V$ vectors.
- *Linear independence:* Suppose that some linear combination of the vectors in $cal(B)$ equals $bf(0)$.
  Apply $T$ to that linear combination.
  Every vector in $ker T$---namely the vectors $bf(u)_j$ and the bottom vectors $T^(d_i)(bf(v)_i)$---vanishes,
  while every remaining vector moves one step down its staircase in $cal(B)'$.
  Because $cal(B)'$ is a basis of $W$, every coefficient on those shifted vectors must be $0$.
  Returning to our original linear combination, we find that only the vectors in $ker T$ remain:
  the bottom vectors $T^(d_i)(bf(v)_i)$ and the vectors $bf(u)_j$.
  Since those vectors form a basis of $ker T$, their coefficients must vanish as well.

By @propn-50-off-basis, $cal(B)$ is a basis of $V$ consisting of independent descending staircases
(reversing the order of each staircase gives the basis order of @thm-nilpotent-jordan),
completing the induction.

== Computing a Jordan form by hand

Let's see how staircases look on an explicit $3 times 3$ matrix that fails to be diagonalizable:

#sample[
  Find the Jordan canonical form and a Jordan basis for
  $ A = mat(4, 3, -2; 3, 5, -3; 2, 3, 0). $
]

#soln[
  1. *Find the eigenvalues:* Computing $det(A - lambda I)$ gives
     $ det(A - lambda I) = (2 - lambda)^2 (5 - lambda), $
     so the eigenvalues are $lambda = 5$ and $lambda = 2$.
  2. *Solve for $lambda = 5$:* Computing $A - 5 I = mat(-1, 3, -2; 3, 0, -3; 2, 3, -5)$
     gives the one-dimensional eigenspace spanned by $bf(v)_3 = vec(1, 1, 1)$.
  3. *Solve for $lambda = 2$:* Computing
     $ A - 2 I = mat(2, 3, -2; 3, 3, -3; 2, 3, -2) $
     shows that $ker(A - 2 I)$ is only one-dimensional, spanned by $vec(1, 0, 1)$.
     Since we need a two-dimensional subspace for $lambda = 2$, we compute
     $ (A - 2 I)^2 = mat(9, 9, -9; 9, 9, -9; 9, 9, -9), $
     whose kernel is the plane of vectors $vec(x, y, z)$ satisfying $x + y - z = 0$.
     Pick a vector in $ker(A - 2 I)^2$ outside $ker(A - 2 I)$, such as $bf(v)_2 = vec(0, 1, 1)$,
     and define $bf(v)_1$ by applying $A - 2 I$:
     $ bf(v)_1 := (A - 2 I) bf(v)_2 = mat(2, 3, -2; 3, 3, -3; 2, 3, -2) vec(0, 1, 1) = vec(1, 0, 1), $
     which lies in $ker(A - 2 I)$ and says that $A bf(v)_2 = bf(v)_1 + 2 bf(v)_2$.

  In the basis $(bf(v)_1, bf(v)_2, bf(v)_3) = (⟨1, 0, 1⟩, ⟨0, 1, 1⟩, ⟨1, 1, 1⟩)$,
  the matrix of $A$ is the Jordan form
  $ J = #boxed[$ mat(2, 1, 0; 0, 2, 0; 0, 0, 5) $]. #qedhere $
]

== Algebraic and geometric multiplicity <sec-multiplicity>

Consider the Jordan-form matrix
$
  T =
  mat(
    7, 1;
    0, 7;
    , , 9;
    , , , 7, 1, 0;
    , , , 0, 7, 1;
    , , , 0, 0, 7
  ).
$
Focus on the eigenvalue $7$, which is clearly "repeated"---but in two distinct senses:
- *Algebraic:* The number $7$ appears five times on the diagonal.
- *Geometric:* There are only two linearly independent _eigenvectors_ with eigenvalue $7$,
  namely $bf(e)_1$ and $bf(e)_4$.
  The vector $bf(e)_2$ satisfies $T(bf(e)_2) = 7 bf(e)_2 + bf(e)_1$, so it is not an eigenvector,
  although applying $T - 7 op("id")$ twice kills it: $(T - 7 op("id"))^2(bf(e)_2) = bf(0)$.

#exer[
  In the matrix $T$ above, how many times must you apply $T - 7 op("id")$ to $bf(e)_6$ to obtain $bf(0)$?
]

Both counts are useful, so we name both in a coordinate-free way:

#defn[Geometric and algebraic multiplicity][
  Let $T : V -> V$ be an endomorphism of a finite-dimensional vector space $V$, and let $lambda$ be a scalar.
  - The *geometric multiplicity* of $lambda$ is $dim V_lambda = dim ker(T - lambda op("id")_V)$,
    the dimension of the $lambda$-eigenspace.
  - The *generalized $lambda$-eigenspace* $V^lambda$ is the subspace of all vectors $bf(v)$ in $V$
    satisfying $(T - lambda op("id")_V)^k (bf(v)) = bf(0)$ for some integer $k >= 1$.
    The *algebraic multiplicity* of $lambda$ is $dim V^lambda$.
  (If $lambda$ is not an eigenvalue, then both multiplicities are $0$.)
]

In practice, you read both multiplicities straight off the Jordan blocks:

#propn[Multiplicity via Jordan blocks][
  Let $T : V -> V$ be an endomorphism of a finite-dimensional $CC$-vector space $V$,
  represented in Jordan form in some basis, and let $lambda$ be a complex scalar.
  - The geometric multiplicity of $lambda$ for $T$ is the _number_ of Jordan blocks with eigenvalue $lambda$.
  - The algebraic multiplicity of $lambda$ for $T$ is the _sum of the sizes_ of all Jordan blocks with eigenvalue $lambda$.
]
#proof[
  On a Jordan block with eigenvalue $mu != lambda$, the map $T - lambda op("id")_V$ is upper triangular
  with nonzero diagonal entries $mu - lambda$, so every power $(T - lambda op("id")_V)^k$ is invertible on that block.
  On a Jordan block of size $d$ with eigenvalue $lambda$, the map $T - lambda op("id")_V$ has a one-dimensional
  kernel (contributing one basis vector to $V_lambda$), while $(T - lambda op("id")_V)^d = 0$ kills the entire block
  (so $V^lambda$ is the direct sum of all $lambda$-block subspaces).
]

#example(title: [Multiplicities for our $6 times 6$ Jordan matrix])[
  For the $6 times 6$ matrix $T$ above and $lambda = 7$:
  - The eigenspace is $V_7 = op("span")(bf(e)_1, bf(e)_4)$, so the geometric multiplicity is $2$ (two $7$-blocks).
  - The generalized eigenspace is $V^7 = op("span")(bf(e)_1, bf(e)_2, bf(e)_4, bf(e)_5, bf(e)_6)$,
    so the algebraic multiplicity is $5$ (matching $2 + 3 = 5$).
]

#exer[
  For every endomorphism $T : V -> V$ of a finite-dimensional vector space $V$ and every scalar $lambda$,
  show that the geometric multiplicity of $lambda$ never exceeds the algebraic multiplicity of $lambda$.
]

Now we can pay off the promise from @sec-trace-det in two lines!
In Phase II, we defined both the determinant (@ch-dets) and the trace (@ch-trace) _without choosing a basis_.
Because they do not depend on the basis, we are free to compute them in a Jordan basis.

#cor[Trace and determinant in terms of eigenvalues][
  Let $V$ be an $n$-dimensional $CC$-vector space and let $T : V -> V$ be an endomorphism
  whose eigenvalues (counted with algebraic multiplicity) are $lambda_1, lambda_2, ..., lambda_n$.
  Then
  $ op("tr")(T) = lambda_1 + lambda_2 + dots.c + lambda_n
    #h(2em) "and" #h(2em)
    det(T) = lambda_1 lambda_2 dots.c lambda_n. $
] <cor-trace-det-eigenvalues>

#proof[
  Choose a Jordan basis for $T$ (@thm-jordan).
  In this basis, the matrix of $T$ is upper triangular with $lambda_1, lambda_2, ..., lambda_n$
  along the main diagonal.
  By @thm-trace-diag, $op("tr")(T)$ is the sum of the diagonal entries, $lambda_1 + dots.c + lambda_n$.
  By @propn-det-triangular, $det(T)$ is the product of the diagonal entries, $lambda_1 dots.c lambda_n$.
]

== Characteristic polynomials and Cayley-Hamilton

Let $T : V -> V$ be an endomorphism of an $n$-dimensional $CC$-vector space $V$,
with eigenvalues $lambda_1, lambda_2, ..., lambda_n$ listed according to their algebraic multiplicities.
The *characteristic polynomial* of $T$ is
$ p_T (X) := det(X op("id")_V - T) $
(which differs from the formula $det(T - X op("id")_V)$ used in @ch-eigen only by a factor of $(-1)^n$,
so both polynomials have the same roots).
Because the determinant is basis-independent, we may evaluate $det(X op("id")_V - T)$ in a Jordan basis,
where $X op("id")_V - T$ is upper triangular with diagonal entries $X - lambda_1, ..., X - lambda_n$:
$
  p_T (X)
  = detmat(
    X - lambda_1, ast, 0, dots.c, 0;
    0, X - lambda_2, ast, dots.c, 0;
    0, 0, X - lambda_3, dots.c, 0;
    dots.v, dots.v, dots.v, dots.down, dots.v;
    0, 0, 0, dots.c, X - lambda_n
  )
  = (X - lambda_1)(X - lambda_2) dots.c (X - lambda_n)
$
(where each $ast$ is $0$ or $-1$).
Thus for every scalar $lambda$, the algebraic multiplicity of $lambda$ equals its multiplicity as a root of $p_T (X)$.

Given a polynomial $p(X) = X^n + c_(n-1) X^(n-1) + dots.c + c_1 X + c_0$,
we evaluate it at $T$ to form the endomorphism
$ p(T) := T^n + c_(n-1) T^(n-1) + dots.c + c_1 T + c_0 op("id")_V. $
One famous consequence becomes almost effortless once Jordan form is in hand:

#thm[Cayley-Hamilton][
  Let $V$ be a finite-dimensional $CC$-vector space and let $T : V -> V$ be a linear map
  with characteristic polynomial $p_T (X) = det(X op("id")_V - T)$.
  Then the endomorphism $p_T (T)$ is the zero map.
] <thm-cayley-hamilton>

#example(title: [Checking Cayley-Hamilton on a $2 times 2$ matrix])[
  For the matrix $T = mat(1, 2; 3, 4)$, we have $p_T (X) = (X - 1)(X - 4) - (-2)(-3) = X^2 - 5 X - 2$.
  Indeed,
  $
    T^2 - 5 T - 2 I
    = mat(7, 10; 15, 22) - 5 mat(1, 2; 3, 4) - 2 mat(1, 0; 0, 1)
    = mat(0, 0; 0, 0).
  $
]

If you try to prove @thm-cayley-hamilton purely by manipulating matrix entries, it looks like black magic.
From Jordan form, it takes four lines:

#proof[of @thm-cayley-hamilton][
  If $dim V = 0$, then the claim holds vacuously.
  Otherwise, decompose $V = J_1 plus.o dots.c plus.o J_m$ into Jordan blocks (@thm-jordan),
  where block $J_i$ has eigenvalue $lambda_i$ and dimension $d_i$.
  Then
  $ p_T (T) = (T - lambda_1 op("id"))^(d_1) compose (T - lambda_2 op("id"))^(d_2)
    compose dots.c compose (T - lambda_m op("id"))^(d_m). $
  All factors in this composition commute with one another because they are polynomials in the single map $T$.
  On each block $J_i$, the factor $(T - lambda_i op("id"))^(d_i)$ is the zero map,
  so moving that factor to the right shows that $p_T (T)$ sends every vector in $J_i$ to $bf(0)$.
  Because $V = J_1 plus.o dots.c plus.o J_m$, the map $p_T (T)$ is zero on all of $V$.
]

#rmk[
  The Cayley-Hamilton theorem holds for finite-dimensional real vector spaces too,
  because every real matrix can be regarded as a complex matrix whose entries happen to lie in $RR$.
]

== Exercises

#exer[
  Suppose that $T : CC^2 -> CC^2$ is a linear map satisfying $T^(2011) = op("id")$.
  Must $T$ be diagonalizable?
]

#exer[Writing a polynomial backwards][
  Let $V$ be the three-dimensional complex vector space ${a x^2 + b x + c | a, b, c in CC}$,
  and define $T : V -> V$ by $T(a x^2 + b x + c) = c x^2 + b x + a$.
  Determine all eigenspaces of $T$ and find its Jordan form.
]

#exer[Differentiation of polynomials][
  Let $V = RR[x]$ be the infinite-dimensional real vector space of all polynomials with real coefficients.
  Note that $dif slash dif x : V -> V$ is a linear map (for example, it sends $x^3$ to $3 x^2$).
  Which real numbers are eigenvalues of this map?
]

#exer[Differentiation of functions][
  Let $V$ be the infinite-dimensional real vector space of all infinitely differentiable functions $RR -> RR$.
  Note that $dif slash dif x : V -> V$ is a linear map (for example, it sends $cos x$ to $-sin x$).
  Which real numbers are eigenvalues of this map?
]

#exer[Sum of algebraic multiplicities][
  Let $V$ be a $2018$-dimensional complex vector space and let $T : V -> V$ be a linear map.
  What is the sum of the algebraic multiplicities across all eigenvalues of $T$?
]

#exer[Diagonalizability criterion][
  Recall that an endomorphism $T : V -> V$ of a finite-dimensional vector space is *diagonalizable*
  if $V$ has a basis consisting entirely of eigenvectors of $T$.
  #set enum(numbering: "(a)")
  + Explain why $T$ is diagonalizable if and only if there exists a basis of $V$ in which the matrix of $T$ is diagonal.
  + When $V$ is a $CC$-vector space, prove that $T$ is diagonalizable if and only if
    for every eigenvalue $lambda$, the geometric and algebraic multiplicities of $lambda$ are equal.
]

#exer[
  Find the Jordan canonical form of the differentiation map $D : PP_3 -> PP_3$
  (viewed over $CC$) defined by $D(f) = f'$.
]
