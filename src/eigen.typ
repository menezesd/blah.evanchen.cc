#import "@local/evan:1.0.0":*

= Eigenvectors <ch-eigen>

In Phase II, we saw that an endomorphism $T : V -> V$ can be encoded as a matrix once we pick a basis for $V$,
and that different choices of basis give different matrices for the same underlying linear map.
A natural question arises: _what is the nicest possible basis for $T$?_

The answer begins with *eigenvalues* and *eigenvectors*.
The first goal of this chapter is concrete:
#goal[
  Given a $2 times 2$ or $3 times 3$ matrix,
  you should be able to find all its eigenvalues and eigenvectors by hand.
]
After building computational fluency, we will study *eigenspaces* and *diagonalization*,
and prove that eigenvalues always exist over $CC$, setting the stage for the Jordan canonical form in @ch-jordan.

== The problem of finding eigenvectors

Let's define the relevant terms first, without mentioning a basis at all:

#defn[Eigenvalue and eigenvector][
  Let $T : V -> V$ be an endomorphism of a vector space $V$, and let $lambda$ be a scalar.
  A *nonzero* vector $bf(v)$ in $V$ is called an *eigenvector* of $T$ with *eigenvalue* $lambda$ if
  $ T(bf(v)) = lambda bf(v); $
  that is, $T$ sends $bf(v)$ to a scalar multiple of itself.
  In that case, we call $lambda$ an *eigenvalue* of $T$.
]

#typesig[
  Eigenvalues are always scalars; eigenvectors are always nonzero vectors.
]

#example[
  Let $T = mat(74, 52; 32, 36)$ and consider the vector $bf(v) = vec(2, 1)$.
  Then
  $ T(bf(v)) = mat(74, 52; 32, 36) vec(2, 1) = vec(200, 100) = 100 vec(2, 1) = 100 bf(v), $
  so $bf(v)$ is an eigenvector of $T$ with eigenvalue $100$.

  Of course, every nonzero scalar multiple of $bf(v)$ is also an eigenvector with eigenvalue $100$:
  for example, $T vec(20, 10) = vec(2000, 1000) = 100 vec(20, 10)$.
]

#rmk[
  The equation $T(bf(0)) = lambda bf(0)$ holds trivially for every scalar $lambda$,
  which is why we exclude $bf(0)$ from being an eigenvector.
  Otherwise every number on Earth would be an eigenvalue of every map!
]

Our first job is to figure out how to find all eigenvalues and eigenvectors of a given square matrix.

== How to come up with the recipe for eigenvalues

For this story, our protagonist is the $2 times 2$ matrix
$ A = mat(5, -2; 3, 10). $
By definition, finding an eigenvector $vec(x, y) != bf(0)$ with eigenvalue $lambda$ means
solving for $lambda$, $x$, and $y$ in
$
  A vec(x, y) = lambda vec(x, y)
  <==>
  cases(
    5 x - 2 y = lambda x,
    3 x + 10 y = lambda y.
  )
$
The trivial solution $x = y = 0$ works for every scalar $lambda$.
_For which values of $lambda$ do nonzero solutions exist?_

=== Why guessing eigenvalues fails

Suppose that we guess $lambda = 100$ and look for solutions to
$ mat(5, -2; 3, 10) vec(x, y) = 100 vec(x, y). $
Moving everything to the left-hand side gives
$
  cases(
    -95 x - 2 y = 0,
    3 x - 90 y = 0,
  )
  ==> x = y = 0.
$
Nothing besides the zero vector.
Trying $lambda = 1000$ gives $-995 x - 2 y = 0$ and $3 x - 990 y = 0$, which again forces $x = y = 0$.

Remember our "common sense" from @sec-instincts:
a random homogeneous system of two equations in two unknowns almost always has only the trivial solution $x = y = 0$.
To get a nonzero solution, we must cherry-pick $lambda$ so that the system becomes _degenerate_.

=== Cherry-picking $lambda$

Keep $lambda$ as a variable and move the right-hand side over:
$
  cases(
    5 x - 2 y = lambda x,
    3 x + 10 y = lambda y
  )
  <==>
  cases(
    (5 - lambda) x - 2 y = 0,
    3 x + (10 - lambda) y = 0
  )
  <==>
  (A - lambda I) vec(x, y) = vec(0, 0).
$
Now we have a square matrix $A - lambda I$ (where $I$ is the $2 times 2$ identity matrix) encoding an endomorphism of $RR^2$,
and we want a _nonzero_ vector in $ker(A - lambda I)$---meaning $A - lambda I$ must _fail_ to be an isomorphism.
By @thm-det-nonzero, $A - lambda I$ fails to be an isomorphism if and only if
$ det(A - lambda I) = detmat(5 - lambda, -2; 3, 10 - lambda) = 0. $

#rmk[
  This equivalence explains why the mysterious equation $det(A - lambda I) = 0$ appears on every linear algebra
  formula sheet: the eigenvalue equation $A bf(v) = lambda bf(v)$ can be rewritten directly as
  $(A - lambda I) bf(v) = bf(0)$, and @thm-det-nonzero tests whether $ker(A - lambda I)$ is nontrivial.
]

Expanding the determinant gives a quadratic equation in $lambda$:
$
  0 = detmat(5 - lambda, -2; 3, 10 - lambda)
  = (5 - lambda)(10 - lambda) + 6 = lambda^2 - 15 lambda + 56 = (lambda - 7)(lambda - 8).
$
So only $lambda = 7$ and $lambda = 8$ make the system degenerate. Let's solve both values:

- *When $lambda = 7$:* The system $(A - 7 I) vec(x, y) = vec(0, 0)$ becomes
  $
    cases(
      -2 x - 2 y = 0,
      3 x + 3 y = 0,
    )
    <==> x = -y.
  $
  Thus every nonzero multiple of $vec(1, -1)$ is an eigenvector with eigenvalue $7$.
  For instance, $A vec(-13, 13) = vec(-91, 91) = 7 vec(-13, 13)$.

- *When $lambda = 8$:* The system $(A - 8 I) vec(x, y) = vec(0, 0)$ becomes
  $
    cases(
      -3 x - 2 y = 0,
      3 x + 2 y = 0,
    )
    <==> x = -(2/3) y.
  $
  Thus every nonzero multiple of $vec(-2, 3)$ is an eigenvector with eigenvalue $8$.
  For instance, $A vec(-20, 30) = vec(-160, 240) = 8 vec(-20, 30)$.

== The recipe for eigenvalues and eigenvectors

Summarizing the story above yields our standard two-step procedure:

#recipe(title: [Finding eigenvalues and eigenvectors of a square matrix $A$])[
  1. Compute the *characteristic polynomial* $det(A - lambda I)$ (obtained by subtracting $lambda$
     from every diagonal entry of $A$) and find its roots.
     These roots are the eigenvalues of $A$.
  2. For each eigenvalue $lambda$, solve the homogeneous system $(A - lambda I) bf(v) = bf(0)$
     (using elimination from @ch-echelon if needed) to find a basis of $ker(A - lambda I)$;
     the nonzero vectors in $ker(A - lambda I)$ are the eigenvectors for $lambda$.
     Because $det(A - lambda I) = 0$, the solution space is guaranteed to have dimension at least $1$.
]

#sample[
  Compute all eigenvalues and eigenvectors of $A = mat(4, 1; 2, 3)$.
]
#soln[
  1. Compute $det(A - lambda I)$:
     $ detmat(4 - lambda, 1; 2, 3 - lambda)
       = (4 - lambda)(3 - lambda) - 2
       = lambda^2 - 7 lambda + 10
       = (lambda - 2)(lambda - 5). $
     Setting this polynomial equal to $0$ gives $lambda = 2$ and $lambda = 5$.

  2. Solve $(A - lambda I) bf(v) = bf(0)$ for each eigenvalue:
     - For $lambda = 5$, we have $A - 5 I = mat(-1, 1; 2, -2)$, giving $-x + y = 0$,
       so the eigenvectors are the nonzero multiples of $vec(1, 1)$.
     - For $lambda = 2$, we have $A - 2 I = mat(2, 1; 2, 1)$, giving $2x + y = 0$,
       so the eigenvectors are the nonzero multiples of $vec(1, -2)$. #qedhere
]

#rmk[
  Because every nonzero scalar multiple of an eigenvector is still an eigenvector for the same eigenvalue $lambda$,
  it makes no difference whether you report $vec(1, -2)$, $vec(-1, 2)$, or $vec(100, -200)$
  as a basis vector for the solutions of $2x + y = 0$.
  In practice, people often say "$vec(1, -2)$ is an eigenvector for $lambda = 2$" with "and all its nonzero multiples" understood.
]

#sample[
  Compute all eigenvalues and eigenvectors of $A = mat(2, 9; -1, 8)$.
]
#soln[
  This time the characteristic polynomial has a _repeated_ root,
  yet the recipe works without change.

  1. Compute $det(A - lambda I)$:
     $ detmat(2 - lambda, 9; -1, 8 - lambda)
       = (2 - lambda)(8 - lambda) + 9
       = lambda^2 - 10 lambda + 25
       = (lambda - 5)^2. $
     The only eigenvalue is $lambda = 5$.

  2. Compute $A - 5 I = mat(-3, 9; -1, 3)$.
     Both rows give $-x + 3y = 0$, so $x = 3y$.
     The eigenvectors are the nonzero multiples of $vec(3, 1)$.
     (Notice that the kernel $ker(A - 5 I)$ is only _one_-dimensional even though $A$ is $2 times 2$.
     We will understand this phenomenon fully in @ch-jordan.) #qedhere
]

#sample[
  Compute all eigenvalues and eigenvectors of the $3 times 3$ matrix
  $ A = mat(1, 2, 0; 0, 3, 0; 0, 1, 4). $
]
#soln[
  1. Subtract $lambda$ from the diagonal:
     $ det(A - lambda I) = detmat(1 - lambda, 2, 0; 0, 3 - lambda, 0; 0, 1, 4 - lambda)
       = (1 - lambda) detmat(3 - lambda, 0; 1, 4 - lambda)
       = (1 - lambda)(3 - lambda)(4 - lambda). $
     The eigenvalues are $lambda = 1$, $lambda = 3$, and $lambda = 4$.

  2. Solve $(A - lambda I) bf(v) = bf(0)$ for each root:
     - For $lambda = 1$, we have $A - I = mat(0, 2, 0; 0, 2, 0; 0, 1, 3)$, giving $2y = 0$ and $y + 3z = 0$,
       so $y = z = 0$ while $x$ is free. Eigenvectors: nonzero multiples of $vec(1, 0, 0)$.
     - For $lambda = 3$, we have $A - 3 I = mat(-2, 2, 0; 0, 0, 0; 0, 1, 1)$, giving $-2x + 2y = 0$ and $y + z = 0$,
       so $x = y = -z$. Eigenvectors: nonzero multiples of $vec(1, 1, -1)$.
     - For $lambda = 4$, we have $A - 4 I = mat(-3, 2, 0; 0, -1, 0; 0, 1, 0)$, giving $-3x + 2y = 0$ and $y = 0$,
       so $x = y = 0$ while $z$ is free. Eigenvectors: nonzero multiples of $vec(0, 0, 1)$. #qedhere
]

Not every matrix has tidy integer eigenvalues, of course---sometimes the quadratic formula produces square roots:

#sample[
  Compute the eigenvalues and eigenvectors of $A = mat(1, 2; 4, 7)$.
]
#soln[
  1. Expanding the determinant gives
     $ detmat(1 - lambda, 2; 4, 7 - lambda) = (1 - lambda)(7 - lambda) - 8 = lambda^2 - 8 lambda - 1. $
     By the quadratic formula,
     $ lambda = (8 pm sqrt(64 + 4)) / 2 = 4 pm sqrt(17). $

  2. For $lambda_1 = 4 + sqrt(17)$, the first row of $A - lambda_1 I = mat(-3 - sqrt(17), 2; 4, 3 - sqrt(17))$
     gives $(-3 - sqrt(17)) x + 2 y = 0$, so $2 y = (3 + sqrt(17)) x$.
     Thus the eigenvectors for $lambda_1 = 4 + sqrt(17)$ are the nonzero multiples of $vec(2, 3 + sqrt(17))$.
     Replacing $sqrt(17)$ with $-sqrt(17)$ gives the eigenvectors for $lambda_2 = 4 - sqrt(17)$:
     the nonzero multiples of $vec(2, 3 - sqrt(17))$. #qedhere
]

#tip[
  When you solve $(A - lambda I) bf(v) = bf(0)$ for a $2 times 2$ matrix $A$, the two rows of $A - lambda I$
  are always linearly dependent (one row is a scalar multiple of the other; if neither row is zero, they say the same thing).
  If you ever end up with $x = y = 0$ as the only solution, then stop immediately:
  either $lambda$ was not really a root of $det(A - lambda I)$, or an arithmetic slip crept in.
]

== $star.filled$ Complex eigenvalues

Over $RR$, an endomorphism need not have a real eigenvalue at all.
For instance, let
$ R = mat(cos(60 degree), -sin(60 degree); sin(60 degree), cos(60 degree))
    = mat(1/2, -sqrt(3)/2; sqrt(3)/2, 1/2) $
be counterclockwise rotation by $60 degree$ in $RR^2$.
Every nonzero vector $bf(v)$ in $RR^2$ turns by $60 degree$, so $R bf(v)$ never points along the same line as $bf(v)$.
Hence $R$ has no real eigenvalues.

If we allow complex scalars and regard $R$ as a map $CC^2 -> CC^2$, however, then the recipe works seamlessly:

#sample[
  Compute the complex eigenvalues and eigenvectors of
  $ R = mat(1/2, -sqrt(3)/2; sqrt(3)/2, 1/2). $
]
#soln[
  1. Set the characteristic polynomial equal to $0$:
     $ detmat(1/2 - lambda, -sqrt(3)/2; sqrt(3)/2, 1/2 - lambda)
       = (1/2 - lambda)^2 + 3/4 = 0, $
     which gives $lambda_1 = (1 + i sqrt(3)) slash 2$ and $lambda_2 = (1 - i sqrt(3)) slash 2$.

  2. For $lambda_1 = (1 + i sqrt(3)) slash 2$, we have
     $ R - lambda_1 I = mat(-i sqrt(3)/2, -sqrt(3)/2; sqrt(3)/2, -i sqrt(3)/2). $
     Dividing the first row by $sqrt(3) slash 2$ gives $-i x - y = 0$, or $x = i y$.
     Hence the eigenvectors for $lambda_1$ are the nonzero multiples of $vec(i, 1)$.
     Flipping $i$ to $-i$ gives the eigenvectors for $lambda_2$: the nonzero multiples of $vec(-i, 1)$. #qedhere
]

== Trace, determinant, and eigenvalues <sec-trace-det>

Look back at the eigenvalues we just computed and compare them with the traces (@ch-trace)
and determinants (@ch-dets) of the same matrices:

#align(center, table(
  columns: 5,
  align: center,
  table.header([Matrix $A$], [Eigenvalues], [Sum], [$op("tr")(A)$], [Product / $det(A)$]),
  [$mat(5, -2; 3, 10)$], [$7, 8$], [$15$], [$5 + 10 = 15$], [$7 dot 8 = 56 = det(A)$],
  [$mat(4, 1; 2, 3)$], [$2, 5$], [$7$], [$4 + 3 = 7$], [$2 dot 5 = 10 = det(A)$],
  [$mat(2, 9; -1, 8)$], [$5, 5$], [$10$], [$2 + 8 = 10$], [$5 dot 5 = 25 = det(A)$],
  [$mat(1, 2, 0; 0, 3, 0; 0, 1, 4)$], [$1, 3, 4$], [$8$], [$1 + 3 + 4 = 8$], [$1 dot 3 dot 4 = 12 = det(A)$],
))

This pattern is no coincidence!
In @ch-jordan, once we define eigenvalue multiplicity cleanly (@sec-multiplicity),
we will prove two identities for every endomorphism $T$ of a finite-dimensional $CC$-vector space:
- the trace $op("tr")(T)$ equals the _sum_ of all eigenvalues of $T$ (counted with multiplicity), and
- the determinant $det(T)$ equals the _product_ of all eigenvalues of $T$ (counted with multiplicity).

For a $2 times 2$ matrix $A$, these identities give you an instant sanity check:
the two eigenvalues (counted with multiplicity) must add to $op("tr")(A)$ and multiply to $det(A)$.

== Why eigenbases matter: diagonalization and matrix powers <sec-matrix-power>

What is the simplest kind of endomorphism $T : V -> V$?
A *diagonal* map: relative to some basis $bf(v)_1, ..., bf(v)_n$ of $V$,
the map scales each basis vector by its own constant $lambda_i$, so that $T(bf(v)_i) = lambda_i bf(v)_i$,
and its matrix encoding is
$
  mat(
    lambda_1, 0, dots.c, 0;
    0, lambda_2, dots.c, 0;
    dots.v, dots.v, dots.down, dots.v;
    0, 0, dots.c, lambda_n
  ).
$
In such a basis, every calculation becomes trivial---for example, $T^(100)$ sends
$bf(v)_i$ to $lambda_i^(100) bf(v)_i$.

Notice what this condition says in our new language:
*a basis $bf(v)_1, ..., bf(v)_n$ makes $T$ diagonal if and only if every $bf(v)_i$ is an eigenvector of $T$.*
When such a basis of eigenvectors---an *eigenbasis*---exists, we say that $T$ is *diagonalizable*.

Let's see the immediate payoff on a concrete matrix-power problem:

#sample[
  Let $M = mat(2, 1; 0, 3)$. Calculate $M^(100)$.
]
At first glance, computing $M^(100)$ looks like $99$ matrix multiplications.
With eigenvectors, it takes five lines:
#soln[
  First find the eigenvalues and eigenvectors of $M$.
  Since $M$ is upper triangular, $det(M - lambda I) = (2 - lambda)(3 - lambda)$,
  giving eigenvalues $2$ and $3$:
  - For $lambda = 2$, the vector $bf(v)_1 = vec(1, 0)$ satisfies $M bf(v)_1 = 2 bf(v)_1$.
  - For $lambda = 3$, the vector $bf(v)_2 = vec(1, 1)$ satisfies $M bf(v)_2 = 3 bf(v)_2$.

  Because $bf(v)_1$ and $bf(v)_2$ form a basis of $RR^2$, in this eigenbasis the matrix of $M$ is
  simply $mat(2, 0; 0, 3)$.
  Applying $M$ one hundred times multiplies $bf(v)_1$ by $2^(100)$ and $bf(v)_2$ by $3^(100)$:
  $ M^(100) vec(1, 0) = 2^(100) vec(1, 0) #h(2em) "and" #h(2em) M^(100) vec(1, 1) = 3^(100) vec(1, 1). $
  To recover the matrix of $M^(100)$ in the standard basis $(bf(e)_1, bf(e)_2)$,
  we just need $M^(100) bf(e)_1$ and $M^(100) bf(e)_2$.
  We already know $M^(100) bf(e)_1 = vec(2^(100), 0)$, and since $bf(e)_2 = bf(v)_2 - bf(v)_1$, linearity gives
  $ M^(100) vec(0, 1) = M^(100) vec(1, 1) - M^(100) vec(1, 0) = vec(3^(100) - 2^(100), 3^(100)). $
  Glue the two output columns side by side:
  $ M^(100) = #boxed[$ mat(2^(100), 3^(100) - 2^(100); 0, 3^(100)) $]. #qedhere $
]

#remark(title: [Remark: Change of basis in matrix shorthand ($M = P D P^(-1)$)])[
  If an $n times n$ matrix $M$ has an eigenbasis $bf(v)_1, ..., bf(v)_n$ with eigenvalues $lambda_1, ..., lambda_n$,
  let $P$ be the invertible matrix whose columns are $bf(v)_1, ..., bf(v)_n$,
  and let $D$ be the diagonal matrix with $lambda_1, ..., lambda_n$ on the diagonal.
  Checking on each standard basis vector $bf(e)_j$ shows that $M P bf(e)_j = M bf(v)_j = lambda_j bf(v)_j = P D bf(e)_j$,
  so $M P = P D$, or equivalently
  $ M = P D P^(-1). $
  For every positive integer $k$, raising both sides to the $k$th power cancels all the interior $P^(-1) P$ pairs:
  $ M^k = (P D P^(-1))(P D P^(-1)) dots.c (P D P^(-1)) = P D^k P^(-1). $
  In the sample above, $P = mat(1, 1; 0, 1)$ and $D = mat(2, 0; 0, 3)$; check that $P D^(100) P^(-1)$
  reproduces our answer.
]

== Eigenspaces and existence of eigenvalues over $CC$

We now shift to the coordinate-free viewpoint for the rest of Phase IV.
We often abbreviate "an eigenvector with eigenvalue $lambda$" to a *$lambda$-eigenvector*.

#defn[Eigenspace][
  Let $T : V -> V$ be an endomorphism and let $lambda$ be a scalar.
  The *$lambda$-eigenspace* of $T$, denoted $V_lambda$, is the set of all $lambda$-eigenvectors together with $bf(0)$:
  $ V_lambda := ker(T - lambda op("id")_V) = { bf(v) in V | T(bf(v)) = lambda bf(v) }. $
]

Because $V_lambda = ker(T - lambda op("id")_V)$, every eigenspace is automatically a subspace of $V$,
and $lambda$ is an eigenvalue of $T$ if and only if $V_lambda != {bf(0)}$ (equivalently, $dim V_lambda >= 1$ when $V$ is finite-dimensional).
For the matrix $M = mat(2, 1; 0, 3)$ above, the $2$-eigenspace is $op("span")(vec(1, 0))$
and the $3$-eigenspace is $op("span")(vec(1, 1))$.

Eigenvectors belonging to _distinct_ eigenvalues can never interfere with one another:

#propn[Distinct eigenvalues give linearly independent eigenvectors][
  Let $T : V -> V$ be an endomorphism, and suppose that $bf(v)_1, ..., bf(v)_k$ (with $k >= 1$) are eigenvectors of $T$
  with pairwise distinct eigenvalues $lambda_1, ..., lambda_k$.
  Then $bf(v)_1, ..., bf(v)_k$ are linearly independent.
] <propn-distinct-eigen-indep>

#proof[
  We induct on $k$. The base case $k = 1$ holds because an eigenvector is nonzero by definition.
  Now suppose that $k >= 2$ and assume that the claim holds for $k - 1$ eigenvectors.
  Given scalars $c_1, ..., c_k$ satisfying the linear relation
  $ c_1 bf(v)_1 + c_2 bf(v)_2 + dots.c + c_k bf(v)_k = bf(0), $
  apply the map $T - lambda_k op("id")_V$ to both sides.
  Since $(T - lambda_k op("id")_V)(bf(v)_i) = (lambda_i - lambda_k) bf(v)_i$, the $k$th term disappears, leaving
  $ c_1 (lambda_1 - lambda_k) bf(v)_1 + dots.c + c_(k-1) (lambda_(k-1) - lambda_k) bf(v)_(k-1) = bf(0). $
  By the inductive hypothesis, $c_i (lambda_i - lambda_k) = 0$ for each $1 <= i <= k - 1$.
  Because the eigenvalues are distinct, $lambda_i - lambda_k != 0$, forcing $c_1 = dots.c = c_(k-1) = 0$.
  Substituting $c_1 = dots.c = c_(k-1) = 0$ back into the original relation leaves $c_k bf(v)_k = bf(0)$, so $c_k = 0$ as well (since $bf(v)_k != bf(0)$).
]

In particular, if an endomorphism of an $n$-dimensional space has $n$ distinct eigenvalues,
then picking one eigenvector from each eigenspace automatically gives an eigenbasis (by @propn-50-off-basis),
so the map is diagonalizable.

Finally, we saw earlier that a real rotation has no real eigenvalues.
Over the complex numbers $CC$, however, every endomorphism of a finite-dimensional space of positive dimension has at least one eigenvalue---a
fact we can prove cleanly _without even mentioning determinants_!

#warning(title: [Warning on assumptions for the rest of Phase IV])[
  From this point through @ch-jordan, we assume that $V$ is a _finite-dimensional_ $CC$-vector space
  (with $dim V >= 1$), because complex polynomials always factor completely into linear factors.
  Every real matrix can still be viewed as a complex matrix whose entries happen to lie in $RR$.
]

#thm[Eigenvalues always exist over $CC$][
  Let $V$ be a finite-dimensional $CC$-vector space with $dim V >= 1$,
  and let $T : V -> V$ be a linear map.
  Then $T$ has at least one eigenvalue in $CC$.
] <thm-eigen-exist>

#proof[
  (Adapted from Axler's _Linear Algebra Done Right_.)
  For every polynomial $P(z) = a_0 + a_1 z + dots.c + a_d z^d$ with complex coefficients,
  we can plug in the endomorphism $T$ to form a new endomorphism
  $ P(T) := a_0 op("id")_V + a_1 T + dots.c + a_d T^d. $
  Because powers of $T$ commute with one another, a routine check shows that $(P + Q)(T) = P(T) + Q(T)$
  and $(P dot Q)(T) = P(T) compose Q(T)$ for all complex polynomials $P$ and $Q$.

  Now let $n = dim V >= 1$ and pick a nonzero vector $bf(v)$ in $V$.
  Consider the $n + 1$ vectors $bf(v), T(bf(v)), T^2(bf(v)), ..., T^n (bf(v))$.
  Because $dim V = n$, @thm-steinitz implies that these $n + 1$ vectors are linearly dependent,
  so there exist complex scalars $c_0, c_1, ..., c_n$, not all zero, such that
  $ c_0 bf(v) + c_1 T(bf(v)) + dots.c + c_n T^n (bf(v)) = bf(0). $
  Define the polynomial $P$ by $P(z) = c_0 + c_1 z + dots.c + c_n z^n$; then $P$ is not the zero polynomial, and $P(T)(bf(v)) = bf(0)$.
  Because $bf(v) != bf(0)$, the polynomial $P$ cannot be a nonzero constant either (otherwise $c_0 bf(v) = bf(0)$), so $m := deg P >= 1$.
  By the fundamental theorem of algebra, $P$ factors over $CC$ as
  $ P(z) = c (z - r_1)(z - r_2) dots.c (z - r_m) $
  for some nonzero constant $c$ and complex roots $r_1, ..., r_m$.
  Evaluating this factorization at $T$ and applying both sides to $bf(v)$ yields
  $ c dot (T - r_1 op("id")_V) compose (T - r_2 op("id")_V) compose dots.c compose (T - r_m op("id")_V)(bf(v)) = bf(0). $
  Dividing by $c != 0$, we see that the composition $(T - r_1 op("id")_V) compose dots.c compose (T - r_m op("id")_V)$ maps the nonzero vector $bf(v)$ to $bf(0)$ and is therefore not injective;
  since a composition of injective maps is injective, at least one factor $T - r_i op("id")_V$ is not injective.
  That factor has a nonzero vector in its kernel, so $r_i$ is an eigenvalue of $T$.
]

== Exercises

#exer[
  Compute all eigenvalues and eigenvectors for each of the following matrices:
  $ A = mat(1, 1; 1, 1), quad B = mat(5, 1; 2, 4), quad C = mat(9, 0; 0, 9), quad D = mat(6, 1; 0, 6). $
] <exer-eigen-warmup>

#exer[
  Construct a $2 times 2$ matrix with four nonzero entries whose eigenvalues are $5$ and $7$,
  and compute its eigenvectors.
] <exer-eigen-example>

#exer[
  Compute the eigenvalues and eigenvectors of the $6 times 6$ matrix
  $ mat(5, 0, 0, 0, 0, 0; 0, -9, 0, 0, 0, 0; 0, 0, 5, 0, 0, 0; 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 8, 0; 0, 0, 0, 0, 1, 8). $
  (You can find them without expanding a single determinant.)
] <exer-eigen-6x6>

#exer[
  Using the procedure in @sec-matrix-power, prove that
  $ mat(4, 3; 6, 7)^(20) = mat(33333333333333333334, 33333333333333333333;
    66666666666666666666, 66666666666666666667), $
  where each entry on the right-hand side has $20$ digits.
] <exer-eigen-power>

#exer[Switcharoo][
  Let $V$ be a two-dimensional $CC$-vector space with basis $bf(v)_1$ and $bf(v)_2$.
  Define $T : V -> V$ by $T(bf(v)_1) = bf(v)_2$ and $T(bf(v)_2) = bf(v)_1$.
  Determine all eigenvalues and eigenspaces of $T$, and decide whether $T$ is diagonalizable.
]

#exer[
  Use eigenvalues and eigenvectors of the Fibonacci matrix $M = mat(1, 1; 1, 0)$ (from @ch-matrix)
  to derive Binet's closed-form formula for the $k$th Fibonacci number (for every nonnegative integer $k$):
  $ F_k = 1 / sqrt(5) ( ((1 + sqrt(5))/2)^k - ((1 - sqrt(5))/2)^k ). $
]
