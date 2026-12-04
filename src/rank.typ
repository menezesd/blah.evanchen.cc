#import "@local/evan:1.0.0":*

= Rank

Remember how the dimension of a vector space is its most important number?
For a linear map, the _rank_, which we define in this chapter, plays a similar role:
#tip[
  The rank is the most important number associated to a linear map.
]

Note that in this chapter and the next chapter,
*we use matrices only to make examples more concrete*;
we will never use matrices in definitions or proofs in Phase II.
So, in principle you could have read this chapter before the chapter on matrices
(in fact this was the order that earlier drafts of this textbook did).

== Kernels and images

Suppose $T : V -> W$ is a linear map.
There are two important subspaces associated to $T$ we'll define now.

#defn[Kernel][
  Let $T : V -> W$ be a linear map.
  - The *kernel* of $T$, denoted $ker T$, is the subspace of $V$ defined by
    $ ker T := { bf(v) in V | T(bf(v)) = bf(0) }. $
    The kernel is also called the _nullspace_,
    but we will never use this term.
    (I've never heard a serious mathematician use this term.)

  - The *image* or *column space* of $T$, denoted $im T$, is the subspace of $W$ defined by
    $ im T := { T(bf(v)) | bf(v) in V }. $
]

#exer[Verify that these are indeed subspaces.]

Why is the image also called the *column space*?
Suppose that $T : RR^n -> RR^m$ is encoded by an $m times n$ matrix $M$ with columns $bf(c)_1, ..., bf(c)_n$.
Because $bf(c)_i = T(bf(e)_i)$ for each $i$, applying $T$ to an arbitrary input $bf(v) = ⟨x_1, ..., x_n⟩$ yields
$ T(bf(v)) = x_1 T(bf(e)_1) + dots.c + x_n T(bf(e)_n) = x_1 bf(c)_1 + dots.c + x_n bf(c)_n. $
Thus the set of all possible outputs of $T$ is precisely $op("span")(bf(c)_1, ..., bf(c)_n)$---the span of the _columns_ of $M$.

#example(title: [Examples of kernels and images])[
  - *Projection onto the $x$-axis* ($P : RR^2 -> RR^2$ given by $P(⟨x, y⟩) = ⟨x, 0⟩$):
    The vectors sent to $bf(0)$ are those with $x = 0$, so $ker P$ is the $y$-axis (dimension $1$).
    The outputs are all vectors on the $x$-axis, so $op("im") P$ is the $x$-axis (dimension $1$).

  - *Rotation by $30 degree$* ($R : RR^2 -> RR^2$):
    Only $bf(0)$ rotates to $bf(0)$, so $ker R = {bf(0)}$ (dimension $0$).
    For every vector $bf(w)$ in $RR^2$, rotating $bf(w)$ clockwise by $30 degree$ produces a vector $bf(v)$ with $R(bf(v)) = bf(w)$, so $op("im") R = RR^2$ (dimension $2$).

  - *Zero map* ($Z : V -> W$ given by $Z(bf(v)) = bf(0)$):
    Every vector goes to $bf(0)$, so $ker Z = V$ and $op("im") Z = {bf(0)}$.

  - *Differentiation* ($D : PP_3 -> PP_2$ given by $D(f) = f'$):
    A polynomial has zero derivative if and only if it is constant, so $ker D = RR$ (dimension $1$).
    Every polynomial $a x^2 + b x + c$ in $PP_2$ has an antiderivative $(a slash 3) x^3 + (b slash 2) x^2 + c x$ in $PP_3$,
    so $op("im") D = PP_2$ (dimension $3$).

  - *A $2 times 3$ matrix:* Consider $M : RR^3 -> RR^2$ encoded by
    $ M = mat(1, 2, 3; 2, 4, 6). $
    The second and third columns, $⟨2, 4⟩$ and $⟨3, 6⟩$, are both multiples of the first column $⟨1, 2⟩$,
    so $op("im") M = op("span")(⟨1, 2⟩)$ is a line in $RR^2$ (dimension $1$).
    Meanwhile, the condition $M ⟨x, y, z⟩ = ⟨x + 2y + 3z, 2x + 4y + 6z⟩ = bf(0)$ holds if and only if $x + 2y + 3z = 0$,
    so $ker M = {⟨x, y, z⟩ in RR^3 | x + 2y + 3z = 0}$ is a plane in $RR^3$ (dimension $2$).
]

Below, @thm-linear-map-basis gives a picture (@fig-linmap-basis )
that shows how you can think about how this.

#thm[Picking a basis for linear maps][
  Let $T : V -> W$ be a map of finite-dimensional vector spaces,
  with $n = dim V$, $m = dim W$.
  Then there exists a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$
  and a basis $bf(w)_1$, ..., $bf(w)_m$ of $W$,
  as well as an integer $0 <= k <= min(m,n)$, such that
  $
    T(bf(v)_i) = cases(
      bf(w)_i & "if" i <= k,
      bf(0) & "if" i > k.
    )
  $
  In particular, $dim ker T = n - k$ and $dim op("im") T = k$.
] <thm-linear-map-basis>

@thm-linear-map-basis is ultra important and forms the foundation for our study of $T$.
I'll even draw a cartoon of it to make sure you remember.

#figure(
  image("/figures/linmap-basis.svg", width: auto),
  caption: [The picture of a linear map $T : V -> W$ in a convenient basis.],
) <fig-linmap-basis>

#proof[of @thm-linear-map-basis][
  Let $ker T$ have dimension $n - k$.
  We can pick $bf(v)_(k+1)$, ..., $bf(v)_n$ a basis of $ker T$.
  Then extend it to a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$.

  I claim that $bf(w)_1 = T(bf(v)_1)$, $bf(w)_2 = T(bf(v)_2)$,
  ..., $bf(w)_k = T(bf(v)_k)$ are linearly independent.
  Indeed, if there was some linear dependence between them, we would get
  $ bf(0) = sum_(i=1)^k a_i T(bf(v)_i)
    = T( sum_(i=1)^k a_i bf(v)_i ) $
  which would mean that the vector $sum_(i=1)^k a_i bf(v)_i$ was in $ker T$.
  But we chose $ker T$ as the span of the _other_ basis vectors $bf(v)_(k+1)$, ..., $bf(v)_n$
  so this could only happen if all $a_i$ were $0$.

  Hence, $bf(w)_i$ are linearly independent in $W$.
  By definition, they also span the subspace $im T$ of $W$,
  and we can complete it to a basis of $W$.
]

== Rank <sec-rank>

The number $k$ in @thm-linear-map-basis and @fig-linmap-basis has a special name:

#defn[Rank][
  Let $T : V -> W$ be a linear map between finite-dimensional vector spaces.
  The *rank* of $T$ is defined as
  $ rank(T) := dim im T. $
]

Using this term, we could rephrase the conclusion $dim ker T = n-k$ in @thm-linear-map-basis
as the following corollary:
#cor[Rank-nullity theorem][
  Let $V$ and $W$ be finite-dimensional vector spaces.
  If $T : V -> W$, then
  $ dim V = dim ker T + rank(T). $
] <thm-rank-nullity>
(Some other textbooks use the word _nullity_ to refer to $dim ker T$, but we won't do so.)

#example(title: [Checking rank-nullity on our earlier examples])[
  Let's check @thm-rank-nullity across every example from the previous section:
  #align(center, table(
    columns: 5,
    align: (left, center, center, center, center),
    table.header([Map $T : V -> W$], [$dim V$], [$dim ker T$], [$rank(T)$], [$dim ker T + rank(T)$]),
    [Projection onto the $x$-axis ($RR^2 -> RR^2$)], [$2$], [$1$], [$1$], [$1 + 1 = 2$],
    [Rotation by $30 degree$ ($RR^2 -> RR^2$)], [$2$], [$0$], [$2$], [$0 + 2 = 2$],
    [Zero map ($V -> W$, with $dim V = n$)], [$n$], [$n$], [$0$], [$n + 0 = n$],
    [Differentiation ($PP_3 -> PP_2$)], [$4$], [$1$], [$3$], [$1 + 3 = 4$],
    [Matrix $mat(1, 2, 3; 2, 4, 6)$ ($RR^3 -> RR^2$)], [$3$], [$2$], [$1$], [$2 + 1 = 3$],
  ))
  In every row, the dimensions of the kernel and the image sum to the dimension of the domain $V$.
]

== Full rank

From @thm-linear-map-basis, we know $ rank(T) <= min(dim V, dim W). $
We use the words "full rank" to mean "largest possible rank under @thm-linear-map-basis", that is:
#defn[Full rank][
  Let $T : V -> W$ be a linear map between finite-dimensional vector spaces.
  We say $T$ has *full rank* if $ rank(T) = min(dim V, dim W). $
]

There are special words for particular cases of "full rank".
However, they may not be obviously related at first:

#defn[Injectivity and surjectivity][
  Let $T : V -> W$ be a linear map.

  - We say $T$ is *injective* if,
    for every $bf(w) in W$, there is _at least_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
  - We say $T$ is *surjective* if,
    for every $bf(w) in W$, there is _at most_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
  - We say $T$ is *bijective* or an *isomorphism* if,
    for every $bf(w) in W$, there is _exactly_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
    In this case, we also write $V tilde.equiv W$.
]

#exer[
  Show that $T$ is injective if and only if $ker T = {bf(0)}$.
] <exer-inj-iff-no-kernel>

Depending on your prior education, you may recognize the words
"injective", "surjective", "bijective" from many other contexts.
They aren't specific to linear algebra; you can use these words for any sort of function.
Also, the words _one-to-one_ and _onto_ are older synonyms for "injective" and "surjective",
but we won't use these words because they are too easy to confuse with each other.

What does this have to do with rank? Because of this:

#thm[Injectivity and surjectivity are special cases of full rank][
  Let $T : V -> W$ be a linear map, with $V$ and $W$ finite-dimensional.
  Then:

  1. $T$ is injective if and only if $rank(T) = dim V$.
  2. $T$ is surjective if and only if $rank(T) = dim W$.
  3. $T$ is an isomorphism if and only if $rank(T) = dim V = dim W$.
] <thm-inj-surj-full-rank>

#proof[
  The first item is just @exer-inj-iff-no-kernel restated.
  The second item is by definition.
  The third item follows by putting the other two together.
]

#example(title: [Injective, surjective, bijective, and neither])[
  - *Injective, not surjective:* The inclusion $T : RR^2 -> RR^3$ given by $T(⟨x, y⟩) = ⟨x, y, 0⟩$
    has $ker T = {bf(0)}$ and $rank(T) = 2 = dim RR^2 < dim RR^3$.
  - *Surjective, not injective:* Differentiation $D : PP_3 -> PP_2$ has $rank(D) = 3 = dim PP_2 < dim PP_3$,
    with $ker D = RR$ (all constant polynomials collapse to $0$).
  - *Bijective (an isomorphism):* The shift map $S : PP_2 -> PP_2$ given by $(S f)(x) = f(x + 1)$
    has the inverse $S^(-1)$ given by $(S^(-1) g)(x) = g(x - 1)$, so $ker S = {0}$ and $rank(S) = 3 = dim PP_2$.
  - *Neither injective nor surjective:* The projection $P : RR^2 -> RR^2$ onto the $x$-axis
    has $rank(P) = 1$, which is strictly less than $dim RR^2 = 2$ (for both the domain and the codomain).
]

== Example: Lagrange interpolation

In a lot of situations, you might already _know_ that $dim V = dim W$
In that case, @thm-inj-surj-full-rank plays a similar role to
@propn-50-off-basis as a "50% off" result:
if you want $T$ to be an isomorphism, you only need _one_ of injective or surjective.

Here's an example application of this situation that might look at first
like it comes out of your high school algebra class,
since it doesn't reference linear algebra at all.
Don't worry, it's related.

#thm[Lagrange interpolation][
  Suppose $(x_1, y_1)$, $(x_2, y_2)$, ..., $(x_(n+1), y_(n+1))$ are $n$ points
  with different $x$-coordinates.
  Then there exists a unique polynomial $P in PP_n$
  such that $P(x_i) = y_i$ for all $i$.
]
When $n = 1$ for example, this loosely
says there is a unique line joining two points.

#figure(
  image("/figures/lagrange-n2.svg", width: auto),
  caption: [For $n = 2$, three points with distinct $x$-coordinates determine a unique polynomial
    $P$ in $PP_2$ passing through them (here $P(x) = x^2 - 2x + 2$ passes through $(0, 2)$, $(1, 1)$, and $(3, 5)$).],
) <fig-lagrange-n2>

#proof[
  Consider the linear map
  $ T : PP_n -> RR^(n+1) " defined by " P |-> vec(P(x_1), P(x_2), dots.v, P(x_(n+1))). $
  This is indeed a linear map because,
  well, $T(P + Q) = T(P) + T(Q)$ and $T(c P) = c T(P)$.
  The problem is to show that $T$ is an isomorphism

  Since $dim PP_n = n+1 = dim RR^(n+1)$, by @thm-inj-surj-full-rank,
  we only need to prove $T$ is injective to obtain that it is bijective.
  Equivalently, we need to show that $dim ker T = 0$.

  But suppose $P in ker T$, meaning $P(x_1) = dots.c = P(x_(n+1)) = 0$.
  Then $P$ has roots at $n+1$ different inputs, yet $deg P <= n$.
  So $P$ must be exactly the zero polynomial, as desired.
]

== Exercises

#exer[
  Let $V$ and $W$ be finite-dimensional vector spaces
  with nonzero dimension, and consider linear maps $T : V -> W$.
  Complete the following table by writing
  "sometimes", "always", or "never" for each entry.
  #align(center, table(
    columns: 4,
    [], [$T$ injective], [$T$ surjective], [$T$ isomorphism],
    [If $dim V > dim W$...], [], [], [],
    [If $dim V = dim W$...], [], [], [],
    [If $dim V < dim W$...], [], [], [],
  ))
] <exer-injective-table>

#exerstar[TSTST 2014][
  Let $P(x)$ and $Q(x)$ be arbitrary polynomials with real coefficients,
  and let $d$ be the degree of $P(x)$.
  Assume that $P(x)$ is not the zero polynomial.
  Prove that there exist polynomials $A(x)$ and $B(x)$ such that

  1. Both $A$ and $B$ have degree at most $d/2$,
  2. At most one of $A$ and $B$ is the zero polynomial,
  3. $P$ divides $A + Q dot B$.
]

#exer[
  Let $V$ be a finite-dimensional vector space.
  Let $T : V -> V$ be a linear map which is idempotent,
  meaning $T(T(bf(v))) = T(bf(v))$ for each $bf(v) in V$.
  Prove that $ V = ker T plus.o im T. $
]
