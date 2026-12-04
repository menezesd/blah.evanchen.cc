#import "@local/evan:1.0.0":*

= Proofs of the dot product property <ch-dotpf>

== Deriving the geometric definition of dot product from the algebraic one  <sec-dotpf-alg>

This proof is short, but harder to come up with.

We have two definitions in play and we want to show they coincide, which makes notation awkward.
So in what follows, our notation $bf(u) dot bf(v)$ will always refer to the
_algebraic_ definition; and we will _prove_ that $bf(u) dot bf(v) = |bf(u)| |bf(v)| cos theta$.

The algebraic definition is already enough to tell us that
#eqn[
  $ bf(w) dot bf(w) = |bf(w)|^2 $
  <eqn-dot-sq>
]
by the Pythagorean theorem: if $bf(w) = ⟨a_1, ..., a_n⟩ $
then both sides equal $a_1^2 + ... + a_n^2$.

Let $C$ denote the origin, and let $A$ and $B$ denote the endpoints of $bf(u)$ and $bf(v)$
when we draw them as arrows emanating from the origin.
Hence $bf(v) - bf(u)$ is a vector pointing from $A$ to $B$.

#figure(
  image("/figures/appendix-dotpf-loc.svg", width: auto),
  caption: [We use the law of cosines on triangle $A B C$ together with
    three applications of @eqn-dot-sq to show the geometric definition of dot product.],
) <fig-appendix-dotpf-loc>

We now use @eqn-dot-sq three times as follows:
$ A B^2 &= (bf(v) - bf(u)) dot (bf(v) - bf(u)) \
  &= bf(v) dot bf(v) + bf(u) dot bf(u) - 2 bf(u) dot bf(v) \
  &= C A^2 + C B^2 - 2 bf(u) dot bf(v). $
However, the law of cosines on triangle $A B C$ also tells us that
$ A B^2 = C A^2 + C B^2 - 2 (C A)(C B) cos theta $
where $theta$ is the angle between $bf(u)$ and $bf(v)$.
Setting the two equations for $A B^2$ equal gives
$ bf(u) dot bf(v) = (C A)(C B) cos theta. $
As $|bf(u)| = C A$ and $|bf(v)| = C B$, the proof is complete.

== Deriving the algebraic definition of dot product from the geometric one <sec-dotpf-geo>

The proof in @sec-dotpf-alg might seem magical.
Indeed, it's so short because it's cheating in some way:
it starts with the algebraic definition.
But if you've never seen the dot product before, that algebraic definition is unnatural;
you wouldn't have any idea to write the expression $a_1 b_1 + ... + a_n b_n$.
So in this section we give a proof that _starts_ from the geometric formula
and shows how you would come up with $a_1 b_1 + ... + a_n b_n$.

So this time our convention is flipped from @sec-dotpf-alg:
in what follows, our notation $bf(u) dot bf(v)$ will always refer to the
_geometric_ definition; that is $bf(u) dot bf(v) := |bf(u)| |bf(v)| cos theta$.
And our goal is to show that it matches the algebraic definition.

We will assume that $|bf(u)| = 1$ (i.e. $bf(u)$ is a unit vector)
so that $bf(u) dot bf(v)$ is the length of the projection of $bf(v)$ onto $bf(u)$.
This is OK to assume because in the general case one just scales everything by $|bf(u)|$.

=== Easy special case

As a warmup, try to show that if $bf(u) = vec(a,b)$ is any vector, then $bf(u) dot ee_1 = a$.
(This is easy. The projection of $bf(u)$ onto $ee_1$ is literally $a$.)

=== Main proof

For concreteness, specialize to $RR^2$ and consider $bf(u) dot bf(v)$
where $bf(u) = vec(a,b)$ is a unit vector (i.e. $|bf(u)| = 1$),
and $bf(v) = vec(x,y)$ is any vector in $RR^2$.
Then we want to show that the projection of $bf(v)$ onto $bf(u)$ has length $x a + y b$.
See @fig-appendix-dotpf-proj.

#figure(
  image("/figures/appendix-dotpf-proj.svg", width: 75%),
  caption: [Proof that the dot product is given by the projection],
) <fig-appendix-dotpf-proj>

The basic idea is to decompose $bf(v) = x ee_1 + y ee_2$.
The length of projection of $bf(v)$ onto $bf(u)$
can be decomposed then into the lengths of projections of $x ee_1$ and $y ee_2$.
(To see this, tilt your head so the green line is horizontal;
recall that the black quadrilateral is a rectangle, hence also a parallelogram).
In other words,
$ bf(u) dot bf(v) = bf(u) dot (x ee_1 + y ee_2)
  = x (bf(u) dot ee_1) + y (bf(u) dot ee_2). $
But we already did the special cases before:
$ bf(u) dot ee_1 &= a \
  bf(u) dot ee_2 &= b. $
Hence, we get the right-hand side is
$ bf(u) dot bf(v) = x a + y b, $
as advertised.
In summary, by using the black parallelogram, we were able to split $bf(u) dot bf(v)$
into two easy cases we already know how to do.

The same idea will work in $RR^3$ if you use $bf(v) = x ee_1 + y ee_2 + z ee_3$
instead, and replace the parallelogram with a parallelepiped,
in which case one now has $3$ easy cases.
And so on in $n$ dimensions.
