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

#todo[$x+y+z=0$ plane]

#todo[$PP_2 -> PP_2$ by $x |-> x+1$]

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

== Exercises
