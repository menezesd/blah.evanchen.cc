#import "@local/evan:1.0.0":*

= Technicalities on vector spaces

There are two parts of the preceding chapter that I technically should elaborate on.

- One is how to define addition and scaling correctly,
  which I deferred in @sec-example-vspace.
  This is done in @sec-full-def-vspace.
- The other is about linear combinations of infinite sets (@sec-inf-lincomb).
  As a benefit, this unlocks infinite-dimensional vector spaces (@sec-inf-dim).

For typical undergraduates this material may be too confusing; skipping this chapter is OK if so.

== The official definition of vector space <sec-full-def-vspace>

One of the important philosophies I tried to drive home with this chapter
is that anything is a vector space as long as it satisfies the axioms
we listed in @sec-example-vspace.
But I told you that was a white lie, because I never explained how to add or scale.
It just happened that for all the examples we've encountered,
the addition or scaling was something you were already familiar with.
That will remain true for the rest of these notes,
but I may as well tell you the full truth if you want to know it.

Remember what I told you about wishlists in @sec-wishlist?
The punch line is that if you look at how a vector space is defined in an
abstract algebra textbook, they go one step further than us:
they _also_ use a wishlist-based definition of addition and scaling.
Here's the full definition:

#defn[Vector space axioms, actual official definition][
  A *vector space* is a set $V$ equipped with an addition $+$
  and a scaling by real numbers.

  Addition must accept two vectors in $V$ and output a vector in $V$.
  The addition is required to satisfy the following axioms:

  #set enum(numbering: "(i)")
  + $bf(v) + bf(w) = bf(w) + bf(v)$.
  + $(bf(u) + bf(v)) + bf(w) = bf(u) + (bf(v) + bf(w))$.
  + There is a zero vector $bf(0) in V$
    satisfying $bf(v) + bf(0) = bf(v)$ for every $bf(v)$.
  + Every $bf(v)$ has an additive inverse $- bf(v)$ with $bf(v) + (-bf(v)) = bf(0)$.

  Scaling must accept a real number plus a vector in $V$ and output a vector in $V$.
  The multiplication is required to satisfy the following axioms:

  #set enum(numbering: "(i)", start: 5)
  + $r_1 dot (r_2 dot bf(v)) = (r_1 r_2) dot bf(v)$.
  + $(r_1 + r_2) dot bf(v) = r_1 dot bf(v) + r_2 dot bf(v)$
    and $r dot (bf(v)_1 + bf(v)_2) = r dot bf(v)_1 + r dot bf(v)_2$.
  + $1 dot bf(v) = bf(v)$.
]

What this means is that if someone is telling you about a _specific_ vector space $V$,
and you want a full description, it's technically their job to tell you how to add and scale.

This level of abstraction will be overkill for us.
In this book, we won't have a need for any non-obvious addition operations:
we will only use the "obvious" ones.

=== Example: $RR^n$

Then when we move to define the specific vector space $RR^n$,
the addition and scaling operations are _defined_ as the obvious ones:
$ vec(x_1, dots.v, x_n) + vec(y_1, dots.v, y_n) :=
  vec(x_1 + y_1, dots.v, x_n + y_n)
  #h(2em) "and" #h(2em)
  c dot vec(x_1, dots.v, x_n) := vec(c x_1, dots.v, c x_n). $

Strictly speaking, to then officially certify $RR^n$ is a vector space,
I would then have to manually verify seven axioms (i)-(vii) above are true.
This is almost tautological; they follow from the corresponding axioms about real numbers.
For example, because addition of real numbers is commutative,
it follows directly (by looking at each component)
that adding two vectors in $RR^n$ is commutative too. And so on.

My sense is asking a student to verify these seven axioms for every vector space they encounter
would be more distracting than helpful for less experienced undergraduates.
(Indeed, the proofs are not too hard, but rather _too easy_:
the statements are so obvious it becomes confusing what there is to prove.)
That's why this book restricts attention to "obvious" addition and scaling operations,
where the truth of the axioms is taken for granted.

== $star.filled$ Linear combinations of infinite sets <sec-inf-lincomb>

Let's go back briefly to the definition of a linear combination.
There is an annoying technical point for infinite sets $S$ that we mention here,
though it won't come up that often.

In general, we don't ever allow sums with infinitely many terms in these notes.
(As mathematicians, we're generally scared of infinity,
because it makes definitions harder to think about.)
So if we have an infinite set $S$ of vectors,
we instead say that a linear combination of $S$ is a sum built out of _finitely_ many vectors in $S$.
Here's the official definition:

#defn[Linear combination][
  Let $S$ be a set of vectors (either finite or infinite) in a vector space $V$.
  A linear combination of $S$ is a sum of the form
  $ r_1 bf(v)_1 + dots.c + r_k bf(v)_k $
  where $k$ is a finite nonnegative integer,
  $r_1, ..., r_k in RR$ and $bf(v)_1, ..., bf(v)_k in S$.
]
The difference here is that we are only sampling $k$ of the vectors from $S$.

- When $S = {bf(v)_1, ..., bf(v)_n}$ was finite,
  this distinction was irrelevant because you could always just pick $k = n$.
  (If you have a vector you don't want to use, just set the coefficient to $0$.)
  So this definition is not any different from the one we saw in @sec-basis.

- However, if $S$ is infinite, the distinction now actually matters.
  The sum can never sample all the vectors in $S$;
  you are using just a finite subset at any moment.

Anyway, the good news is most of the time we are going to only work with finite sets $S$
when we take about things like linear combinations or choosing a basis.
Thus this distinction can usually be ignored.

== $star.filled$ Infinite-dimensional vector spaces <sec-inf-dim>

With the upgraded definition of "linear combination",
the definition of basis can be extended to infinite sets.
You can either use "every vector is a linear combination in exactly one way"
or "linearly independent and spanning".

However, with infinite-dimensional vector spaces,
many of the previous theorems we stated no longer apply.
Roughly speaking, if the theorem has "$n$" in its statement, it is not legal to just set $n = oo$ and pray.
For example, it's not even clear how one would interpret @propn-50-off-basis.
(In an infinite-dimensional vector space,
an infinite set can be linearly independent or spanning without being a basis.)
So the finiteness of the dimension is actually doing something substantial,
because it gives us results like @propn-50-off-basis that don't work otherwise.

== Exercises

#exer[
  Consider the vector space of all polynomials $RR[x]$.
  Show that ${1, x, x^2, x^3, ...}$ forms a basis of $RR[x]$.
]
#exer[
  Let $V$ denote the vector space of infinite sequences $(a_1, a_2, a_3, ...)$ of real numbers.
  (Addition and scaling are done componentwise.)
  Let $s_k$ denote the sequence where the $k$'th term is $1$ and the others are $0$, that is,
  $ s_1 &= (1,0,0,0,0,...) \
    s_2 &= (0,1,0,0,0,...) \
    s_3 &= (0,0,1,0,0,...) \
    &dots.v $
  Show that the $(s_k)$ are linearly independent but not spanning.
  Thus, in contrast to the example for $RR[x]$, the $s_i$ do _not_ form a basis.
]

#exer[An exotic vector space][
  Let $V = (0, oo)$ be the set of positive real numbers.
  Instead of ordinary addition and multiplication, define a new "addition" $plus.o$
  and "scaling" $dot.o$ on $V$ by
  $ x plus.o y := x y #h(2em) "and" #h(2em) c dot.o x := x^c $
  for all positive real numbers $x$ and $y$ and every real scalar $c$.

  #set enum(numbering: "(a)")
  + What is the "zero vector" of $V$, and what is the "additive inverse" of a vector $x$ in $V$?
  + Verify all seven axioms (i)--(vii) in @sec-full-def-vspace to prove that $V$ is a real vector space.
  + Determine $dim V$ and find a basis of $V$.
]
