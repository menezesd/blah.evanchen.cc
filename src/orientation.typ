#import "@local/evan:1.0.0":*

= Orientation <ch-orientation>

There are two things that I'd like every student to know
before diving into the actual math.

- @sec-instincts: Most of basic linear algebra is about making "common sense" precise.
- @sec-wishlist: About wishlist-based definitions.

In @sec-roadmap we give a high-level roadmap,
and in @sec-notation we mention some conventions used in this book.

== Develop instincts, then use them <sec-instincts>

My favorite quote from the preface of a math textbook
comes from #link("https://arxiv.org/abs/1612.09375")[Tom Leinster's _Basic Category Theory_],
which is a branch of math you might see later.
Here's the quote (emphasis mine):
#quote[
  As for the exercises, I join every other textbook author in exhorting you to do them;
  but there is a further important point.
  In subjects such as number theory and combinatorics,
  some questions are simple to state but extremely hard to answer.
  *Basic category theory is not like that.
  To understand the question is very nearly to know the answer.*
  In most of the exercises, there is only one possible way to proceed.
  So, if you are stuck on an exercise, a likely remedy is to go back through each term
  in the question and make sure that you understand it _in full_.
  Take your time. Understanding, rather than problem solving,
  is the main challenge of learning category theory.
]

The first thing to know about linear algebra is that the same kind of advice applies for us:
#idea[
  Basic linear algebra works a lot like Leinster's quote.
  *Understanding, rather than problem solving, is the main challenge*.
]

To elaborate on this, in linear algebra, the following heuristics often help:

1. *Theorem statements will often "seem" true*.
   That is, if you have done enough concrete examples,
   the theorem will often be describing something you instinctively know,
   even if you cannot immediately articulate why.

2. *The proofs will generally not require any "trick"*, or idea coming from thin air.
   Rather, the proofs are generally carried out by
   _carefully unwinding definitions_ and _translating intuition into formal language_.
   Good bookkeeping will be much more important than ingenuity.

This is not true for a lot of other places in undergraduate math.
(For example, I would say it's not true for multivariable calculus, or real analysis,
or number theory, or combinatorics.)

To make this concrete, let's give an example that is familiar to you: systems of linear equations.
Consider the following three systems of equations,
where the numbers have been chosen randomly#footnote[Just kidding they're actually the digits of $pi$.].

#table(
  columns: (auto, auto, auto),
  align: center,
  stroke: none,
  table.header([*System 1*], [*System 2*], [*System 3*]),
  [
    $
      31 a + 41 b + 59 c &= 26 \
      53 a + 58 b + 97 c &= 93
    $
  ],
  [
    $
      23 p + 84 q + 62 r &= 64 \
      33 p + 83 q + 27 r &= 95 \
      2 p + 88 q + 41 r &= 97
    $
  ],
  [
    $
      16 x + 93 y + 99 z &= 37 \
      51 x + 5 y + 82 z &= 9 \
      74 x + 94 y + 45 z &= 92 \
      30 x + 78 y + 16 z &= 40
    $
  ]
)

If you follow what you learned in high school algebra
(or just ask a computer) it can tell you the answers.
However, even before reaching for paper and pencil,
you may already know what you _expect_ to happen:

1. There are more variables than equations, so _very likely_ there will be infinitely many solutions.
2. The number of variables matches the number of equations, so _very likely_ there will be exactly one solution.
3. There are fewer variables than equations, so _very likely_ there will be no solutions at all.

At the moment, you probably don't have a way to say exactly what "very likely" means,
or exactly why you already have these suspicions.
But you may find that some "common sense" has already taken hold in your head:
there _must_ be _some_ relation between the number of equations and the number of unknowns.
We can thus summarize this section by saying:

#goal[
  One major goal of basic linear algebra is to *make this "common sense" precise*.
]

Linear algebra will give you a linguistic framework which will allow you to describe
what you often already unconsciously know.#footnote[Linguistics
  provides another example of a situation where your brain
  instinctively knows things that you haven't consciously realized.
  Here are two examples that would make sense to native English speakers:

  - Suppose you want to insert the expletive "fucking" into "Massachusetts".
    Even though I'm sure your parents or teachers never taught you how to do this,
    you still know the correct insertion is "Massa-fucking-chusetts",
    rather than, say, "Ma-fucking-ssachusetts" or "Massachu-fucking-setts".
    (This example is taken from MIT's _Introduction to Linguistics_ course, 24.900.)

  - Another example from #url("https://zompist.com/kitlong.html") on phonetic restrictions:
    "Every language has a series of constraints on what possible words can occur in the language.
    For instance, as an English speaker you know somehow that _blick_ and _drass_ are possible words,
    though they don't happen to exist, but _vlim_ and _mtar_ couldn't possibly be English."
    This is despite the fact you were never taught what the English constraints are.
]
It does this by giving you a toolbox of new vocabulary and theorem statements
that pin these instincts into place.
For example, you will soon be able to replace the words "very likely"
with "has full rank" (@sec-rank), or reason in terms of dimensions (@sec-dim).
But even though your instructor may ask you to prove things,
or apply vocabulary that is new to you, *you must never lose sight of common sense*.
Develop instincts, then use them.

== Wishlist-based definitions <sec-wishlist>

In high school, you often saw concrete definitions of the shape "[new term] *is* [this thing]".
For example,

- A polynomial *is* a sum of the form $sum c_k x^k$,
- The derivative $f'(x)$ *is* the value of $lim_(h -> 0) (f(x+h)-f(x)) / h$

... and so on.

As you progress further in mathematics,
*you will increasingly often replace "is" with "satisfying"*.
Rather than concrete definitions like in high school,
your professors will instead tell you a wishlist of properties,
and any object that passes the wishlist is covered by the definition.#footnote[If
  you've written code before,
  one possible analogy is "mathematical #link("https://en.wikipedia.org/wiki/API")[API]".
  For example, suppose I run an online school,
  and I'm using #link("https://docs.stripe.com/api")[Stripe API] to handle credit card payments.
  Stripe's documentation makes me some promises like,
  when I call `redirectToCheckout` in this way, this will happen.
  Importantly, I never know nor care how Stripe's server is written.
  I only care about the promises made by the documentation;
  the exact details of Stripe's inner workings become irrelevant.]

For example, in just a moment (@sec-example-vspace),
we're going to write the following:
#quote[
  A vector space $V$ is defined as any collection of objects (called "vectors") obeying two axioms:
  - Addition axiom: If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - Scaling axiom: If $bf(v)$ is in $V$ and $c$ is a real number, then $c dot bf(v)$ is in $V$.
]

This is the first of many wishlist-based definitions you'll see.
Rather than say, "a vector space *is* [specific concrete object]",
we instead said "a vector space is *anything which satisfies* [two axioms]".
In other words, we come up with a wishlist of the _properties_ that we can use,
without telling you necessarily how the object is built.
Then, when we prove a theorem about our vector space,
it will automatically apply in every situation where our axioms are satisfied.
The wishlist approach allows us to cover more ground
than if we were confined to only predefined vector spaces like $RR^n$.

This isn't the approach many other undergraduate textbooks take.
A lot of them think of a vector space as just $RR^n$, or at best subspaces of $RR^n$,
and mention the idea of a general vector space as a small aside.
We won't do so; our vector spaces will be abstract from the beginning.

== A roadmap of this book <sec-roadmap>

This book is divided into five phases.

- Phase I and II introduces the concept of a _vector space_ and a _linear map_, respectively.
  The highlights of each part are showing:

  - What a basis of a vector space is, leading us to the concept of dimension.
  - How every linear map can be _encoded_ as a matrix,
    and concepts like matrix multiplication and determinant fall out naturally.

  One intentional gamble in this book is *our treatment of spaces and maps
  as the primary protagonists; matrices are demoted to supporting characters*.
  This is vastly different from most other undergraduate texts,
  where everything is about matrices from beginning to end.

  This level of abstraction may be more difficult at the outset.
  But these notes are intended for future math majors, so I make no apology.
  And there is a reason for paying this initial down payment!
  For example, we are able to define the determinant much earlier than other textbooks,
  by means of the wedge product.
  From our definition, the formula for a determinant,
  and properties like $det(S T) = det(S) det(T)$, will appear for free.

- In Phase III, we study systems of linear equations.
  The theory is basis-free, but once you pick bases to work in coordinates,
  Gaussian elimination and echelon form give concrete algorithms for computing the abstract concepts of Phase II
  (kernels, images, rank, and inverses) by hand.

- In Phase IV, we study _eigenvalues_, _eigenvectors_, and the _Jordan canonical form_.
  The guiding question is how to pick a clever basis for a single vector space
  so that the matrix of a linear map from that space to itself is as close to diagonal as possible.

- In Phase V, we finally introduce the dot product.
  The dot product usually happens earlier in other treatments (as early as Lesson 1),
  but we made the intentional decision to postpone the dot product as much as possible,
  to showcase how much we're able to do with just ordinary vector spaces first.

== Conventions used in this book <sec-notation>

=== Variable names

For variable names:

- Vectors will always be denoted by lowercase bold letters.
  Examples: $bf(v)$ or $bf(w)_3$.
- Linear maps and matrices will always be denoted by uppercase Roman letters.
  Examples: $A$, $M$, $T$.
- Vector spaces and sets are also denoted by uppercase Roman letters, like $V$.
- Real numbers are denoted by lowercase Roman or Greek letters.
  Examples: $c$, $n$, $r$, or $lambda$.

=== Notations

The sets $RR$, $QQ$, $CC$ denotes the set of real numbers, rational numbers, and complex numbers.

The symbol $:=$, borrowed from computer science, means "is defined as".

When we discuss $RR^n$, we always consider the elements as _column_ vectors;
the notation $ vec(x_1, dots.v, x_n) $ is most accurate.
However, this uses up a lot of space, so we also permit the shorter version
$ ⟨x_1, ..., x_n⟩ := vec(x_1, dots.v, x_n) $
(note the use of angle brackets).

The vectors $bf(e)_1$, $bf(e)_2$, ..., $bf(e)_n$ always specifically refer to the
standard basis vectors for $RR^n$:
$
  bf(e)_1 := vec(1,0,dots.v,0), #h(1em)
  bf(e)_2 := vec(0,1,dots.v,0), #h(1em)
  ..., #h(1em)
  bf(e)_n := vec(0,0,dots.v,1).
$

For the zero vector, we use the notation $bf(0)$.

=== Set theory notation

We write $x in S$ to mean "$x$ is an element of the set $S$" (read aloud as "$x$ is in $S$"),
and $x in.not S$ to mean "$x$ is not in $S$".
For example, $3 in RR$ and $⟨1, 2⟩ in RR^2$, while $sqrt(-1) in.not RR$.
For sets $A$ and $B$, we also write $A subset.eq B$ to mean that every element of $A$ is in $B$ (that is, $A$ is a subset of $B$).

To describe a set by giving a rule rather than by listing all its elements, we use *set-builder notation*,
which takes the form
$ { "expression" | "condition" }. $
Read the vertical bar $|$ as "such that".
For example, the plane of real triples summing to zero is written
$ { ⟨x, y, z⟩ in RR^3 | x + y + z = 0 }, $
meaning "the set of all vectors $⟨x, y, z⟩$ in $RR^3$ such that $x + y + z = 0$".
Similarly, ${ 2k | k in ZZ }$ denotes the set of all even integers.

=== Polynomials

The notation $PP_n$ refers to the set of single-variable real polynomials in $x$ of degree at most $n$.
For example, $ PP_2 := { a x^2 + b x + c | a,b,c in RR } $
refers to the set of polynomials which are at most degree $2$.
This notation is slightly non-standard, but we will use it a lot.

If we need to refer to the space of _all_ polynomials,
with no constraints on the degree, we instead write $RR[x]$.
You could think of this as $PP_oo$ if you wanted, but $RR[x]$ is the more common notation.
