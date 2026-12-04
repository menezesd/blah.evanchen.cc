#import "@local/evan:1.0.0":*

= Vector spaces

== Definition and examples of a vector space <sec-example-vspace>

We'll start with the following definition, which is actually a white lie.

#defn[Vector space, provisional][
  A (real) *vector space* $V$ is any set obeying the following two requirements:

  - *Addition axiom*:
    If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - *Scaling axiom*:
    If $bf(v)$ is in $V$ and $c$ is a real number, then $c dot bf(v)$ is in $V$.

  The elements of $V$ are then referred to as "vectors".
] <defn-provisional-vspace>

I say this is a white lie because I haven't actually defined "addition"
$bf(v)+bf(w)$ or "scaling" yet.
I will do this in @sec-full-def-vspace (and you may skip ahead to there if you like).
However, practically speaking in every example of a vector space we encounter,
it will be obvious what addition or scaling are intended to be.

#warning(title: [Warning: Multiplication of vectors is banned until Phase V])[
  In contrast, we do _not_ talk about multiplying two vectors yet.
  That is, at present, we *only* allow scaling vectors by real numbers.
  Until then, any expression like $bf(v) bf(w)$ or
  $bf(v) dot bf(w)$ will always be considered a
  #link("https://web.evanchen.cc/upload/1802/tsafe-1802.pdf")[type error].

  The first time we allow any sort of "product" is the wedge products, defined in @ch-wedge.
  Later on in Phase V we then define a "dot product".
]

This means that _any_ kind of collection $V$ where the two rules above are satisfied
qualifies as a vector space.
This is an intentionally wide net.
In textbooks written by sane people, vector spaces are often restricted to $RR^n$
or its subspaces, in order to make things more concrete for beginners.
But that won't be good enough for us: for example, @ch-wedge won't be possible to do
restricted to a subspace of $RR^n$.

Here is one example to start:

#example(title: [Quadratic polynomials, aka my favorite example])[
  My favorite example of a vector space is the
  set of polynomials of degree at most two in a variable $x$, namely
  $ PP_2 = {a x^2 + b x + c | a, b, c in RR}. $
  That is, in this example, the word "vector" refers to such a polynomial, like $x^2+5$
  or $6x+7$ or $0$ or $3x$,
  and the "vector space" $PP_2$ is the set of all such vectors.
]

For this example $PP_2$, we can check the two axioms in the definition above are satisfied:

1. When you add two polynomials in $PP_2$, you get another polynomial in $PP_2$:
   for example if $bf(v) = x^2+5$ and $bf(w) = 6x+7$, then
   $ bf(v) + bf(w) = (x^2+5) + (6x+7) = x^2+6x+12 in PP_2 $
   is also an element of $PP_2$.
2. When you scale a polynomial in $PP_2$ by a real number, you get another polynomial in $PP_2$:
   for example if $bf(v) = x^2+5$ and $c = 8$, then
   $ c dot bf(v) = 8 (x^2+5) = 8x^2 + 40 in PP_2 $
   is also an element of $PP_2$.

From the way $PP_2$ is written, you probably already have a hunch this vector space
has "dimension $3$", in the sense "it takes three real numbers to specify an element of $PP_2$".
That's right.
In general, the correct instinct is
"the dimension the number of real parameters".
By the end of this chapter, we'll make this into a real definition.

#exer[
  In the quadratic polynomial example,
  I was careful to say "degree at most $2$" instead of "degree $2$".
  Indeed, the set
  $ S = {a x^2 + b x + c | a, b, c in RR, a != 0} $
  fails both axioms in our definition.
  Give a counterexample for each axiom.
]

#example(title: [Further examples of vector spaces])[
  Like in the previous example, we'll mention what the dimension of each example turns out to be,
  to test your instincts (even though we haven't defined dimension officially yet).

  - The complex numbers $CC = {a + b i | a, b in RR}$ are a two-dimensional vector space too.
    (The sum of two complex numbers is a complex number;
    scaling a complex number by a real number gives a complex number.)
  - The real numbers $RR$ form a vector space of dimension $1$.
  - Three-dimensional Euclidean space $RR^3$, defined by
    $ RR^3 := {⟨x,y,z⟩ | x, y, z in RR} $
    forms a $3$-dimensional vector space.
    In case you haven't seen this before,
    the addition and scaling are done componentwise:
    $ ⟨x_1, y_1, z_1⟩ + ⟨x_2, y_2, z_2⟩ &:= ⟨x_1+x_2, y_1+y_2, z_1+z_2⟩ \
      c dot ⟨x,y,z⟩ &:= ⟨c x, c y, c z⟩. $
  - More generally, $n$-dimensional Euclidean space $RR^n$ defined by
    $ RR^n := {⟨x_1,...,x_n⟩ | x_1, ..., x_n in RR} $
    forms an $n$-dimensional vector space, under componentwise addition and scaling.
]

#example(title: [Important example: the plane $x+y+z=0$])[
  One important further example is
  $ V = {⟨x, y, z⟩ | x + y + z = 0 "and" x, y, z in RR} $
  which is the set of triples of real numbers $⟨x,y,z⟩$ such that $x+y+z=0$.
  For example, $⟨3,4,-7⟩$ is a vector in $V$, as is $⟨2,-8,6⟩$, as is the sum
  $ ⟨3,4,-7⟩ + ⟨2,-8,6⟩ = ⟨5,-4,-1⟩. $

  There are a few equivalent ways to write $V$, such as (among others):
  $ V &= {⟨x,y,-(x+y)⟩ | x,y in RR} \
    V &= {⟨x,-(x+z),z⟩ | x,z in RR} \
    V &= {⟨-(y+z),y,z⟩ | y,z in RR}. $
  However, all of them have the property that there are two variables.
  So we ought to suspect $dim V = 2$, and again, at the end of this chapter, we'll prove it.
]
#exer[
  Write down a proof that the vector space $V$ above satisfies the two axioms.
]
#exer[
  Consider instead the set
  $ S = {⟨x, y, z⟩ | x + y + z = 1 "and" x, y, z in RR}. $
  This set $S$ fails _both_ requirements to be a vector space.
  Find a counterexample for each.
]

#example(title: [Examples of infinite-dimensional vector spaces])[
  Here are some examples that can be said to be _infinite-dimensional_.
  (However, this book will mostly focus on finite-dimensional vector spaces.)

  + The set of _all_ polynomials with real coefficients is a vector space.
    (The standard notation for this space is $RR[x]$, rather than $PP_(oo)$.)

  + The set of all functions $f : RR -> RR$ is also a vector space.
  + The set of all _continuous_ functions $f : RR -> RR$ is also a vector space.
  + The set of all _differentiable_ functions $f : RR -> RR$ is also a vector space.
]

== The definition of basis <sec-basis>

Our first goal will be to make precise an official definition of "dimension".
To do this we need to introduce the notion of a *basis*.

Let's go back to the favorite example
$ PP_2 = {a x^2 + b x + c | a, b, c in RR}. $
The basic idea is that we "$PP_2$ has ${1,x,x^2}$ as a basis".
And we can quickly write a definition that makes this precise.

#defn[Linear combination][
  Suppose $S = {bf(v)_1, ..., bf(v)_n}$ is a finite set of vectors.
  A *linear combination* of some vectors is a sum of the form
  $ r_1 bf(v)_1 + dots.c + r_n bf(v)_n, $
  where $r_1, ..., r_n in RR$.
  The linear combination is called *trivial*
  if $r_1 = r_2 = dots.c = r_n = 0$, and *nontrivial* otherwise.
]
Colloquially, the way you should think of this in your head is:
#idea[
  "A linear combination of a set $S$ is a vector you can build out of things in $S$."
]
Some complications arise if $S$ is infinite.
We defer that discussion to @sec-inf-lincomb.

#defn[Basis][
  A *basis* for a vector space $V$ is a set of elements
  $bf(v)_1$, ..., $bf(v)_n$ such that
  every element of $V$ is a linear combination of $bf(v)_i$ in _exactly one way_.
]

Let's give a few examples.

#example[
  - For $V = { a x^2 + b x + c | a,b,c in RR }$,
    the set ${1, x, x^2}$ forms a basis of $V$ by definition.

  - For $V = RR^2$ the standard basis vectors $bf(e)_1 = ⟨1,0⟩$ and $bf(e)_2 = ⟨0,1⟩$
    are a basis. Indeed, given any $⟨x,y⟩ in RR^2$, the unique combination is
    $ vec(x,y) = x vec(1,0) + y vec(0,1). $

  - For $V = RR^n$,
    the standard basis vectors $bf(e)_1$, ..., $bf(e)_n$
    (defined in @sec-notation) are a basis.

  - The most interesting example we've encountered is the plane
    $ V = {⟨x, y, z⟩ | x + y + z = 0 "and" x, y, z in RR}. $
    Here, it is not immediately obvious what the basis should be.
    If one adopts $ V = {⟨x,y,-(x+y)⟩ | x,y in RR} $
    then one example of a basis would be the two vectors $⟨1,0,-1⟩$ and $⟨0,1,-1⟩$.
]

#exer[
  In the last example, convince yourself that $⟨1,0,-1⟩$ and $⟨0,1,-1⟩$
  do form a basis for the plane $x+y+z=0$.

  Then, give a different example of a basis that looks as different as possible.
]

There is a second way to define a basis.
Recall that in the definition we just gave,
we want every vector to be represented as a linear combination in _exactly one way_.
That's a strong requirement, and when trying to work with proofs,
it will often be easier to take it in two halves:
#align(center)[
  "exactly one way" = "at least one way (existence)" + "at most one way (uniqueness)".
]
There are words corresponding to each of these two halves.

#defn[Linear independence and spanning][
  Let $bf(v)_1$, ..., $bf(v)_n$ be elements of a vector space $V$.

  - It is called *spanning* if every $bf(v) in V$ can be written as
    a linear combination of the $bf(v)_i$.

  - It is called *linearly independent* if there
    is no nontrivial linear combination with value $bf(0)$.
    (Observe that $bf(0) = 0 dot bf(v)_1 + 0 dot bf(v)_2 + dots.c + 0 dot bf(v)_n$
    is always true --- the assertion is that there is no other
    way to express $bf(0)$ in this form.)
]

#propn[
  Let $bf(v)_1$, ..., $bf(v)_n$ be elements of a vector space $V$.
  They form a basis if and only it is both spanning and linearly independent.
] <propn-basis-iff>

To reiterate, you should internalize this as:
#align(center)[
  #math.underbrace([exactly one way], [basis]) =
  #math.underbrace([at least one way], [spanning]) +
  #math.underbrace([at most one way], [linearly independent])
]
#proof[of @propn-basis-iff][
  First, suppose that $bf(v)_1$, ..., $bf(v)_n$ form a basis of $V$.
  By definition, every vector in $V$ can be written as a linear combination of $bf(v)_1$, ..., $bf(v)_n$
  in exactly one way (hence in at least one way), so these vectors are spanning.
  Moreover, the zero vector $bf(0)$ already has the trivial representation
  $bf(0) = 0 dot bf(v)_1 + dots.c + 0 dot bf(v)_n$.
  Because $bf(0)$ has _only one_ representation, no nontrivial linear combination can equal $bf(0)$,
  so these vectors are linearly independent.

  Conversely, suppose that $bf(v)_1$, ..., $bf(v)_n$ are both spanning and linearly independent.
  Take a vector $bf(v)$ in $V$.
  Because these vectors are spanning, we can write $bf(v)$ as a linear combination in at least one way.
  To prove uniqueness, suppose that $bf(v)$ has two representations:
  $ bf(v) = a_1 bf(v)_1 + dots.c + a_n bf(v)_n = b_1 bf(v)_1 + dots.c + b_n bf(v)_n. $
  Subtracting the two expressions yields
  $ (a_1 - b_1) bf(v)_1 + dots.c + (a_n - b_n) bf(v)_n = bf(0). $
  Because $bf(v)_1$, ..., $bf(v)_n$ are linearly independent, every coefficient must vanish:
  $a_i - b_i = 0$, so $a_i = b_i$ for each index $i = 1, ..., n$.
  Therefore the representation of $bf(v)$ is unique, and $bf(v)_1$, ..., $bf(v)_n$ form a basis.
]

== The many possible bases of each vector space

For this discussion let's specialize to $RR^2$.
We know of course that $bf(e)_1 = vec(1,0)$ and $bf(e)_2 = vec(0,1)$ form a standard basis.
However, what I want to convince you now is that this choice
of standard basis is mostly _convenient_ but otherwise not special.
In fact, I claim that if I pull two random vectors in $RR^2$ out of a hat,
they're almost certainly going to form a basis.

So for this narrative, let's consider $bf(v)_1 := vec(1,2)$ and $bf(v)_2 := vec(3,4)$.
I want to convince you this is a basis.
Let's walk through this with some numbers first:

#exer[
  - Let's pick another random vector in $RR^2$ like $⟨67,420⟩$.
    Prove that there exists a unique pair of real numbers $(a,b)$ such that
    $ vec(67,420) = a vec(1,2) + b vec(3,4). $

  - Redo the previous part with $67$ and $420$ replaced by two variables $x$ and $y$.
    That is, given two real numbers $x$ and $y$, prove that
    there exists a unique pair of real numbers $(a,b)$ for that $(x,y)$ satisfying
    $ vec(x,y) = a vec(1,2) + b vec(3,4). $
    Conclude that $vec(1,2)$ and $vec(3,4)$ are a basis of $RR^2$.
] <exer-1234-67-420>

We could also replace $1$, $2$, $3$, $4$ with four variables,
to get a six-variable algebra calculation.
Although this exercise is starred, it requires only careful bookkeeping.
As long as you aren't afraid of six variables, there's no "trick" to it.
From start to finish, there is only thing you can do.
#exerstar[
  Let $a$, $b$, $c$, $d$ be real numbers.
  Prove that $vec(a,b)$ and $vec(c,d)$ form a basis of $RR^2$ if and only if
  $ a d - b c != 0. $
  Do so directly from the definition of basis, without quoting any results from later on.
] <exer-R2-abcd>

So in fact for $RR^2$ we know how to describe exactly what the possible bases are?
Unless... why did we only look at the case of two elements?

== Dimension <sec-dim>

Well, if you have common sense, you might have instinctively known this
without even realizing it.
There's no way a single vector could span $RR^2$,
and three vectors is too many: you'd never satisfy linear independence.
#exer[
  If you don't believe the previous sentence, try enough examples until you do.
]

The general phenomenon is true: *any two bases have the same number of elements*.
And we can already prove this, and more.

#thm[Steinitz exchange lemma][
  Let $V$ be a vector space. Suppose that

  - $bf(v)_1$, ..., $bf(v)_n$ is a spanning set;
  - $bf(w)_1$, ..., $bf(w)_m$ is a linearly independent set.

  Then $n >= m$.
] <thm-steinitz>

That means spanning sets are always at least as large as linearly independent sets.

#proof[
  The overall strategy is to start with the original spanning set of $n$ vectors,
  then do $m$ replacements.
  In the $j$th step, we replace one of the $bf(v)_i$ with a $bf(w)_j$
  while ensuring that the resulting $n$ vectors are still spanning.
  If we can do this $m$ times, we're guaranteed that $n >= m$,
  because every $bf(w)_j$ is replacing a different $bf(v)_i$.

  Here are the details.

  Let $A_0 = {bf(v)_1, ..., bf(v)_n}$ be the initial spanning set.
  Throw in $bf(w)_1$: by the spanning condition,
  $bf(w)_1 = c_1 bf(v)_1 + dots.c + c_n bf(v)_n$.
  There's some nonzero coefficient; let's suppose it's $c_n$.
  Thus $ bf(v)_n = 1/c_n bf(w)_1 - c_1/c_n bf(v)_1 - c_2/c_n bf(v)_2 - dots.c. $
  Thus $A_1 = {bf(v)_1, ..., bf(v)_(n-1), bf(w)_1}$ is spanning too, completing the first step.

  For the second step, we do the same thing again: throw in $bf(w)_2$,
  deleting some (other) $bf(v)_i$.
  This gives a new set $A_2$; we then repeat to get $A_3$, $A_4$, ..., $A_m$.
  The condition that the $bf(w)_j$ are linearly independent
  ensures that some $bf(v)_i$ coefficient must always not be zero.

  The total number of vectors in the set never changes,
  so $A_m$ is still a set of $n$ vectors.
  But it contains every $bf(w)_j$ now, all $m$ of them, so $n >= m$.
]

Here are some specific exercises/examples that can help you digest the above proof.
#example(title: [Watching the exchange lemma in action in $RR^3$])[
  Take $n = 3$ and $m = 2$ in $RR^3$, with the spanning set
  $ bf(v)_1 = vec(1, 0, 0), #h(1.5em) bf(v)_2 = vec(1, 1, 0), #h(1.5em) bf(v)_3 = vec(1, 1, 1) $
  and the linearly independent set
  $ bf(w)_1 = vec(2, 2, 2), #h(1.5em) bf(w)_2 = vec(5, 5, 2). $
  Start with $A_0 = {bf(v)_1, bf(v)_2, bf(v)_3}$.

  - *Step 1 (insert $bf(w)_1$):* Writing $bf(w)_1$ as a linear combination of the vectors in $A_0$ gives
    $ bf(w)_1 = 0 dot bf(v)_1 + 0 dot bf(v)_2 + 2 dot bf(v)_3. $
    The only nonzero coefficient sits on $bf(v)_3$, so we have no choice:
    we must evict $bf(v)_3$, obtaining $A_1 = {bf(v)_1, bf(v)_2, bf(w)_1}$.
    Because $bf(v)_3 = (1 slash 2) bf(w)_1$, every linear combination of the vectors in $A_0$ can still be built from $A_1$.

  - *Step 2 (insert $bf(w)_2$):* Writing $bf(w)_2$ as a linear combination of the vectors in $A_1$ gives
    $ bf(w)_2 = 0 dot bf(v)_1 + 3 dot bf(v)_2 + 1 dot bf(w)_1. $
    We are not allowed to evict $bf(w)_1$ (we must keep the vectors we have already inserted).
    Among the remaining original vectors $bf(v)_1$ and $bf(v)_2$, only $bf(v)_2$ has a nonzero coefficient,
    so we are forced to evict $bf(v)_2$.
    This swap produces the final spanning set $A_2 = {bf(v)_1, bf(w)_2, bf(w)_1}$,
    since $bf(v)_2 = (1 slash 3) bf(w)_2 - (1 slash 3) bf(w)_1$.
]

From this we can conclude:

#thm[Dimension theorem][
  Suppose $V$ is a vector space and $bf(v)_1$, ..., $bf(v)_n$ is some basis.
  Then any other basis has $n$ elements.
] <thm-dimension>
#proof[
  If $bf(w)_1$, ..., $bf(w)_m$ is another basis,
  then apply Steinitz exchange lemma twice
  (flipping the roles the second time around) to get both $m >= n$ and $n >= m$.
  It follows that $n = m$.
]

We can thus finally define "dimension".

#defn[
  Suppose $V$ is a vector space and $bf(v)_1$, ..., $bf(v)_n$ is some basis.
  Then the *dimension* of $V$, denoted $dim V$, is defined as $n$.
  (By @thm-dimension, this definition makes sense;
  it doesn't depend on which basis we choose.)
]

#tip[
  *The dimension of a vector space is the most important number associated to that vector space*.
  If you meet a new vector space, and you want to get to know it,
  the first thing you should ask for is its dimension.

  To draw an analogy, suppose your aunt or uncle walks up to you and asks
  if you'd be willing to help tutor your cousin in school math.
  The first question you might ask is, "what grade is the student in?",
  because tutoring a 5th grader versus a 11th grader is totally different.
  The dimension of a vector space should be treated with that same level of interest.
]

#rmk[We agree $0$-dimensional means only the zero vector][
  The case $dim V = 0$ can be confusing if you're too pedantic,
  so let's just agree on the following conventions:

  - We always require vector spaces $V$ to have at least one vector
    (denoted $bf(0)$), no matter what.
  - A space is zero-dimensional if and only if $bf(0)$ is the _only_ vector in $V$.
    You can draw $V$ as just a single dot if you like.
  - In that case the basis of $V$ is the empty set.
]

== The 50%-off proposition if you know the dimension

If you did @exer-R2-abcd, you had to work pretty hard to verify an intuitive fact.
However, now that we have the concept of dimension,
we can state some convenience propositions that make @exer-R2-abcd much easier.
For example, if you're trying to prove something is a basis,
and you already know the dimension of the space,
then @propn-50-off-basis lets you skip half of the work:
you only have to prove one of the two requirements in @propn-basis-iff.

#propn[50% off all bases if you know the dimension][
  Let $V$ be an $n$-dimensional vector space.

  - If $bf(v)_1$, ..., $bf(v)_n$ are spanning, they form a basis.
  - If $bf(v)_1$, ..., $bf(v)_n$ are linearly independent, they form a basis.
] <propn-50-off-basis>

#proof[of @propn-50-off-basis][
  Because $dim V = n$, the space $V$ has some basis $bf(u)_1$, ..., $bf(u)_n$,
  which is both spanning and linearly independent.

  - Suppose first that $bf(v)_1$, ..., $bf(v)_n$ span $V$.
    We must check that they are linearly independent.
    If there were a nontrivial linear relation $c_1 bf(v)_1 + dots.c + c_n bf(v)_n = bf(0)$,
    then some coefficient $c_k$ would be nonzero,
    allowing us to express $bf(v)_k$ as a linear combination of the other $n - 1$ vectors.
    Deleting $bf(v)_k$ would leave a spanning set of $n - 1$ vectors.
    Applying @thm-steinitz to this spanning set and the linearly independent set ${bf(u)_1, ..., bf(u)_n}$
    would give $n - 1 >= n$, which is impossible.
    Hence $bf(v)_1$, ..., $bf(v)_n$ are linearly independent, so by @propn-basis-iff they form a basis.

  - Suppose instead that $bf(v)_1$, ..., $bf(v)_n$ are linearly independent.
    We must check that they span $V$.
    If some vector $bf(w)$ in $V$ were not a linear combination of $bf(v)_1$, ..., $bf(v)_n$,
    then the larger set ${bf(v)_1, ..., bf(v)_n, bf(w)}$ would still be linearly independent:
    in a relation $c_1 bf(v)_1 + dots.c + c_n bf(v)_n + d bf(w) = bf(0)$,
    the scalar $d$ must be $0$ (otherwise we could solve for $bf(w)$ in terms of the $bf(v)_i$),
    and then $c_1 = dots.c = c_n = 0$ by linear independence of the $bf(v)_i$.
    Applying @thm-steinitz to this linearly independent set of $n + 1$ vectors
    and the spanning set ${bf(u)_1, ..., bf(u)_n}$ of $n$ vectors
    would give $n >= n + 1$, which is impossible.
    Hence $bf(v)_1$, ..., $bf(v)_n$ span $V$, so by @propn-basis-iff they form a basis.
]

This makes @exer-R2-abcd much easier.

#proof(supplement: [Solution to @exer-R2-abcd using @propn-50-off-basis])[
  Note that:

  - $RR^2$ is a $2$-dimensional vector space, because $vec(1,0)$ and $vec(0,1)$ form a basis.
  - Hence by @propn-50-off-basis, $vec(a,b)$ and $vec(c,d)$ are a basis if and only if
    they are linearly independent; the "spanning" condition comes for free now.
  - When would $vec(a,b)$ and $vec(c,d)$ _not_ be linearly independent?
    Well, a dependence is equivalent to saying there are constants $k_1$ and $k_2$,
    not both zero, such that
    $ k_1 vec(a,b) = k_2 vec(c,d). $
  - This is equivalent to $vec(a,b)$ and $vec(c,d)$ being multiples of each other.
  - $vec(a,b)$ and $vec(c,d)$ are multiples of each other if and only if
    we have a common ratio $a : c = b : d$.
    (We have to be a little careful here about division by zero.)
    This is equivalent to $a d - b c = 0$.

  Hence, the proof is complete.
]

Here's some practice with the plane $x+y+z=0$ from before:

#exer[
  Show that $⟨5, 3, -8⟩$ and $⟨2, -1, -1⟩$ form a basis of the plane
  $ V = {⟨x, y, z⟩ | x + y + z = 0 "and" x, y, z in RR}. $
]

== Recap

Here is the core vocabulary introduced in this chapter:

- A *vector space* $V$ is a set closed under vector addition and scaling by real numbers
  (for example, coordinate space $RR^n$, polynomial space $PP_n$, or the plane $x + y + z = 0$ in $RR^3$).
- A *basis* of $V$ is a finite set of vectors in $V$ such that every vector in $V$
  is a linear combination of them in _exactly one way_.
  Equivalently (@propn-basis-iff), the vectors are both *spanning* (at least one way)
  and *linearly independent* (at most one way).
- By the *Steinitz exchange lemma* (@thm-steinitz), every spanning set is at least as large as
  every linearly independent set.
  Consequently, by @thm-dimension, every basis of $V$ has the same size, which we call the *dimension* $dim V$.
- Once you know that $dim V = n$, the 50%-off proposition (@propn-50-off-basis) says that
  $n$ vectors in $V$ form a basis as soon as they are _either_ spanning _or_ linearly independent.

== Exercises

#exer[
  Recall $PP_2 = { a x^2 + b x + c | a,b,c in RR }$ is the vector space
  of real polynomials of degree at most $2$.
  Decide whether each of the following sets is a basis of $PP_2$ or not:

  - $1$, $-x$, and $10x^2$.
  - $1$, $x+1$, and $x^2+x+1$.
  - $6x+7$, $4x+20$, and $x^2+13x+37$.
  - $x^2 + 3$, $x + 1$, and $x^2 + 2x + 5$.
]

#exer[
  Show that the following four vectors form a basis of $RR^4$:
  $
    vec(1,0,0,0), #h(1em)
    vec(2,3,0,0), #h(1em)
    vec(4,5,6,0), #h(1em)
    vec(7,8,9,10).
  $
]

#exer[
  Recall $PP_n$ denotes the vector space of polynomials of degree at most $n$.
  Determine $dim PP_n$ as a function of $n$.
]

#exer[
  Define
  $ V = {⟨x_1, x_2, ..., x_(100)⟩ in RR^(100) | x_1 + x_2 + ... + x_(100) = 0}. $
  Show that $V$ forms a vector space, and calculate its dimension.
]

#exer[
  Let $V$ be a vector space
  and take $bf(v)_1, ..., bf(v)_n in V$.
  Prove that the following statements are equivalent:
  #set enum(numbering: "(a)")
  + The $bf(v)_i$ form a basis.
  + The $bf(v)_i$ are spanning, but no proper subset is spanning.
  + The $bf(v)_i$ are linearly independent, but adding any other
    element of $V$ makes them not linearly independent.
]

#exer[LADW 2.6][
  Suppose that $bf(v)_1$, $bf(v)_2$, and $bf(v)_3$ are three linearly independent vectors
  in a vector space $V$.
  Prove or disprove: $bf(v)_1+bf(v)_2$, $bf(v)_2+bf(v)_3$, and $bf(v)_3+bf(v)_1$
  must also be linearly independent.
]

#exerstar[Napkin 9C][
  Let's say a _magic square_ is a $3 times 3$ array of real numbers
  where the sum of all diagonals, columns, and rows is equal, such as
  $ mat(8, 1, 6; 3, 5, 7; 4, 9, 2). $
  Show that the set of magic squares forms a vector space
  (with addition and scaling done component-wise) and calculate its dimension.
]
