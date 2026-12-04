#import "@local/evan:1.0.0":*

= Matrices <ch-matrix>

Linear maps generally have a lot of information in them.
It's customary to use a *matrix*, an array of numbers, to encode a linear map.
This chapter describes how to do so.

For concreteness, we first do the case of maps from $RR^n$ to $RR^m$.
The general case is similar and covered later.

== Matrix encoding for $RR^n -> RR^m$

A _matrix_ is a way of _encoding_ the _outputs_ of $T$ as follows:

#defn[Matrix encoding for $T : RR^n -> RR^m$][
  Suppose we have a linear map $T : RR^n -> RR^m$.
  The matrix encoding for $T$ is the array obtained
  by *writing the outputs* $T(bf(e)_1)$, ..., $T(bf(e)_n)$ as a list of *column vectors*.
  That is:

  1. Compute $T(bf(e)_1)$ through $T(bf(e)_n)$ and write them as column vectors.
  2. Glue them together to get an $m times n$ array of numbers, which we call a "matrix".
]

#rmk[
  Whenever we say "$m times n$ matrix", the understanding is $m$ rows and $n$ columns.
]

For example, if you had $T : RR^2 -> RR^2$ with
$ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4)
  <==> T " encoded as " mat(1,2;3,4). $
For brevity, we will usually just write $T = mat(1,2;3,4)$, it's shorter,
even though it's slightly an abuse of notation.

#example(title: [Example: Projection onto $x$-axis])[
  Let $T : RR^2 -> RR^2$ be projection onto the $x$-axis.
  Since $ T(vec(1,0)) = vec(1,0) #h(2em) T(vec(0,1)) = vec(0,0) $
  the corresponding matrix is $ T = mat(1,0;0,0). $
]

#example(title: [Example: Reflection around $y=x$])[
  Let $T : RR^2 -> RR^2$ be reflection around the line $y = x$.
  Since $ T(vec(1,0)) = vec(0,1) #h(2em) T(vec(0,1)) = vec(1,0) $
  we can glue these to get $ T = mat(0,1;1,0). $
]

#example(title: [Example: Rotation matrix by $30 degree$])[
  Let $T : RR^2 -> RR^2$ be counterclockwise rotation around the origin by $30 degree$,
  as in @fig-rotate-30.
  By looking at the unit circle, we see that
  $ T(bf(e)_1) = vec(cos 30 degree, sin 30 degree) = vec(sqrt(3) slash 2, 1 slash 2). $
  The vector $bf(e)_2$ is $90 degree$ further along, so
  $ T(bf(e)_2) = vec(cos 120 degree, sin 120 degree) = vec(-1 slash 2, sqrt(3) slash 2). $
  Glue these together and output $T$ as the matrix
  $ T = mat(sqrt(3)/2, -1/2; 1/2, sqrt(3)/2). $
]
#figure(
  image("/figures/matrix-rot.svg", width: auto),
  caption: [Rotation by $30$ degrees.],
) <fig-rotate-30>

#example(title: [Example: Rotation matrix by $theta$])[
  More generally, if we replace $30 degree$ by any angle $theta$, we have
  $ T = mat(cos theta, cos(theta+90 degree); sin theta, sin(theta+90 degree)). $
  So this is the matrix that corresponds to rotation.
  However, in the literature you will often see this rewritten as
  $ T = mat(cos theta, -sin theta; sin theta, cos theta) $
  to get rid of the $+90 degree$ offsets.
  That's fine, but I think it kind of hides where the formula for rotation matrix comes from, personally.
]

#example(title: [Example: The identity matrix deserves its name])[
  Let $id_3 : RR^3 -> RR^3$ denote the 3D identity function, meaning $id_3(bf(v)) = bf(v)$.
  To encode it, we look at its values at $bf(e)_1$, $bf(e)_2$, $bf(e)_3$:
  $
    id_3(bf(e)_1) = bf(e)_1 = vec(1,0,0),
    #h(1em)
    id_3(bf(e)_2) = bf(e)_2 = vec(0,1,0),
    #h(1em)
    id_3(bf(e)_3) = bf(e)_3 = vec(0,0,1).
  $
  We encode it as a matrix by writing the columns side by side, getting what you expect:
  $ id_3 = mat(1,0,0;0,1,0;0,0,1). $
  This gives a more natural reason why the identity matrix
  is the one with $1$'s on the diagonal and $0$'s elsewhere
  (compared to the "well try multiplying by it" you learned in high school).
]

== Shorthand for $T(bf(v))$: multiplying a matrix by a vector

Let's go back to @qn-1234-50-70 again, where we computed:
$ T(bf(e)_1) = vec(1,3) " and " T(bf(e)_2) = vec(2,4)
  ==>  T( vec(50,70) ) = vec(190, 430). $
Again, in general, once we know the value of $T$ on any basis,
we can compute the value of $T$ on any other vector, like $vec(50,70)$ or anything else.
Now, we just learned that $T$ can be encoded as a matrix:
$ T = mat(1,2;3,4). $
We thus compress the notation even further now to hide the letters and parentheses.
This is done by writing the vector directly after the array of numbers, like this:
$ mat(1,2;3,4) vec(50,70) := vec(1 dot 50 + 2 dot 70, 3 dot 50 + 4 dot 70) = vec(190, 430). $
To reiterate this formally:

#defn[The shorthand $M bf(v)$][
  Suppose $T : RR^n -> RR^m$ is a linear map which has been encoded as an $m times n$ matrix $M$,
  and $bf(v)$ is a column vector in $RR^n$.
  Then $M bf(v)$ is shorthand for the output vector $T(bf(v))$, i.e.,
  the result of applying the map $T$ to the vector $bf(v)$.
]

Let's make this concrete by looking at the full notation and the new shorthand for it.

#table(
  columns: (70%, 30%),
  align: left,
  table.header([Full notation], [New shorthand]),
  [
    Let $T : RR^3 -> RR^2$ be defined by
    $ T(bf(e)_1) = vec(1,4), #h(1em)
      T(bf(e)_2) = vec(2,5), #h(1em)
      T(bf(e)_3) = vec(3,6). $
    Also, let $ bf(v) = vec(7,8,9) = 7 bf(e)_1 + 8 bf(e)_2 + 9 bf(e)_3. $
    Compute $T(bf(v))$.
  ],
  [
    Compute $ mat(1,2,3;4,5,6) vec(7,8,9). $
  ]
)

What we've done is hide all the boilerplate,
stripping everything down to just the numbers we need for this calculation.
Let's give you some practice with shorthand.
#exer[
  Show that $ mat(1,2,3;4,5,6) vec(7,8,9) = vec(50,122). $
]
#exer[
  Show that $ mat(11,12;13,14;15,16) vec(100,200) = vec(3500,4100,4700). $
]
#exer[
  Practice working with the shorthand enough
  so that you can do the previous exercise in under 30 seconds.
]

So the shorthand seems like it saves a lot of writing.
However, if you're a beginner, you've got to be careful with it,
because it's too easy to write down illegal expressions without noticing.

For example, suppose
an unsuspecting student writes down the expression $mat(1,2,3;4,5,6) vec(7,8)$.
What would this expression mean?
Well, if we unwind the shorthand, it would have said this:
#quote[
  Let $T : RR^3 -> RR^2$ be defined by
  $T(bf(e)_1) = vec(1,4)$, $T(bf(e)_2) = vec(2,5)$, $T(bf(e)_3) = vec(3,6)$.
  Also, let $bf(v) = vec(7,8)$. Compute $T(bf(v))$.
]
But that doesn't make any sense.
The function $T$ accepts vectors in $RR^3$ as input.
But $vec(7,8)$ is a vector in $RR^2$.
So the student's expression can't be interpreted in a meaningful way.

== Shorthand for $S compose T$: multiplying two matrices

Next suppose we have two linear maps:
$ T : RR^n -> RR^m #h(2em) " and " #h(2em) S : RR^m -> RR^p. $
Then, as in @sec-lin-compose, we ought to be able to compose them.
Here's an example with $m=n=2$ and $p=3$ to show you what I'm talking about.
#ques[
  Let $T : RR^2 -> RR^2$ be a linear transform such that
  $ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4). $
  Then let $S : RR^2 -> RR^3$ be the linear transform such that
  $ S( vec(1,0) ) = vec(5, 7, 9) " and " S( vec(0,1) ) = vec(6, 8, 10). $
  Evaluate $S(T(vec(1, 0)))$ and $S(T(vec(0, 1)))$.
] <ques-mult-1234-5678>
#soln[
  $
  S(T(vec(1, 0))) = S(vec(1, 3)) = 1 vec(5,7,9) + 3 vec(6, 8, 10) = vec(23, 31, 39) \
  S(T(vec(0, 1))) = S(vec(2, 4)) = 2 vec(5,7,9) + 4 vec(6, 8, 10) = vec(34, 46, 58). #qedhere
  $
]

This of course means we can now compute $S(T(vec(a,b)))$ for any $a$ and $b$.

However, as we saw in @sec-lin-compose, $S compose T$ is itself a linear map;
hence, we can encode it too.
In any case, due to @ques-mult-1234-5678, we know what $S compose T$ is on basis elements:
$
  S(T(vec(1, 0))) = vec(23, 31, 39) " and "
  S(T(vec(0, 1))) = vec(34, 46, 58)
  <==>
  S compose T " encoded as " mat(23, 34; 31, 46; 39, 58).
$

Now the idea is that if we are working with just encodings,
in order to express $S compose T$,
we just write the matrices for $S$ and $T$ next to each other, and call it a day.
Here is the official shorthand rule:

#defn[The shorthand $N M$][
  Suppose that
  - $T : RR^n -> RR^m$ is a linear map, encoded as the matrix $M$;
  - $S : RR^m -> RR^p$ is a linear map, encoded as the matrix $N$.
  Then $N M$ is shorthand for the matrix corresponding to the composed map $S compose T$.
]

This one really needs to be spelled out.
To compare with @ques-mult-1234-5678:

#table(
  columns: (70%, 30%),
  align: left,
  table.header([Full notation], [New shorthand]),
  [
    Let $T : RR^2 -> RR^2$ be defined by
    $ T(bf(e)_1) = vec(1,3), #h(1em) T(bf(e)_2) = vec(2,4). $
    Let $S : RR^2 -> RR^3$ be defined by
    $ S(bf(e)_1) = vec(5,7,9), #h(1em) S(bf(e)_2) = vec(6,8,10). $
    Compute $S(T(bf(e)_1))$ and $S(T(bf(e)_2))$.
  ],
  [
    Compute $ mat(5,6;7,8;9,10) mat(1,2;3,4). $
  ]
)

Let's do some practice.

However, when written this way, you have to be _really_ careful.
The shorthand is so compact it is _very common_ for beginners to accidentally screw it up.
You have to pay attention to the following things:

- The _codomain_ of $T$ must match the _domain_ of $S$ for $S compose T$ to make any sense.
  Translated, this means the number of _columns_ of $S$ must equal the number of _rows_ of $T$.
- The order is a little bit unnatural: in $S compose T$, you apply the map $T$ on the right _first_.
  Accordingly, in the matrix shorthand $N M$, the matrix $M$ is the first to be used.

#todo[warning]

== Matrix multiplication <sec-matrix-mult>

At this point, we can spell out the procedure for multiplying two matrices.

#todo[write the standard recipe]

Most linear algebra books will start you off with this as the _definition_,
which I think is a mistake.
Our definition of matrix as the _encoding_ of a linear function is better.
In many high schools, the recipe for matrix multiplication
is provided as an unnatural definition:
"here is this contrived rule about taking products of columns and rows, trust me bro".
However, for us, the recipe is a _theorem_:
we can _derive_ how to get the encoding of $S compose T$
given the encodings of $S$ and $T$.

/*
As an aside, this should explain why matrix multiplication is associative but not commutative:

- Because #link("https://w.wiki/BAHh")[function composition is associative],
  so is matrix multiplication.
- Because function composition is _not_ commutative in general,
  matrix multiplication isn't either.
*/

#todo[write out the high school recipe]

== Example: trig addition formula

I want to now convince you that the work we've done so far can be used to prove
non-obvious results, so here is one.
Work in $RR^2$, and consider two angles $alpha$ and $beta$.
The following fact is obvious:

$ ("Rotation by" alpha + beta) = ("Rotation by" alpha) compose ("Rotation by" beta). $

That is, if I rotate a point in $RR^2$ by $beta$ (counterclockwise, around the origin),
and then rotate it again by $alpha$,
that's the same as rotating by $alpha + beta$.

However, if we encode this fact with the matrix shorthand,
it says something that is no longer obvious.
Namely:

$ mat(cos(alpha + beta), cos(alpha + beta + 90 degree); sin(alpha + beta), sin(alpha + beta + 90 degree))
  = mat(cos alpha, cos(alpha + 90 degree); sin alpha, sin(alpha + 90 degree))
  mat(cos beta, cos(beta + 90 degree); sin beta, sin(beta + 90 degree)) $

If we do matrix multiplication on the right-hand side, we get real content:

#exer[
  Use the previous displayed equation to prove that
  $ cos(alpha+beta) &= cos alpha cos beta - sin alpha sin beta \
    sin(alpha + beta) &= cos alpha sin beta + sin alpha cos beta. $
]

So the trig addition formulas you might have learned in high school
actually are a free consequence of the work we've done up until now.

== Example: matrix powers (reprise)

== General vector spaces

Let's return to the generality of $T : V -> W$, where $V$ and $W$
are any finite-dimensional vector spaces.
Suppose further we agree on some particular choice of basis
$bf(v)_1$, ..., $bf(v)_n$ for the domain
and $bf(w)_1$, ..., $bf(w)_m$ for the codomain.
Then we can write a matrix in the obvious way:

#defn[
  Let $T : V -> W$ be a linear map of vector spaces.
  Consider a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$
  and a basis $bf(w)_1$, ..., $bf(w)_m$ of $W$.
  The matrix encoding of $T$ with respect to $(bf(v)_i)$ and $(bf(w)_j)$
  is the $m times n$ array $M$ defined by writing
  $
    M = underbrace(
      mat(
        bar.v, bar.v, , bar.v;
        T(bf(v)_1), T(bf(v)_2), dots.c, T(bf(v)_n);
        bar.v, bar.v, , bar.v
      ),
      n "columns"
    ) lr(}, size:#4em) script(m "rows").
  $
  Here the $i$th column consists of the $m$ coefficients of $T(bf(v)_i)$
  expressed in the basis $(bf(w)_j)$, from top to bottom.
]

We can rewrite this definition more explicitly as follows.
Suppose we have
$ T(bf(v)_1) &= a_11 bf(w)_1 + a_21 bf(w)_2 + ... + a_(m 1) bf(w)_m \
  T(bf(v)_2) &= a_12 bf(w)_1 + a_22 bf(w)_2 + ... + a_(m 2) bf(w)_m \
  &dots.v \
  T(bf(v)_n) &= a_(1 n) bf(w)_1 + a_(2 n) bf(w)_2 + ... + a_(m n) bf(w)_m. $
Then we set the encoding as the matrix
$
  M = mat(
    a_(11), a_(12), ..., a_(1 n);
    a_(21), a_(22), ..., a_(2 n);
    dots.v, dots.v, dots.down, dots.v;
    a_(m 1), a_(m 2), ..., a_(m n)
  ).
$
(Notice that annoyingly, the two displays get flip-flopped in the typesetting.
In the system of equations, $a_(m 1)$ shows up in the _upper-right_,
but it corresponds to the _bottom-left_ entry of the matrix.)

We haven't really done anything new here.
The point is just that if we have general vector spaces $V$ and $W$,
and we want to use matrix encoding for a map $T : V -> W$,
we first pick a basis for each space and then treat $V$ and $W$ like we did $RR^n$ and $RR^m$.

#todo[examples with $PP_n$]

== Similar matrices

#defn[
  Two $m times n$ matrices $M$ and $N$ are _similar_ if there exists
  a single linear map $T : V -> W$, where $dim V = n$ and $dim W = m$,
  such that $T$ can be
]

== Exercises

#exer[
  Let $T : RR^2 -> RR^2$ be the linear map that rotates each vector in $RR^2$
  by $30 degree$ counterclockwise about the origin,
  then reflects around the line $y = x$.
  Write $T$ as a $2 times 2$ matrix.
] <exer-matrix-rotrefl>

#exer[Multiplication by $sqrt(5)$][
  Let $V = QQ[sqrt(5)] = {a + b sqrt(5) | a, b in QQ}$
  be a two-dimensional $QQ$-vector space,
  and fix the basis ${1, sqrt(5)}$ for it.
  Write down the $2 times 2$ matrix with rational coefficients
  that corresponds to multiplication by $sqrt(5)$.
]
