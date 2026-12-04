#import "@local/evan:1.0.0":*

= Orthonormal bases

#danger[
  *THIS CHAPTER HAS NOT BEEN WRITTEN YET.*
  For now, this is just a dump of loosely corresponding content from Napkin/LAMV.
]

== Orthogonality

Our next goal is to give the geometric notion of "perpendicular".
The definition is easy enough:
#defn[Orthogonal vectors][
  Two nonzero vectors $bf(v)$ and $bf(w)$ in $RR^n$
  are *orthogonal* if $bf(v) dot bf(w) = 0$.
]

As we expect from our geometric intuition in $RR^n$,
this implies independence:
#lem[Orthogonal vectors are independent][
  Any set of pairwise orthogonal vectors $bf(v)_1$, $bf(v)_2$, ..., $bf(v)_n$,
  with $|bf(v)_i| != 0$ for each $i$,
  is linearly independent.
] <lem-orthog-indep>
#proof[
  Consider a dependence
  $ a_1 bf(v)_1 + dots.c + a_n bf(v)_n = bf(0) $
  for $a_i$ in $RR$.
  Then $ 0 = bf(v)_1 dot (sum a_i bf(v)_i) = a_1 |bf(v)_1|^2. $
  Hence $a_1 = 0$, since we assumed $|bf(v)_1| != 0$.
  Similarly $a_2 = dots.c = a_n = 0$.
]

In light of this, we can now consider a stronger condition on our bases:
#defn[Orthonormal basis][
  An *orthonormal* basis of a
  subspace $V subset.eq RR^n$
  is a basis $bf(v)_1$, ..., $bf(v)_m$ such that
  $|bf(v)_i| = 1$ for every $i$ and
  $bf(v)_i dot bf(v)_j = 0$ for any $i != j$.
]
#example(title: [$RR^n$ has a standard basis])[
  In $RR^n$ equipped with the standard dot product,
  the standard basis $ee_1$, ..., $ee_n$ is also orthonormal.
]
This is no loss of generality:
#thm[Gram-Schmidt][
  Let $V subset.eq RR^n$ be a subspace.
  Then it has an orthonormal basis.
] <thm-gram-schmidt>
#proof(supplement: [Sketch of proof])[
  One constructs the orthonormal basis explicitly from any basis
  $bf(v)_1$, ..., $bf(v)_m$ of $V$.
  Define $op("proj")_(bf(u)) (bf(w)) = (bf(w) dot bf(u)) / (bf(u) dot bf(u)) bf(u)$.
  Then recursively define
  $
    bf(u)_1 &= bf(v)_1 \
    bf(u)_2 &= bf(v)_2 - op("proj")_(bf(u)_1)(bf(v)_2) \
    bf(u)_3 &= bf(v)_3 - op("proj")_(bf(u)_1)(bf(v)_3) - op("proj")_(bf(u)_2)(bf(v)_3) \
    &dots.v \
    bf(u)_m &= bf(v)_m - op("proj")_(bf(u)_1)(bf(v)_m) - dots.c - op("proj")_(bf(u)_(m-1))(bf(v)_m).
  $
  One can show the $bf(u)_i$ are pairwise orthogonal and not zero;
  normalizing each to $bf(u)_i / (|bf(u)_i|)$ yields an orthonormal basis of $V$.
]
Thus, we can generally assume our bases are orthonormal.

Worth remarking:
#example(title: [The dot product is the "only" inner form])[
  Let $V subset.eq RR^n$ be a subspace,
  and consider _any_ orthonormal basis $bf(v)_1$, ..., $bf(v)_m$.
  Then we have that
  $
    (a_1 bf(v)_1 + dots.c + a_m bf(v)_m) dot (b_1 bf(v)_1 + dots.c + b_m bf(v)_m)
    = sum_(i,j=1)^m a_i b_j (bf(v)_i dot bf(v)_j)
    = sum_(i=1)^m a_i b_i
  $
  owing to the fact that the ${bf(v)_i}$ are orthonormal.
]
And now you know why the dot product expression is so ubiquitous.

== Exercises

#prob[Taiwan IMO camp][
  In a town there are $n$ people and $k$ clubs.
  Each club has an odd number of members,
  and any two clubs have an even number of common members.
  Prove that $k <= n$.
]
