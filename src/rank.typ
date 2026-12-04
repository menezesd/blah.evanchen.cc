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

#defn[Kernel and image][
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

#todo[explain the name column space]

#todo[write a LOT of examples]

Below, @thm-linear-map-basis gives a picture (@fig-linmap-basis)
that shows how you can think about this.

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
  and we can complete them to a basis of $W$.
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

#todo[examples]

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
    for every $bf(w) in W$, there is _at most_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
  - We say $T$ is *surjective* if,
    for every $bf(w) in W$, there is _at least_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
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

#todo[examples]

== Example: Lagrange interpolation

In a lot of situations, you might already _know_ that $dim V = dim W$.
In that case, @thm-inj-surj-full-rank plays a similar role to
@propn-50-off-basis as a "50% off" result:
if you want $T$ to be an isomorphism, you only need _one_ of injective or surjective.

Here's an example application of this situation that might look at first
like it comes out of your high school algebra class,
since it doesn't reference linear algebra at all.
Don't worry, it's related.

#thm[Lagrange interpolation][
  Suppose $(x_1, y_1)$, $(x_2, y_2)$, ..., $(x_(n+1), y_(n+1))$ are $n+1$ points
  with different $x$-coordinates.
  Then there exists a unique polynomial $P in PP_n$
  such that $P(x_i) = y_i$ for all $i$.
]
When $n = 1$ for example, this loosely
says there is a unique line joining two points.

#todo[draw an illustration for $n = 2$]

#proof[
  Consider the linear map
  $ T : PP_n -> RR^(n+1) " defined by " P |-> vec(P(x_1), P(x_2), dots.v, P(x_(n+1))). $
  This is indeed a linear map because,
  well, $T(P + Q) = T(P) + T(Q)$ and $T(c P) = c T(P)$.
  The problem is to show that $T$ is an isomorphism.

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
