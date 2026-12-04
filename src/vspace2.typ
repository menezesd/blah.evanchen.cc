#import "@local/evan:1.0.0":*

= Vector spaces over other fields

In most of these notes, we do linear algebra over $RR$.
However, it's possible to replace $RR$ with many other structures,
and we mention it briefly in this chapter.
Some instructors with more sanity points than me may decide to unilaterally omit this chapter.

== Vector spaces over $CC$

Let's recall our definition of a vector space.

#defn[*Real* vector space][
  A *real vector space* $V$ is any set obeying the following two requirements:

  - *Addition axiom*:
    If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - *Scaling axiom*:
    If $bf(v)$ is in $V$ and $c in RR$, then $c dot bf(v)$ is in $V$.
]

If we replace the word "real" with "complex" everywhere,
everything we did before carries over with no change.

#defn[*Complex* vector space][
  A *complex vector space* $V$ is any set obeying the following two requirements:

  - *Addition axiom*:
    If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - *Scaling axiom*:
    If $bf(v)$ is in $V$ and $c in CC$, then $c dot bf(v)$ is in $V$.
]

That's all. End of story.
Scroll through the last however many pages if you don't believe me.
Literally nothing changes if you replace "real" with "complex" and "$RR$" with "$CC$".

== Fields

So what else can we replace $RR$ and $CC$ with and still have vector spaces?
The general answer you'll get from a mathematician is this:

#defn[Fields, informal definition][
  A *field* $F$ is any structure which supports all four operations $+$/$-$/$times$/$div$,
  excluding division by zero.
  /* A field needs at least two elements:
    an "additive identity" denoted $0$ (where $a+0=0+a=a$ for any $a in F$),
    and a "multiplicative identity" denoted $1$
    (where $a dot 1 = 1 dot a = a$ for any $a in F$). */

  Then, an *$F$-vector space* is the analog of the real vector space with $RR$ replaced by $F$.
]

#example(title: [Examples and non-examples of fields])[
  - $RR$ and $CC$ are fields, of course.

  - $ZZ$, the set of integers, doesn't form a field.
    The issue is the lack of division: if you divide $1$ by $2$, you get the non-integer $1/2$.

    If you trace your finger through the proofs in the previous chapters
    trying to replace $RR$ with $ZZ$,
    you'll find places where the lack of division will break the proof of the theorem.
    For example, the proof of the Steinitz exchange lemma (@thm-steinitz) has fractions in it
    (the exchange step fails over $ZZ$),
    and results like @propn-50-off-basis and @thm-basis-completion are just false with $ZZ$ instead of $RR$.

  - However, $QQ$, the _rational numbers_, does form a field.
]

Like before, the formal definition is a list of axioms;
see #link("https://en.wikipedia.org/wiki/Field_(mathematics)")[Wikipedia] for more on that.
If you are a fan of Ed Sheeran, this definition is easy to remember
from the artwork of his math tour (if you're willing to ignore the $=$ sign,
which isn't an operation).

#figure(
  image("/media/ed-sheeran-math-tour.jpg", width: auto),
  caption: [The operations in the definition of a field. Adapted from Ed Sheeran's tour art.],
) <fig-ed-sheeran-math-tour>


#digression[
  Incidentally, this is another example of the wishlist philosophy starting to show its usefulness.
  When writing proofs of things like the Steinitz exchange lemma,
  rather than asking "what kind of numbers are we using" ---
  so having to keep track of $RR$ versus $CC$ versus $QQ$ ---
  we instead ask "what wishlist of things do we need from our field for our proofs"?
]

This book will only consider four kinds of fields as the base field of a vector space:

- $RR$, the real numbers, of course.
- $CC$, the complex numbers, as we mentioned in the last section.
- $QQ$, the rational numbers. Used only in @sec-norms and a few scattered optional exercises.
- $FF_2$, the integers modulo $2$. Used only in the optional @ch-lights-out.

== $star.filled$ Vector spaces over $QQ$

You can also replace the word "real"/"complex" with "rational", and it's OK.
However, the tradition is to say "$QQ$-vector space" rather than "rational vector space".
As before, this change works fine.
But the examples can feel quite different; these types of vector spaces come up in number theory.

A few scattered optional exercises, and @sec-norms, will use this.

== $star.filled$ Vector spaces over $FF_2$

Hopefully, you've seen $QQ$, $RR$, and $CC$ in your high school education.
But unless you went to a fairly good school or dabbled in computer science,
you might not have seen $FF_2$ before.
What kind of numbers are in $FF_2$?

Unlike $QQ$, $RR$, or $CC$, which are all infinite:
#idea[
  $FF_2$ has only two "numbers": they are `even` and `odd`,
  which we abbreviate as $0$ and $1$.
]
Since we're introducing a new kind of "number", I need to tell you how to add and multiply.
The rules are the ones you'd expect from grade school:
$
  mono("even") + mono("even") &= mono("even") & #h(1in) mono("even") dot mono("even") &= mono("even") \
  mono("even") + mono("odd") &= mono("odd") & #h(1in) mono("even") dot mono("odd") &= mono("even") \
  mono("odd") + mono("even")  &= mono("odd") & #h(1in) mono("odd") dot mono("even") &= mono("even") \
  mono("odd") + mono("odd")  &= mono("even") & #h(1in) mono("odd") dot mono("odd") &= mono("odd").
$
At this point, you might realize that writing `even` and `odd`
over and over gets annoying really fast, so let's use the abbreviation:
$
  0 + 0 &= 0 & #h(1in) 0 dot 0 &= 0 \
  0 + 1 &= 1 & #h(1in) 0 dot 1 &= 0 \
  1 + 0  &= 1 & #h(1in) 1 dot 0 &= 0 \
  1 + 1  &= 0 & #h(1in) 1 dot 1 &= 1.
$
This new number system is called "mod $2$" by mathematicians.
We're only thinking about remainders upon division by $2$ (that is, even and odd).
Hence, when doing addition this way, we have $1 + 1 = 0$.

To reiterate, $FF_2$ only has two numbers in it, $0$ and $1$, obeying the above rules.
We can then define an $FF_2$-vector space the same way as before;
we just need to be careful that addition and multiplication are always considered modulo $2$.

#example(title: [Example: $FF_2^3$])[
  There are $2^3=8$ possible ordered triples of even/odd:
  $ FF_2^3 = { ⟨0,0,0⟩, ⟨0,0,1⟩, ⟨0,1,0⟩, ⟨0,1,1⟩, ⟨1,0,0⟩, ⟨1,0,1⟩, ⟨1,1,0⟩, ⟨1,1,1⟩ }. $
  They form an $FF_2$-vector space,
  with addition and scaling being done component-wise, e.g.,
  $ ⟨0,1,0⟩ + ⟨0,1,1⟩ = ⟨0+0, 1+1, 0+1⟩ = ⟨0,0,1⟩. $
]

The nice thing about finite-dimensional $FF_2$-vector spaces is that they
actually have finitely many _vectors_ in them,
so we can actually write these more concretely.

#propn[
  Let $V$ be an $n$-dimensional $FF_2$-vector space.
  Then $V$ has $2^n$ vectors.
] <prop-2-to-the-dim>
#exer[
  Prove @prop-2-to-the-dim.
]

== Exercises

#exer[
  Let $V$ be an $n$-dimensional _complex_ vector space.
  Prove that $V$ can also be regarded as a real vector space, and that $dim V = 2n$.
]

#exer[
  We let $QQ(sqrt(2))$ denote the set of numbers of the form $a + b sqrt(2)$,
  where $a$ and $b$ can be any rational numbers.

  - Show that $QQ(sqrt(2))$ is a two-dimensional $QQ$-vector space.
  - Under the usual multiplication and division, is this a field?
]
