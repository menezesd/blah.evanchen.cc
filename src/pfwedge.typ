#import "@local/evan:1.0.0":*

= Proof of the wedge product basis (@thm-wedge-basis) <ch-pfwedge>

In this section we will prove the difficult result @thm-wedge-basis from Phase I.
For notational convenience, we'll work just on the case
where $V = RR^n$ with standard basis $bf(e)_1$, ..., $bf(e)_n$
and try to prove $Lam^k V$ is $binom(n,k)$-dimensional.

== The case $k = 2$

Let's do the case $k = 2$ first to start.
We saw in Phase V that one way we can show things are linearly independent
is by showing they are _orthonormal_ to each other.
So the basic idea is that we want to _define_ a dot product on $Lam^k V$,
such that $bf(e)_i and bf(e)_j$ are all orthonormal to each other.
That means they're linearly independent,
and since it's clear that they are spanning, they'll be a basis.

The hard part is figuring out how to define that dot product.
#defn[
  We define the dot product on $Lam^2 V$ by the formula
  $ (bf(v)_1 and bf(v)_2) dot (bf(w)_1 and bf(w)_2)
    = (bf(v)_1 dot bf(w)_1) (bf(v)_2 dot bf(w)_2) - (bf(v)_1 dot bf(w)_2) (bf(v)_2 dot bf(w)_1). $
] <def-wedge-dot-2>

... Huh? Where does this come from?
Well, actually, the right way to think about it is that it equals
$ det mat(bf(v)_1 dot bf(w)_1, bf(v)_1 dot bf(w)_2; bf(v)_2 dot bf(w)_1, bf(v)_2 dot bf(w)_2) $
but to use this would be cheating,
because our definition of the determinant _relies_ on @thm-wedge-basis
and thus using $det$ at this point would be circular reasoning.

However, there's nothing wrong with using the _predicted formula_ to define the determinant.
So that's what we're going to do: define the dot product for $Lam^2 RR^n$
as in @def-wedge-dot-2, pretending that we pulled the formula out of thin air,
even though it's because we secretly know the Leibniz formula already.

Because our definition of $Lam^2 V$ involves decreeing lots of things like $bf(v) and bf(v) = 0$
or $(bf(v)_1 + bf(v)_2) and bf(w) = bf(v)_1 and bf(w) + bf(v)_2 and bf(w)$,
we need to verify a _lot_ of things to make sure that @def-wedge-dot-2 both makes sense
and also satisfies the axioms for inner product space.
#todo[did we decide if we are going to do inner product space here?]
For the sake of not boring the reader to tears, I'm not going to actually write that out.
The point is that every property we need to verify turns into some formula,
and you smash the algebra through to make sure it actually checks out, which it will.

Once you manage to convince yourself that @def-wedge-dot-2 indeed holds, then:
#exer[
  Show that $bf(e)_i and bf(e)_j$ do form an orthonormal basis
  of $Lam^2 V$ under @def-wedge-dot-2.
]

And in this way the $k=2$ case of @thm-wedge-basis is proved.

== The general case

In the case of general $k$, the analog of @def-wedge-dot-2 is:
#defn[
  We define the dot product on $Lam^k V$ by the formula
  $ (bf(v)_1 and ... and bf(v)_k) dot (bf(w)_1 and ... and bf(w)_k)
    = sum_(pi) op("sgn")(pi) product_(i=1)^k (bf(v)_i dot bf(w)_(pi(i))) $
  where the sum is over all permutations $pi : {1,...,k} -> {1,...,k}$ and $op("sgn")(pi) in {+1, -1}$ is the sign of $pi$.
] <def-wedge-dot-k>
This is the Leibniz formula for determinant on the matrix
whose $(i,j)$th entry is $bf(v)_i dot bf(w)_j$, but again,
we can't use the word determinant because of the circular reasoning issue.
That's why @def-wedge-dot-k is also officially given as "formula pulled out of thin air",
even though secretly we know exactly where the formula is going to come from.

One then has to mess with the formulas for a while and again prove @def-wedge-dot-k
makes sense as satisfies the axioms for inner product.
