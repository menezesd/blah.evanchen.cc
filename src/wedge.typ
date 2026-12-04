#import "@local/evan:1.0.0":*

= Wedge products <ch-wedge>

To give you further practice with vector spaces that aren't $RR^n$ or thin variations thereof,
we'll define a new vector space in this chapter called $Lam^k V$.
The wedge product will really shine in @ch-dets,
when we use them to give a better definition of determinant than you learned in school.

== Defining $Lam^2 V$

#defn[$Lam^2 V$][
  We introduce a new symbol $bf(v) and bf(w)$
  which is called the *2-wedge product* of $bf(v)$ and $bf(w)$.
  Again following wishlist philosophy, we'll say what rules it obeys.

  / Distributive axiom:
      As you would expect for something with the name product,
      we agree that $(bf(v)_1 + bf(v)_2) and bf(w) = bf(v)_1 and bf(w) + bf(v)_2 and bf(w)$,
      and similarly for distributing on the right.

  / Scaling axiom:
    We allow *scaling by constants in either component*, meaning
    $(c dot bf(v)) and bf(w) = bf(v) and (c dot bf(w)) = c(bf(v) and bf(w))$.
    This way, the 2-wedges can be considered as a real vector space.

  / Anticommutative axiom:
    We decree that
    $ bf(v) and bf(w) = - bf(w) and bf(v). $
    In particular, by taking $bf(v) = bf(w)$ in the anticommutative axiom,
    it follows that $ bf(v) and bf(v) = 0. $

  Addition is commutative.
  These are the only allowed transformations:
  two expressions are equal if I can get from one to the other like this.
  The space of sums of 2-wedges is denoted $Lam^2 V$.
]
Other names include _bivector_ or _$2$-blade_, but we won't use these names.
It is customary to just write $0$ as shorthand for the zero vector of $Lam^2 V$,
rather than an abomination like $bf(0) and bf(0)$.

This will make a lot more sense if I show an example calculation.
#example(title: [Example:
    Simplifying $(bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2)$ in $Lam^2 RR^2$])[
  Let $V = RR^2$.
  Let's see how we can simplify
  $ (bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2) in Lam^2 V $
  by appealing to our axioms.
  If you learned the "FOIL" axiom in grade school, that will give you the right instinct:
  $ (bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2)
    &= bf(e)_1 and (3 bf(e)_1) + (2 bf(e)_2) and (3 bf(e)_1)
      + bf(e)_1 and (4 bf(e)_2) + (2 bf(e)_2) and (4 bf(e)_2) \
    &= 3 (bf(e)_1 and bf(e)_1) + 6 (bf(e)_2 and bf(e)_1)
      + 4 (bf(e)_1 and bf(e)_2) + 8 (bf(e)_2 and bf(e)_2) \
    &= 3 dot 0 - 6 bf(e)_1 and bf(e)_2 + 4 bf(e)_1 and bf(e)_2 + 8 dot 0 \
    &= -2 bf(e)_1 and bf(e)_2. $
  (You could also write $2 bf(e)_2 and bf(e)_1$ if you prefer, it makes no difference.
  To choose an arbitrary convention, let's just agree to put the smaller subscript first.)
]

#digression[
  In some advanced contexts, the wedge product is applied to something called a _form_.
  This allows the following joke whose punch line you can now understand:

  #quote[
    🎶 Old MacDonald had a form, $bf(e)_i and bf(e)_i = 0$. 🎵
  ]
]

#example(title: [Example: Simplifying
    $(bf(e)_1 + 2 bf(e)_2 + 3 bf(e)_3) and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3)$ in $Lam^2 RR^3$.])[
  Let $V = RR^3$.
  We can expand
  $ &#hide[=] (bf(e)_1 + 2 bf(e)_2 + 3 bf(e)_3) and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3) \
    &= bf(e)_1 and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3)
      + 2 bf(e)_2  and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3)
      + 3 bf(e)_3 and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3) \
    &= (5 bf(e)_1 and bf(e)_2 + 6 bf(e)_1 and bf(e)_3)
      + (8 bf(e)_2 and bf(e)_1 + 12 bf(e)_2 and bf(e)_3)
      + (12 bf(e)_3 and bf(e)_1 + 15 bf(e)_3 and bf(e)_2) \
    &= (5 - 8)(bf(e_1) and bf(e)_2) + (6 - 12)(bf(e_1) and bf(e)_3) + (12 - 15)(bf(e_2) and bf(e)_3) \
    &= -3 bf(e_1) and bf(e)_2 - 6 bf(e_1) and bf(e)_3 - 3 bf(e_2) and bf(e)_3.  $
]

You can try one yourself now:

#exer[
  In $Lam^2 RR^3$, show that
  $ (bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2 + 5 bf(e)_3)
    = - 2 bf(e)_1 and bf(e)_2 + 5 bf(e)_1 and bf(e)_3 + 10 bf(e)_2 and bf(e)_3. $
]

#rmk[Anticommutativity actually follows from $bf(v) and bf(v) = 0$][
  Actually, if you read a normal textbook, instead of the anticommutative axiom,
  they use $ bf(v) and bf(v) = 0 $ as the given instead.
  The reason this is enough is because you can _deduce_ the anticommutative axiom
  from three applications of this rule:
  $ 0 &= (bf(v) + bf(w)) and (bf(v) + bf(w)) \
      &= bf(v) and bf(v) + bf(v) and bf(w) + bf(w) and bf(v) + bf(w) and bf(w) \
      &= 0 + bf(v) and bf(w) + bf(w) and bf(v) + 0 $
  and so the anticommutative axiom follows.
]

== $Lam^2 V$ is $binom(n,2)$-dimensional with the expected basis

After getting your hands dirty with arithmetic in $Lam^2 RR^2$ and $Lam^2 RR^3$,
you can probably tell that:

- $Lam^2 RR^2$ seems to be one-dimensional, with basis $bf(e)_1 and bf(e)_2$
- $Lam^2 RR^3$ seems to be three-dimensional, with basis
  $bf(e)_1 and bf(e)_2$, $bf(e)_1 and bf(e)_3$, and $bf(e)_2 and bf(e)_3$.

Suppose we're now working in $Lam^2 RR^5$, and with a standard basis $bf(e)_1$ through $bf(e)_5$.
If you see where this is going, you might be able to tell this should be $10$-dimensional,
with basis given by
$ bf(e)_1 and bf(e)_2, #h(2em) bf(e)_1 and bf(e)_3, #h(2em) bf(e)_1 and bf(e)_4, #h(2em) bf(e)_1 and bf(e)_5,& \
  bf(e)_2 and bf(e)_3, #h(2em) bf(e)_2 and bf(e)_4, #h(2em) bf(e)_2 and bf(e)_5,& \
  bf(e)_3 and bf(e)_4, #h(2em) bf(e)_3 and bf(e)_5,& \
  bf(e)_4 and bf(e)_5.& $
There is a notation from combinatorics for this sort of counting:
we write $binom(5,2) = 10$,
because there are $10$ ways to pick two different numbers from ${1,2,3,4,5}$,
without regard to order.
More generally,

#defn[
  The notation $binom(n,k)$ denotes the number of ways to pick $k$ numbers from ${1,...,n}$.
]

The name for this notation is "binomial coefficient".
Here's some optional counting practice if you want it:

#exerstar[
  Show that $binom(n,2) = 1/2 n (n-1)$.
]

With this in place, we can now write the theorem you are expecting to see:

#thm[
  Let $V$ be an $n$-dimensional vector space,
  and choose any basis $bf(v)_1$, ..., $bf(v)_n$.
  Then the $binom(n,2)$ wedges of the form $ bf(v)_i and bf(v)_j, $ where $i < j$,
  form a basis of $Lam^2 V$.
  In particular, $ dim Lam^2 V = binom(n, 2). $
] <thm-2-wedge-basis>

We will not prove this theorem here, as this is actually the most difficult theorem
(by a long shot) in all of Phase I.
In fact, we will not be able to prove it until Phase V;
the proof is recorded in @ch-pfwedge.

#digression(title: [Digression: What is there to even prove in @thm-2-wedge-basis?])[
  The difficulty of @thm-2-wedge-basis might be surprising to you
  because it seems like it should be obvious that it's true from the examples.
  What's missing from the proof?

  It's indeed clear that $bf(v)_i and bf(v)_j$ are _spanning_,
  because we can expand using the axioms as we have done so.
  The problem is linear independence,
  because our definition of equality in $Lam^2 V$ is based on
  "can I get from one to another using the wedge product axioms?".

  To be concrete, consider even the expression $bf(e)_1 and bf(e)_2$ in $RR^2$.
  It's actually not even obvious that this is nonzero.
  The statement "$bf(e)_1 and bf(e)_2 != 0$" is actually saying that
  "there is no sequence of operations we can do, using the wedge product axioms,
  no matter how hard we try,
  that would somehow transform $bf(e)_1 and bf(e)_2$ into $0$".
]

== The wedge product $bf(v) and bf(w)$ interprets the area of a parallelogram formed by $bf(v)$ and $bf(w)$ <sec-2d-wedge-area>

Let $V = RR^2$, and let $bf(v) = a bf(e)_1 + b bf(e)_2$, $bf(w) = c bf(e)_1 + d bf(e)_2$.
We can simplify $bf(v) and bf(w)$ in $Lam^2 V$.
$
  bf(v) and bf(w) &= (a bf(e)_1 + b bf(e)_2) and (c bf(e)_1 + d bf(e)_2) \
  &= a c (bf(e)_1 and bf(e)_1) + b d (bf(e)_2 and bf(e)_2)
    + a d (bf(e)_1 and bf(e)_2) + b c (bf(e)_2 and bf(e)_1) \
  &= a d (bf(e)_1 and bf(e)_2) + b c (bf(e)_2 and bf(e)_1) \
  &= (a d - b c) (bf(e)_1 and bf(e)_2).
$

So what is $a d - b c$; how do we interpret it?
You might already recognize it:

- You might know that the area of the parallelogram
  formed by $bf(v)$ and $bf(w)$ is $a d - b c$.
- You might recognize it as the determinant of $mat(a, c; b, d)$.
  In fact, you might even know that the determinant
  is meant to interpret hypervolumes.

#figure(
  image("/figures/wedge-area.svg", width: auto),
  caption: [The wedge $bf(v) and bf(w)$ measures the signed area of a parallelogram.],
) <fig-wedge-area>

Here's what I will try to convince you this section:
#idea[
  The wedge product $bf(v) and bf(w)$ is meant to interpret
  the signed area of the parallelogram formed by $bf(v)$ and $bf(w)$.
  More precisely, the equation
  $ bf(v) and bf(w) = (a d - b c) (bf(e)_1 and bf(e)_2) $
  should be interpreted as saying the signed area of the parallelogram made by $bf(v)$ and $bf(w)$
  is $a d - b c$ times that of the unit square $bf(e)_1 and bf(e)_2$.
]
Here, by "signed" area, we have to adopt a convention.
We'll agree that when reading $bf(v) and bf(w)$,

- The area is considered positive if going from $bf(v)$ to $bf(w)$ goes counterclockwise;
- The area is considered negative if going from $bf(w)$ to $bf(v)$ goes clockwise.

So $bf(e)_1 and bf(e)_2$ really is the unit square with area considered as $+1$.

Now, how can I convince you?
What I propose is to *explain how each axiom in our wedge product
corresponds to a _property_ of area you already believe*.
If you agree with each of those,
then it follows that whatever number appears in front of $bf(e)_1 and bf(e)_2$
has to correspond to what you think of as the area of the parallelogram.#footnote[
  I say "what you think of" intentionally.
  The catch is that you probably never learned a formal definition of "area" in school geometry,
  even though you intuitively know how areas should behave.
  This is for good reason: defining area formally is actually quite technical.
  (What does it really mean to say a unit circle has area $pi$ but a unit square has area $1$?
  If you really want to know, check out "Formal Definition" under the
  #link("https://en.wikipedia.org/wiki/Area#Formal_definition")[Wikipedia article for "Area"].
  But this is a undergraduate linear algebra class
  and I don't want to turn it into measure theory class.)
]

=== Scaling axiom: corresponds to scaling the side of length

The axiom
$ (c dot bf(v)) and bf(w) = bf(v) and (c dot bf(w)) = c(bf(v) and bf(w)) $
is saying that if I scale either side of a parallelogram by a factor of $c$,
then the area scales by a factor of $c$ as well.
This is clearly true.

=== Anticommutative axiom: corresponds to sign convention

The anticommutativity $bf(v) and bf(w) = - bf(w) and bf(v)$
follows by noting that in our signed area convention,
switching the two vectors goes from counterclockwise to clockwise or vice-versa.

Alternatively, as we mentioned earlier in the chapter,
anticommutativity also follows from just $bf(v) and bf(v) = 0$,
which is the same as saying a degenerate parallelogram has no area.
This may be more convincing to you if you don't like anticommutativity.

=== Distributive axiom: corresponds to parallelogram addition

This is the hardest axiom to see, so we take this in a few steps.

#h4[The special case $bf(w) = bf(e)_1$]

To draw a simple special case for motivation,
let's first consider $bf(w) = bf(e)_1$.
What's the area of parallelogram formed by a general vector $bf(v)$
together with the unit vector $bf(e)_1$?
Because it's base times height, and our base is a unit vector along the
positive $x$-axis, that should just correspond to the $y$-coordinate of $bf(v)$.
This is shown in @fig-wedge-distrib0.

#figure(
  image("/figures/wedge-distrib0.svg", width: auto),
  caption: [The areas of the parallelograms here
    are just the $y$-coordinates of the corresponding vectors.
    The $y$-coordinates add, so the area of the blue regions
    sums to the green one.],
) <fig-wedge-distrib0>

Hence,
$ bf(v)_1 and bf(e)_1 + bf(v)_2 and bf(e)_1 = (bf(v)_1 + bf(v)_2) and bf(e)_1 $
is saying that the $y$-coordinate of $bf(v)_1$
plus the $y$-coordinate of $bf(v)_2$
should equal the $y$-coordinate of $bf(v)_1 + bf(v)_2$.
This is obviously true.

#h4[The general parallelogram picture]

The general case is the same idea, except we will want to
view altitudes to $bf(w)$ rather than to the $x$-axis.
Let's first see what the axiom says if we draw a general picture:
following @fig-wedge-distrib1,
we want the two shaded areas in the left figure sum to the one on the right.

#figure(
  image("/figures/wedge-distrib1.svg", width: auto),
  caption: [The blue regions and the green one have the same area.],
) <fig-wedge-distrib1>

Using the base times height argument, this time to $bf(w)$,
we get the same conclusion as in the earlier case.

Alternatively, one can be more geometric:
you can cut the little triangle in the bottom,
formed by $bf(0)$, $bf(v)_1$ and $bf(v)_1+bf(v)_2$, and slide it upwards.

#figure(
  image("/figures/wedge-slide.svg", width: auto),
  caption: [Cutting the bottom triangle formed by $bf(0)$, $bf(v)_1$, and $bf(v)_1 + bf(v)_2$
    and translating it upward by $bf(w)$ rearranges the two blue parallelograms
    into the green parallelogram.],
) <fig-wedge-slide>

#h4[Signed areas make all cases work out]
Truthfully, we probably want to think a bit about cases because of the signed areas.
For example, @fig-wedge-distrib2 shows another way to draw the picture.
Here, in the left half, the light blue area is considered positive,
and the dark blue area is considered negative.
(In contrast, @fig-wedge-distrib1 was chosen to have all positive areas.)
So they still sum up to the (positive) green area on the right, and we're okay.

#figure(
  image("/figures/wedge-distrib2.svg", width: auto),
  caption: [The blue regions on the left still sum to the green one,
    so long as we are accounting for _signed_ areas.],
) <fig-wedge-distrib2>

== $star.filled$ The cross product is $Lam^2 RR^3$ in disguise

You may have seen something before called the "cross product" in $RR^3$
(if not, just skip this section).
This was probably defined by something resembling the following rule:
$ bf(a) times bf(b) = vec(a_1, a_2, a_3) times vec(b_1, b_2, b_3)
  := vec(a_2 b_3 - a_3 b_2, a_3 b_1 - a_1 b_3, a_1 b_2 - a_2 b_1). $
This may have seemed like a weird definition when you first saw it.

But let's compare that with what happens if we take the wedge product
of the same two vectors in $RR^3$, in our notation:
$ bf(a) times bf(b) &= (a_1 bf(e)_1 + a_2 bf(e)_2 + a_3 bf(e)_3) and (b_1 bf(e)_1 + b_2 bf(e)_2 + b_3 bf(e)_3) \
  &= a_1 bf(e)_1 and (b_1 bf(e)_1 + b_2 bf(e)_2 + b_3 bf(e)_3)
    + a_2 bf(e)_2 and (b_1 bf(e)_1 + b_2 bf(e)_2 + b_3 bf(e)_3) \
  &#h(8em) + a_3 bf(e)_3 and (b_1 bf(e)_1 + b_2 bf(e)_2 + b_3 bf(e)_3) \
  &= a_1 b_2 bf(e)_1 and bf(e)_2 + a_1 b_3 bf(e)_1 and bf(e)_3
    + a_2 b_1 bf(e)_2 and bf(e)_1 + a_2 b_3 bf(e)_2 and bf(e)_3
    + a_3 b_1 bf(e)_3 and bf(e)_1 + a_3 b_2 bf(e)_3 and bf(e)_2 \
  &= (a_2 b_3 - a_3 b_2) bf(e)_2 and bf(e)_3
    + (a_1 b_2 - a_2 b_1) bf(e)_1 and bf(e)_2
    + (a_3 b_1 - a_1 b_3) bf(e)_3 and bf(e)_1. $

... huh. Look familiar?

To spell this out:

- The $bf(e)_1$ coefficient of $bf(a) times bf(b)$ is the $bf(e)_2 and bf(e)_3$ coefficient of $bf(a) and bf(b)$.
- The $bf(e)_2$ coefficient of $bf(a) times bf(b)$ is the $bf(e)_3 and bf(e)_1$ coefficient of $bf(a) and bf(b)$
  (note sign flip).
- The $bf(e)_3$ coefficient of $bf(a) times bf(b)$ is the $bf(e)_1 and bf(e)_2$ coefficient of $bf(a) and bf(b)$.

So the strange definition of $bf(a) times bf(b)$ you might have seen in past school classes
is actually just the wedge product with the $and$ symbols being suppressed,
by exploiting the fact that $binom(3,2)$ happens to also be $3$.

However, thinking via $Lam^2 RR^3$ instead has a few advantages over this cross product:

- The wedge product works in any vector space, whereas the cross product only works in $RR^3$.
- The wedge product does not intrinsically rely on the choice of basis.
- You don't need to think about the so-called "right-hand rule".
- It's philosophically better to think of $bf(a) and bf(b)$ as a different _kind_ of object,
  rather than trying to coerce $bf(a) and bf(b)$ back into a vector in $RR^3$,
  where it doesn't quite belong.
- As we will see momentarily, $bf(v)_1 and bf(v)_2 and bf(v)_3$ makes sense too,
  and in $Lam^3 RR^n$ it's associative.
  (The cross product is not associative.)
- When handwriting, $and$ only requires one stroke, but $times$ requires two strokes.
- It's classier. Think Winnie the Pooh in a tuxedo.

Consequently, I think the following meme (@fig-unmask-cross) is appropriate.

#figure(
  image("/media/unmask-cross.jpg", width: 60%),
  caption: [The wisdom of the Internet.],
) <fig-unmask-cross>

== Defining $Lam^k V$

There's actually nothing special about $Lam^2 V$.
We can just as easily define $Lam^k V$.

#defn[Wedge product $Lam^k V$][
  Let $V$ be a vector space and $k$ a positive integer.
  The space $Lam^k V$ is defined by sums of symbols of the form
  $ bf(v)_1 and bf(v)_2 and ... and bf(v)_k $
  subject to the following axioms:

  / Distributive axiom: As before, it's fully distributive.

  / Scaling axiom: As before, scaling in any vector is fine:
    $ c dot (bf(v)_1 and bf(v)_2 and ... and bf(v)_k)
      &= (c bf(v)_1) and bf(v)_2 and ... and bf(v)_k \
      &= bf(v)_1 and (c bf(v)_2) and ... and bf(v)_k \
      &= ... = bf(v)_1 and bf(v)_2 and ... and (c bf(v)_k). $

  / Anticommutative axiom: Switching _any_ two vectors negates the whole thing:
    $ ... and bf(v) and ... and bf(w) and ... =
      - (... and bf(w) and ... and bf(v) and ...). $
    In particular, any term with a repeated vector in it is $0$.
]

Let's do an example in $Lam^3 RR^3$.
#example(title: [An example calculation in $Lam^3 RR^3$])[
  Let's compute
  $ (3 bf(e)_1 + bf(e)_2 + 4 bf(e)_3) and
    (bf(e)_1 + 5 bf(e)_2 + 9 bf(e)_3) and
    (2 bf(e)_1 + 6 bf(e)_2 + 5 bf(e)_3). $
  If we tried to use brute force, we would end up with twenty-seven terms.
  However, the trick is to notice that most of these terms have a repeated $bf(e)_i$ in them.
  There are only six that do not:
  $
  3 bf(e)_1 and 5 bf(e)_2 and 5 bf(e)_3 &= 75 bf(e)_1 and bf(e)_2 and bf(e)_3 \
  3 bf(e)_1 and 9 bf(e)_3 and 6 bf(e)_2 &= 162 bf(e)_1 and bf(e)_3 and bf(e)_2 \
  bf(e)_2 and bf(e)_1 and 5 bf(e)_3 &= 5 bf(e)_2 and bf(e)_1 and bf(e)_3 \
  bf(e)_2 and 9 bf(e)_3 and 2 bf(e)_1 &= 18 bf(e)_2 and bf(e)_3 and bf(e)_1 \
  4 bf(e)_3 and bf(e)_1 and 6 bf(e)_2 &= 24 bf(e)_3 and bf(e)_1 and bf(e)_2 \
  4 bf(e)_3 and 5 bf(e)_2 and 2 bf(e)_1 &= 40 bf(e)_3 and bf(e)_2 and bf(e)_1
  $
  We can then use anticommutativity to sort each resulting number so that
  the indices are in increasing order.
  $
  75 bf(e)_1 and bf(e)_2 and bf(e)_3 &= 75 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(0 swaps needed)" \
  162 bf(e)_1 and bf(e)_3 and bf(e)_2 &= -162 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(1 swap needed)" \
  5 bf(e)_2 and bf(e)_1 and bf(e)_3 &= -5 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(1 swap needed)" \
  18 bf(e)_2 and bf(e)_3 and bf(e)_1 &= 18 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(2 swaps needed)" \
  24 bf(e)_3 and bf(e)_1 and bf(e)_2 &= 24 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(2 swaps needed)" \
  40 bf(e)_3 and bf(e)_2 and bf(e)_1 &= -40 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(1 swap needed)".
  $
  Adding up the six things gives
  $ (75 - 162 - 5 + 18 + 24 - 40) bf(e)_1 and bf(e)_2 and bf(e)_3 = -90 bf(e)_1 and bf(e)_2 and bf(e)_3. $
]

As you see, $Lam^3 RR^3$ is going to be one-dimensional; that is, $binom(3,3)=1$.
In analogy to earlier, @thm-2-wedge-basis is true with $2$ replaced by $k$.

#thm[
  If $V$ is an $n$-dimensional vector space with $bf(v)_1$, ..., $bf(v)_n$ being a basis,
  then $Lam^k V$ has a basis given by
  $ bf(v)_(i_1) and bf(v)_(i_2) and ... and bf(v)_(i_k) $
  across the $binom(n,k)$ choices of $i_1 < i_2 < ... < i_k$.
  In particular,
  $ dim Lam^k V = binom(n,k). $
] <thm-wedge-basis>

Again, we will have to defer the proof to @ch-pfwedge:
this is a difficult proof and requires ideas we haven't introduced yet.

== $star.filled$ Hypervolumes

We showed pretty carefully in @sec-2d-wedge-area
that $bf(v)_1 and bf(v)_2$ corresponds to a parallelogram area,
albeit stopping short of real proofs because we didn't want to rigorously define the word "area".
We mention briefly, just for motivation, that the same thing works for any $k > 2$.

For example, take $k=3$.
This time, the right way to think about
from our earlier example is this:
#idea[
  The equation
  $ bf(v)_1 and bf(v)_2 and bf(v)_3 = -90 bf(e)_1 and bf(e)_2 and bf(e)_3 $
  should be thought of saying
  the _parallelepiped_ made by $bf(v)_1 and bf(v)_2 and bf(v)_3$ has _signed volume_
  equal to $-90$ times that of the unit cube $bf(e)_1 and bf(e)_2 and bf(e)_3$.
]

To elaborate on the two italicized words:

- A _parallelepiped_#footnote[god this is impossible to spell]
  formed by three vectors is the solid figure shown in @fig-wedge-parallelepiped.
- For _signed volume_, the so-called "right-hand rule"
  is used to choose plus versus minus.
  You can look up the right-hand rule if you want,
  but we won't elaborate on this further since it won't be relevant to us.

#figure(
  image("/figures/wedge-parallelepiped.svg", width: auto),
  caption: [The parallelepiped spanned by three vectors $bf(v)_1$, $bf(v)_2$, and $bf(v)_3$ in $RR^3$.],
) <fig-wedge-parallelepiped>

In principle it would be possible to write a full analogy to
@sec-2d-wedge-area for $k = 3$ as well.
However, we won't do so in this book; that's too much 3D geometry.
We're only using this volume stuff to help motivate these definitions, after all.

For $k >= 4$, one replaces "area"/"volume" with "hypervolume"
and "parallelogram"/"parallelepiped" with "parallelotope".
I'm not even going to bother trying to draw 4D figures on 2D paper.

== Linear independence via the wedge product

One nice theoretical perk of the wedge product is that
it actually lets us interpret linear independence in the following way.

#thm[
  Let $bf(v)_1$, ..., $bf(v)_k$ be vectors in an $n$-dimensional vector space $V$.
  The vectors are linearly independent if and only if in $Lam^k V$ we have
  $ bf(v)_1 and bf(v)_2 and ... and bf(v)_k != 0. $
] <thm-wedge-lin-indp>

I want to stress that this is _not_ always a practical computational result.
But it's good to know conceptually this is true.

#proof[
  First, suppose that the vectors were dependent, meaning that
  $ c_1 bf(v)_1 + c_2 bf(v)_2 + ... + c_k bf(v)_k = bf(0) $
  for some $c_i$, not all zero.
  In the case $c_1 != 0$, this means that
  $ bf(v)_1 = r_2 bf(v)_2 + r_3 bf(v)_3 + ... + r_k bf(v)_k $
  where $r_2 = -c_2/c_1$, $r_3 = -c_3/c_1$, ..., $r_k = -c_k/c_1$.
  In that case,
  $ (r_2 bf(v)_2 + ... + r_k bf(v)_k) and bf(v)_2 and ... and bf(v)_k $
  is clearly $0$, because one can expand into $k-1$ wedges each with a repeated term.
  This solves the case $c_1 != 0$, and all the other cases are done in exactly the same way.

  Conversely, suppose the vectors are linearly independent.
  Then we can extend $bf(v)_1$, ..., $bf(v)_k$ to a full basis of $V$
  for some choice of $n-k$ other vectors by @thm-basis-completion.
  Then $Lam^k V$ has an correct $binom(n,k)$-dimensional basis
  which includes $bf(v)_1 and ... and bf(v)_k$ as one of the basis elements,
  so in particular it cannot be zero.
]

#example[
  In $RR^3$, consider the following three vectors:
  $ bf(v)_1 = vec(1,2,3), #h(2em)
    bf(v)_2 = vec(4,5,6), #h(2em)
    bf(v)_3 = vec(7,8,9). $
  Because $bf(v)_2$ is actually just the average of $bf(v)_1$ and $bf(v)_3$,
  these vectors are linearly dependent.
  Thus, if we compute the wedge product of these three vectors,
  @thm-wedge-lin-indp predicts it will equal $0$.

  Let's grind that calculation out and see.
  We need to evaluate
  $ (bf(e)_1 + 2 bf(e)_2 + 3 bf(e)_3)
    and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3)
    and (7 bf(e)_1 + 8 bf(e)_2 + 9 bf(e)_3) $
  and this is the same procedure we've seen several times already:
  $ bf(e)_1 and 5 bf(e)_2 and 9 bf(e)_3 &= 45 bf(e)_1 and bf(e)_2 and bf(e)_3
      &= 45 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(0 swaps needed)" \
    bf(e)_1 and 6 bf(e)_3 and 8 bf(e)_2 &= 48 bf(e)_1 and bf(e)_3 and bf(e)_2
      &= -48 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(1 swap needed)" \
    2 bf(e)_2 and 4 bf(e)_1 and 9 bf(e)_3 &= 72 bf(e)_2 and bf(e)_1 and bf(e)_3
      &= -72 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(1 swap needed)" \
    2 bf(e)_2 and 6 bf(e)_3 and 7 bf(e)_1 &= 84 bf(e)_2 and bf(e)_3 and bf(e)_1
      &= 84 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(2 swaps needed)" \
    3 bf(e)_3 and 4 bf(e)_1 and 8 bf(e)_2 &= 96 bf(e)_3 and bf(e)_1 and bf(e)_2
      &= 96 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(2 swaps needed)" \
    3 bf(e)_3 and 5 bf(e)_2 and 7 bf(e)_1 &= 105 bf(e)_3 and bf(e)_2 and bf(e)_1
      &= -105 bf(e)_1 and bf(e)_2 and bf(e)_3 & #h(2em) & "(1 swap needed)". $
  Adding up the six things gives
  $ (45 - 48 - 72 + 84 + 96 - 105) bf(e)_1 and bf(e)_2 and bf(e)_3 = 0 $
  as predicted.
]

The previous example might feel stupid because we already know "by eye"
that the three vectors were dependent,
because one of the vectors was literally the average of the other two.
However, linear dependencies might not always be so obvious.
#exer[
  Use @thm-wedge-lin-indp to show that
  $vec(1,3,4)$, $vec(10,1,11)$, $vec(-9,10,1)$
  are linearly dependent.
]
Here, the random choice of numbers makes it hard to see there is a dependence.
In fact, the dependence is given by
$ 109 vec(1,3,4) - 37 vec(10,1,11) - 29 vec(-9,10,1) = bf(0) $
and you probably cannot guess these coefficients just by looking.
So @thm-wedge-lin-indp is doing some real work here.

#remark[
  The following geometric viewpoint may help with internalizing @thm-wedge-lin-indp.
  Let's take $k=3$ and $V = RR^3$ for concreteness;
  then consider the following chain of logic:

  $ &#h(2em) bf(v)_1, bf(v)_2, bf(v)_3 "are linearly dependent" \
  & <==> op("Span")(bf(v)_1, bf(v)_2, bf(v)_3) "is contained in a 2D plane" \
  &<==> "The parallelepiped formed by" bf(v)_1, bf(v)_2, bf(v)_3 "is degenerate" \
  &<==> "The parallelepiped formed by" bf(v)_1, bf(v)_2, bf(v)_3 "has volume" 0 \
  &<==> bf(v)_1 and bf(v)_2 and bf(v)_3 = 0. $

  This gives the idea of a geometric proof to @thm-wedge-lin-indp,
  although to make it a full proof one would have to more carefully define "volume".
  But it could be made to work, and could be generalized to any $k$.
]

== Exercises

In all these exercises, you should assume @thm-wedge-basis.

#exer[
  Find the unique real number $a$ such that the four points
  $(1,0,0)$, $(0,2,0)$, $(0,0,3)$ and $(4,0,a)$ all lie on the same plane in $RR^3$.
]

#exerstar[
  For a field trip, $n$ kindergarteners sit in on a college lecture, each holding a name tag.
  To stay awake, they entertain themselves by swapping name tags:
  every minute, one pair of kindergarteners makes a swap.
  Suppose the lecture is 75 minutes long (meaning exactly 75 swaps occur).
  Prove that when the lecture ends, at least one child does not have their own name tag.
]
