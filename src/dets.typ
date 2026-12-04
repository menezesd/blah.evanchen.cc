#import "@local/evan:1.0.0":*

= Determinants <ch-dets>

In this chapter we will only talk about endomorphisms.
Like with dimension and rank, the concept of determinant is critical:
#tip[
  *The determinant is the most important number associated to an endomorphism*.
  In particular, whether the determinant is zero or not will tell you a lot of information.
]

Normally, defining the determinant is quite difficult.
However, with @ch-wedge completed, we'll be able to do so pretty quickly.

== The map $Lam^k T : Lam^k V -> Lam^k V$

Let's tie our newfound knowledge of linear maps into wedge products.
If you have an endomorphism $T : V -> V$,
then you can extend it to an endomorphism on the $k$-wedge product (for any $k$) like so:
#defn[
  Let $T : V -> V$ be an endomorphism, and $k >= 1$ an integer.
  Then we define a map $Lam^k T : Lam^k V -> Lam^k V$ by
  $ bf(v)_1 and bf(v)_2 and dots.c and bf(v)_m
    |-> T(bf(v)_1) and T(bf(v)_2) and dots.c and T(bf(v)_m) $
]
It is not difficult to check, using the axioms, that this is indeed a well-defined linear map.

#example(title: [Example of $Lam^2 T$ for $T : RR^4 -> RR^4$])[
  Let $T : RR^4 -> RR^4$ be the endomorphism defined by
  let $T(bf(e)_1) = bf(e)_2$, $T(bf(e)_2) = 2 bf(e)_3$, $T(bf(e)_3) = bf(e)_3$ and $T(bf(e)_4) = 2 bf(e)_2 + bf(e)_3$.
  Then, for example, $Lam^2 T$ would send
  $
    (bf(e)_1 and bf(e)_2) + (bf(e)_3 and bf(e)_4)
    &|-> T(bf(e)_1) and T(bf(e)_2) + T(bf(e)_3) and T(bf(e)_4) \
    &= bf(e)_2 and 2 bf(e)_3 + bf(e)_3 and (2 bf(e)_2 + bf(e)_3) \
    &= 2(bf(e)_2 and bf(e)_3 + bf(e)_3 and bf(e)_2) \
    &= 0.
  $
]

Now here's something interesting.
Suppose $V$ is finite-dimensional, with $n = dim V$.
Then $Lam^n V$ should be a space of dimension $binom(n, n) = 1$,
i.e. it's a one-dimensional space.
But we know that _a linear map from $RR$ to $RR$ is just multiplication by a constant_.
Hence $Lam^n T$ is multiplication by some constant.
#defn[Determinant][
  Let $T : V -> V$, where $n = dim V$.
  Then $Lam^n T$ is multiplication by a constant $c$;
  we define the *determinant* of $T$, denoted $det T$, as that constant.
]
And that is the definition of a determinant!
Note in particular, this definition doesn't refer to a basis.
(Even though in practice, when we actually try to calculate the determinant,
we usually pick some basis first.)
So when you are doing practical calculation,
you can pick whichever basis is most convenient for you,
and always get the same number no matter which one you pick.

== Examples of determinant calculation

#example(title: [Cyclic shift on the plane $x + y + z = 0$])[
  Let $V = {⟨x, y, z⟩ in RR^3 | x + y + z = 0}$ be our favorite two-dimensional subspace of $RR^3$,
  and define the endomorphism $T : V -> V$ by cycling the coordinates:
  $ T(⟨x, y, z⟩) := ⟨y, z, x⟩. $
  (Notice that if $x + y + z = 0$, then $y + z + x = 0$, so $T$ maps $V$ back into $V$.)

  To compute $det T$, choose the basis $bf(v)_1 = ⟨1, 0, -1⟩$ and $bf(v)_2 = ⟨0, 1, -1⟩$ of $V$.
  Applying $T$ to these two basis vectors gives
  $ T(bf(v)_1) &= ⟨0, -1, 1⟩ = -bf(v)_2, \
    T(bf(v)_2) &= ⟨1, -1, 0⟩ = bf(v)_1 - bf(v)_2. $
  Therefore, on the one-dimensional space $Lam^2 V$ (with basis $bf(v)_1 and bf(v)_2$),
  the induced map $Lam^2 T$ acts by
  $ bf(v)_1 and bf(v)_2 stretch(|->)^(Lam^2 T) T(bf(v)_1) and T(bf(v)_2)
    = (-bf(v)_2) and (bf(v)_1 - bf(v)_2)
    = - bf(v)_2 and bf(v)_1
    = bf(v)_1 and bf(v)_2. $
  Thus $Lam^2 T$ is multiplication by $1$, so $det T = 1$.
  (Geometrically, cycling the three coordinates rotates the plane $x + y + z = 0$ by $120 degree$,
  a rotation that preserves signed area.)
]

#example(title: [The shift map $x |-> x + 1$ on $PP_2$])[
  Define the endomorphism $S : PP_2 -> PP_2$ by $(S f)(x) = f(x + 1)$.
  Using the basis $(1, x, x^2)$ of $PP_2$, we have
  $ S(1) = 1, #h(1.5em) S(x) = x + 1, #h(1.5em) S(x^2) = x^2 + 2x + 1. $
  Now apply $Lam^3 S$ to the basis element $1 and x and x^2$ of $Lam^3 PP_2$:
  $ 1 and x and x^2 stretch(|->)^(Lam^3 S) 1 and (x + 1) and (x^2 + 2x + 1). $
  Because $1 and 1 = 0$, the term $1$ inside $(x + 1)$ drops out, leaving $1 and x and (x^2 + 2x + 1)$.
  Similarly, the terms $2x$ and $1$ inside $(x^2 + 2x + 1)$ repeat vectors already present and vanish,
  leaving simply
  $ 1 and (x + 1) and (x^2 + 2x + 1) = 1 and x and x^2. $
  Hence $det S = 1$.
]

#example(title: [The determinant of a $2 times 2$ matrix])[
  For $V = RR^2$ with standard basis $bf(e)_1$ and $bf(e)_2$, let
  $ T = mat(a, c; b, d). $
  In other words, $T(bf(e)_1) = a bf(e)_1 + b bf(e)_2$ and $T(bf(e)_2) = c bf(e)_1 + d bf(e)_2$.

  Consider $Lam^2 V$, which is one-dimensional with basis $bf(e)_1 and bf(e)_2$.
  Now $Lam^2 T$ sends it to
  $
    bf(e)_1 and bf(e)_2 stretch(|->)^(Lam^2 T) T(bf(e)_1) and T(bf(e)_2)
    = (a bf(e)_1 + b bf(e)_2) and (c bf(e)_1 + d bf(e)_2)
    = (a d - b c)(bf(e)_1 and bf(e)_2).
  $
  So $Lam^2 T : Lam^2 V -> Lam^2 V$ is multiplication by $a d - b c$,
  because it sent $bf(e)_1 and bf(e)_2$ to $(a d - b c)(bf(e)_1 and bf(e)_2)$.
  Hence, we say $det T = a d - b c$.
]

#exer[
  Do the boring calculation that shows that
  $ det mat(a_(11), a_(12), a_(13); a_(21), a_(22), a_(23); a_(31), a_(32), a_(33))
    &= a_(11) a_(22) a_(33) - a_(11) a_(32) a_(23) \
    &+ a_(21) a_(32) a_(13) - a_(21) a_(12) a_(33) \
    &+ a_(31) a_(12) a_(23) - a_(31) a_(22) a_(13).  $
] <exer-3x3-bash>


== The determinant is multiplicative

In school, you might have learned that if $M$ and $N$ are $n times n$ square matrices
dimension then $det(M N) = det(M) det(N)$.
This is so mysterious from the matrix-based formulas for determinant
($a d - b c$ and @exer-3x3-bash) that it makes a good busy-work punishment
for students in detention.
For example, for $n = 2$, it is saying that
$ det( mat(a,b;c,d) mat(p,q;r,s) ) = (a d - b c)(p s - q r) $
which you could verify slowly with matrix multiplication on the left-hand side.

#exer[
  Imagine you are a really mean math teacher giving the $n=3$ assignment for detention.
  Write down the desired identity
  and estimate how long your detention student would need to verify it.
]

However, we have a much better definition of determinant than most high schools.
So the proof will only take a few lines.

#thm[
  Let $V$ be a finite dimensional vector space.
  If $S : V -> V$ and $T : V -> V$ are endomorphisms of $V$ then
  $ det(S compose T) = det(S) det(T). $
] <thm-det-mult>

#proof[
  Let $n = dim V$.
  It is easy to see that
  $ Lam^n (S compose T) = Lam^n S compose Lam^n T $
  by writing out the definitions involved (try it).

  However, $Lam^n V$ is a one-dimensional space.
  On the left-hand side $Lam^n (S compose T)$ is multiplication by $det(S compose T)$.
  On the right-hand side the map is multiplication by $det(S)$ followed
  by multiplication by $det(T)$.
  For these maps to be the same, it follows $det(S compose T) = det(S) det(T)$.
]

== The determinant detects isomorphism

We immediately have the following:

#thm[
  Let $V$ be a finite dimensional vector space and $T : V -> V$ be an endomorphism.
  Then $T$ is an isomorphism if and only if $det(T) != 0$.
] <thm-det-nonzero>
#proof[
  Choose an arbitrary basis $bf(v)_1$, ..., $bf(v)_n$.
  Then
  $ T "is an isomorphism" &<==> T(bf(v)_1), ..., T(bf(v)_n) "are also a basis of" V \
    &<==> T(bf(v)_1), ..., T(bf(v)_n) "are linearly independent" \
    &<==> T(bf(v)_1) and T(bf(v)_2) and ... and T(bf(v)_n) != 0 $
  where the second implication is by @propn-50-off-basis
  and the third implication is by @thm-wedge-lin-indp.
  However, since
  $ T(bf(v)_1) and T(bf(v)_2) and ... and T(bf(v)_n) = det(T) (bf(v)_1 and ... and bf(v)_n) $
  the condition we want is exactly $det(T) != 0$ as desired.
]

We can actually use this test in any situation where we have
a map between vector spaces of the same dimension.
Here the tricky part is that if we just have a map $T : V -> W$,
where $dim V = dim W$,
there is no good way to define $det(T)$ in an intrinsic way,
unless we commit to a choice of basis for $V$ and $W$.
However, if all we care about is whether $T$ is an isomorphism,
we can just choose an arbitrary convenient basis and check that matrix $M$ instead;
we only care whether or not $det(M)$ happens to be zero.

#cor[
  Let $V$ and $W$ be finite dimensional vector spaces with $n = dim V = dim W$,
  and let $T : V -> W$ be a linear map.
  Pick any basis for $V$ and $W$, and encode $T$ as a matrix $M$ in that basis.
  Then $T$ is an isomorphism if and only if $det(M) != 0$.
] <cor-det-nonzero>

#proof[
  Let $bf(v)_1$, ..., $bf(v)_n$ and $bf(w)_1$, ..., $bf(w)_n$ be the selected bases.
  Consider the composed map
  $ Phi : RR^n -> V ->^T W -> RR^n. $
  Here the map $RR^n -> V$ is the silly map that renames $bf(e)_i |-> bf(v)_i$ for all $i$,
  and $W -> RR^n$ is the analogous map that renames $bf(w)_i |-> bf(e)_i$ for all $i$.
  Then $M$ is the encoding of $Phi$, so
  $ T "is an isomorphism" <==> Phi "is an isomorphism" <==> det(M) != 0 $
  as desired.
]

== $star.filled$ Example: Norms and Pell equations <sec-norms>

Here is a number-theoretic application showing why @thm-det-mult and vector spaces over $QQ$
earn their keep.
Recall from Chapter 7 that
$ V = QQ(sqrt(2)) := { a + b sqrt(2) | a, b in QQ } $
is a two-dimensional $QQ$-vector space with basis $(1, sqrt(2))$.

For every element $alpha = a + b sqrt(2)$ in $QQ(sqrt(2))$,
multiplication by $alpha$ defines a $QQ$-linear endomorphism $M_alpha : V -> V$
sending $z$ to $alpha z$.
Let's compute its determinant in the basis $(1, sqrt(2))$:
$ M_alpha (1) &= a dot 1 + b dot sqrt(2), \
  M_alpha (sqrt(2)) &= 2b dot 1 + a dot sqrt(2). $
In matrix form, $M_alpha = mat(a, 2b; b, a)$, so
$ det(M_alpha) = a^2 - 2 b^2. $
Number theorists call this number the *norm* of $alpha$, written $N(a + b sqrt(2)) := a^2 - 2 b^2$.

Now notice that for all elements $alpha$ and $beta$ in $QQ(sqrt(2))$, multiplying first by $beta$ and then by $alpha$ is the same as multiplying by $alpha beta$:
$ M_(alpha beta) = M_alpha compose M_beta. $
With no algebraic bashing, taking determinants of both sides and invoking @thm-det-mult gives
$ N(alpha beta) = det(M_(alpha beta)) = det(M_alpha) det(M_beta) = N(alpha) N(beta). $

This identity generates infinitely many integer solutions to *Pell's equation* $x^2 - 2 y^2 = 1$.
Spot one nontrivial solution by eye: $x = 3$ and $y = 2$, which satisfies $3^2 - 2 dot 2^2 = 1$,
or equivalently $N(3 + 2 sqrt(2)) = 1$.
Now raise $alpha = 3 + 2 sqrt(2)$ to each positive integer power $k$, writing
$ (3 + 2 sqrt(2))^k = x_k + y_k sqrt(2) $
for integers $x_k$ and $y_k$.
By multiplicativity of the norm,
$ x_k^2 - 2 y_k^2 = N(alpha^k) = N(alpha)^k = 1^k = 1. $
For example:
- For $k = 1$, the power $3 + 2 sqrt(2)$ gives $3^2 - 2 dot 2^2 = 1$;
- For $k = 2$, the power $(3 + 2 sqrt(2))^2 = 17 + 12 sqrt(2)$ gives $17^2 - 2 dot 12^2 = 289 - 288 = 1$;
- For $k = 3$, the power $(3 + 2 sqrt(2))^3 = 99 + 70 sqrt(2)$ gives $99^2 - 2 dot 70^2 = 9801 - 9800 = 1$.

Thus @thm-det-mult hands us infinitely many integer solutions to $x^2 - 2 y^2 = 1$ for free.

== Exercises

#exer[
  Let $V$ be an $n$-dimensional vector space and let $c$ be a real number.
  Compute $det(c dot op("id")_V)$, where $c dot op("id")_V : V -> V$ scales every vector by $c$.
]

#exer[
  Let $T : V -> V$ be an isomorphism of a finite-dimensional vector space $V$,
  and let $T^(-1) : V -> V$ be its inverse map.
  Use @thm-det-mult to prove that $det(T) != 0$ and $det(T^(-1)) = 1 slash det(T)$.
]

#exer[
  Let $V$ be a nonzero finite-dimensional vector space, and suppose that an endomorphism $T : V -> V$
  satisfies $T^k = 0$ for some positive integer $k$ (meaning that applying $T$ a total of $k$ times produces the zero map).
  Prove that $det T = 0$.
]

#exer[
  Compute $det T$ for each of the following endomorphisms without writing down a matrix:
  #set enum(numbering: "(a)")
  + The reflection $T : RR^2 -> RR^2$ across a line through the origin in $RR^2$.
  + The map $T : PP_3 -> PP_3$ given by $(T f)(x) = f(2x + 1)$.
  + The map $T : PP_2 -> PP_2$ given by $(T f)(x) = f(-x)$.
]

#exer[Complex numbers as $2 times 2$ matrices][
  Regard $CC$ as a two-dimensional real vector space with basis $(1, i)$.
  For each complex number $z = a + b i$ with real numbers $a$ and $b$, let $M_z : CC -> CC$ be multiplication by $z$.
  Write the $2 times 2$ real matrix of $M_z$, compute $det(M_z)$,
  and explain what @thm-det-mult says about $|z w|^2$ for two complex numbers $z$ and $w$.
]
