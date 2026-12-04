#import "@local/evan:1.0.0":*

= Bonus Chapter: _Lights Out_ <ch-lights-out>

This chapter is an optional example application and can be safely skipped.

== Rules of _Lights Out_

Here's Wikipedia's description, except I replaced $5$ with $n$:

#quote[
  _Lights Out_ is an electronic game released by Tiger Electronics in 1995.
  The game consists of an $n times n$ grid of lights.
  When the game starts, a random number or a stored pattern of these lights is switched on.
  Pressing any of the lights will toggle it and the adjacent lights.
  The goal of the puzzle is to switch all the lights off.
]

Here's a picture of someone playing for $n=5$, making two moves:

#figure(
  image("/media/lo-illustration.svg", width: auto),
  caption: [Illustration of the _Lights Out_ game.
  (Figure in #link("https://commons.wikimedia.org/wiki/File:LightsOutIllustration.svg")[public domain].)],
) <fig-lightsout>

== Examples of _Lights Out_ theorems

In this chapter we'll show that _Lights Out_ is really a linear algebra problem over $FF_2$.
As a result, by casting the problem appropriately in linear algebra language,
we will be able to prove three theorems:

#thm[
  The number of solvable _Lights Out_ puzzles is always a power of $2$, i.e.
  of the form $2^k$ for some nonnegative integer $k$.
] <thm-lights-num-solvable>

#thm[
  If a _Lights Out_ puzzle is solvable,
  the number of ways to solve it (ignoring order of moves or repeated moves) is
  always the same number, namely $2^(n^2-k)$ (where $2^k$ is the number of solvable puzzles).
] <thm-lights-num-solutions>

#thm[
  The _Lights Out_ puzzle where every light is on initially is always solvable.
] <thm-lights-grobber>

We'll be able to prove @thm-lights-num-solvable by the end of this chapter.
Proving @thm-lights-num-solutions and @thm-lights-grobber
will need to wait until the end of @ch-linmap,
at which point we'll provide exercises to complete those proofs.

These are by no means the only results you can prove about Lights Out.
But they give a starting point and a nice showcase of our general theory.

== Modeling _Lights Out_ using linear algebra

So that we can draw illustrations concretely, we specialize to $n=3$.
Let's number the cells of the grid from $1$ to $9$ as shown in @fig-lo-grid (left).
We then consider the nine possible moves,
encoding each move as a vector in $FF_2^9$.
For example, selecting the cell marked $1$ would toggle the cells $1$, $2$, $4$,
so we define the _move vector_
$ bf(m)_1 := ⟨1,1,0,1,0,0,0,0,0⟩; $
again as in @fig-lo-grid (center and right).

#figure(
  grid(
    columns: 4,
    column-gutter: (3em, 0.8em, 0.8em),
    align: center + horizon,
    image("/figures/lights-out/lo-grid.svg", height: 3.2cm),
    image("/figures/lights-out/lo-press-1.svg", height: 3.2cm),
    image("/figures/lights-out/lo-arrow.svg", height: 3.2cm),
    image("/figures/lights-out/lo-1.svg", height: 3.2cm),
  ),
  caption: [The $3 times 3$ grid with cells numbered $1$ to $9$.
    The move $bf(m)_1 := ⟨1,1,0,1,0,0,0,0,0⟩$ toggles cells $1$, $2$, $4$.]
) <fig-lo-grid>

To really make everything fully explicit, here are all $9$ move vectors
and their corresponding illustrations, in @fig-lo-all-moves.
We've written the components of the vectors in three lines in a suggestive way,
to make it easier to compare to the image,
but you should still think of them as vectors in $FF_2^9$.

#figure(
  grid(
    columns: 6,
    align: (center + horizon, left + horizon) * 3,
    column-gutter: (0.3em, 1.2em) * 3,
    row-gutter: 0.6em,
    image("/figures/lights-out/lo-1.svg", width: 1.9cm),
    $ bf(m)_1 := ⟨ & 1,1,0, \
              & 1,0,0, \
              & 0,0,0 ⟩ $,
    image("/figures/lights-out/lo-2.svg", width: 1.9cm),
    $ bf(m)_2 := ⟨ & 1,1,1, \
              & 0,1,0, \
              & 0,0,0 ⟩ $,
    image("/figures/lights-out/lo-3.svg", width: 1.9cm),
    $ bf(m)_3 := ⟨ & 0,1,1, \
              & 0,0,1, \
              & 0,0,0 ⟩ $,
    image("/figures/lights-out/lo-4.svg", width: 1.9cm),
    $ bf(m)_4 := ⟨ & 1,0,0, \
              & 1,1,0, \
              & 1,0,0 ⟩ $,
    image("/figures/lights-out/lo-5.svg", width: 1.9cm),
    $ bf(m)_5 := ⟨ & 0,1,0, \
              & 1,1,1, \
              & 0,1,0 ⟩ $,
    image("/figures/lights-out/lo-6.svg", width: 1.9cm),
    $ bf(m)_6 := ⟨ & 0,0,1, \
              & 0,1,1, \
              & 0,0,1 ⟩ $,
    image("/figures/lights-out/lo-7.svg", width: 1.9cm),
    $ bf(m)_7 := ⟨ & 0,0,0, \
              & 1,0,0, \
              & 1,1,0 ⟩ $,
    image("/figures/lights-out/lo-8.svg", width: 1.9cm),
    $ bf(m)_8 := ⟨ & 0,0,0, \
              & 0,1,0, \
              & 1,1,1 ⟩ $,
    image("/figures/lights-out/lo-9.svg", width: 1.9cm),
    $ bf(m)_9 := ⟨ & 0,0,0, \
              & 0,0,1, \
              & 0,1,1 ⟩ $,
  ),
  caption: [All nine move vectors for $n=3$.],
) <fig-lo-all-moves>

Now the punch line is this:
#idea[
  Solving a Lights Out puzzle is the same as finding $bf(m)_i$ vectors that sum to the given puzzle.
]

To illustrate, let's consider the following $3 times 3$ Lights Puzzle:
#figure(
  image("/figures/lights-out/lo-puzzle.svg", width: 3.8cm),
  caption: [A $3 times 3$ puzzle with lights $1$, $3$, $9$ on.],
) <fig-lo-puzzle>
We encode the puzzle as a vector as well, in the obvious way:
$ bf(p) := ⟨ & 1,0,1, \
          & 0,0,0, \
          & 0,0,1 ⟩. $
Then pressing light $2$ corresponds to adding the vector $bf(m)_2$:
#block(width: 100%, above: 1.2em, below: 1.2em, align(center, grid(
    columns: 6,
    align: horizon,
    column-gutter: 0.6em,
    $bf(p) + bf(m)_2 =$,
    $⟨ & 1,0,1, \
        & 0,0,0, \
        & 0,0,1 ⟩$,
    $+$,
    $⟨ & 1,1,1, \
        & 0,1,0, \
        & 0,0,0 ⟩$,
    $=$,
    $⟨ & 0,1,0, \
        & 0,1,0, \
        & 0,0,1 ⟩.$,
  )))

#figure(
  grid(
    columns: 3,
    align: center + horizon,
    column-gutter: 0.8em,
    image("/figures/lights-out/lo-sol-1.svg", height: 2.4cm), image("/figures/lights-out/lo-arrow.svg", height: 2.4cm), image("/figures/lights-out/lo-puzzle-m2.svg", height: 2.4cm),
  ),
  caption: [Selecting cell $2$ in the puzzle $bf(p)$ gives $bf(p) + bf(m)_2$.],
) <fig-lo-puzzle-m2>

Now, suppose I tell you that the answer to our $bf(p)$ in @fig-lo-puzzle is
to press the three lights $2$, $3$, $6$ (in any order).
To check this, you would compute
#block(width: 100%, above: 1.2em, below: 1.2em, align(center, grid(
    columns: 9,
    align: horizon,
    column-gutter: 0.6em,
    $bf(m)_2 + bf(m)_3 + bf(m)_6 =$,
    $⟨ & 1,1,1, \
        & 0,1,0, \
        & 0,0,0 ⟩$,
    $+$,
    $⟨ & 0,1,1, \
        & 0,0,1, \
        & 0,0,0 ⟩$,
    $+$,
    $⟨ & 0,0,1, \
        & 0,1,1, \
        & 0,0,1 ⟩$,
    $=$,
    $⟨ & 1,0,1, \
        & 0,0,0, \
        & 0,0,1 ⟩$,
    $= bf(p)$
  )))
which when working modulo $2$ is equivalent to
$ bf(p) + bf(m)_2 + bf(m)_3 + bf(m)_6 = bf(0) $
and that's exactly what we wanted.

#figure(
  grid(
    columns: 7,
    align: center + horizon,
    column-gutter: 0.6em,
    image("/figures/lights-out/lo-sol-1.svg", height: 2.4cm), image("/figures/lights-out/lo-arrow.svg", height: 2.4cm),
    image("/figures/lights-out/lo-sol-2.svg", height: 2.4cm), image("/figures/lights-out/lo-arrow.svg", height: 2.4cm),
    image("/figures/lights-out/lo-sol-3.svg", height: 2.4cm), image("/figures/lights-out/lo-arrow.svg", height: 2.4cm),
    image("/figures/lights-out/lo-sol-4.svg", height: 2.4cm),
  ),
  caption: [Illustration of $bf(p) + bf(m)_2 + bf(m)_3 + bf(m)_6 = bf(0)$.],
) <fig-lo-puzzle-sol>

In summary, solving Lights Out, for any $n$, is exactly equivalent
to writing the given puzzle as a linear combination of the move vectors $bf(m)_i$.

#propn[
  An $n times n$ _Lights Out_ puzzle is solvable if and only if
  its corresponding $FF_2^(n^2)$ vector is in
  $op("Span")(bf(m)_1, ..., bf(m)_(n^2))$.
] <prop-lights-span>


At this point, the first advertised theorem, @thm-lights-num-solvable, is complete:
#exer[
  Combine @prop-lights-span with @prop-2-to-the-dim to conclude @thm-lights-num-solvable.
]

== Every $3 times 3$ Lights Out puzzle has a unique solution

In this section, we will still only focus on $n = 3$,
but these results do _not_ generalize to all $n$.
Our goal is to prove:

#propn[
  On a $3 times 3$ board, every _Lights Out_ puzzle has a unique solution.
] <propn-lights-out-3-unique>

The basic strategy of the proof is to show that $bf(m)_i$ are _spanning_ in $FF_2^9$.
Then we can apply @propn-50-off-basis to conclude $bf(m)_i$ are a _basis_,
and then we're done.

#exer[
  Solve the puzzle when only one edge light is on (e.g., light 2).
] <exer-one-light>

#exer[
  Consider any vector with exactly one $1$ (i.e. a standard basis vector for $FF_2^9$).
  Show that it's in the span of the move vectors, by considering three cases:

  - If the $1$ is on an "edge" (2,4,6,8), use @exer-one-light once.
  - If the $1$ is on an "corner" (1,3,7,9), use @exer-one-light twice.
  - If the $1$ is the "center" (5), use @exer-one-light 4 times.

  Conclude that $bf(m)_1$, ..., $bf(m)_9$ are indeed spanning.
]

#exer[
  Finish the proof of @propn-lights-out-3-unique.
]

== How to beat the 1995 video game

The original Tiger Electronics _Lights Out_ handheld uses a $5 times 5$ board,
where the ambient space is $FF_2^(25)$.
Unlike on the $3 times 3$ board, the $25$ move vectors on the $5 times 5$ board are _not_ linearly independent:
their span has dimension $23$ rather than $25$.
Thus by @thm-lights-num-solvable and @thm-lights-num-solutions,
only $2^(23)$ of the $2^(25)$ boards (exactly one quarter) are solvable,
and every solvable puzzle has $2^(25 - 23) = 4$ distinct solutions.

Still, if someone hands you a solvable $5 times 5$ puzzle,
you do not need a computer to solve it.
The standard human algorithm is called *chasing the lights*.

#recipe(title: [Chasing the lights on a solvable $5 times 5$ board])[
  1. *First chase:* Work row by row for $r = 1, 2, 3, 4$.
     Whenever a cell in row $r$ is lit, press the cell directly beneath it in row $r + 1$.
     Because pressing a cell in row $r + 1$ affects no row above row $r$,
     each step clears row $r$ without disturbing earlier rows.
     When you finish row $4$, the first four rows are completely dark,
     and only the bottom row (row $5$) can still have lit cells.

  2. *Top-row lookup:* Write the bottom row as a five-bit pattern (`1` for lit, `0` for dark).
     If the bottom row is already all off (`00000`), then you have won.
     Otherwise, look up this five-bit pattern in the table below
     and press the indicated cells in the _top_ row (row $1$).
     (If the pattern is not listed, then the starting puzzle is unsolvable.)

  3. *Second chase:* Chase the lights from row $1$ down to row $4$ one more time.
     Every cell on the board is guaranteed to turn off.
]

#align(center, table(
  columns: 2,
  align: center,
  table.header([Bottom row after first chase], [Cells to press in top row]),
  [`00111`], [`00010` (cell 4)],
  [`01010`], [`01001` (cells 2 and 5)],
  [`01101`], [`10000` (cell 1)],
  [`10001`], [`00011` (cells 4 and 5)],
  [`10110`], [`00001` (cell 5)],
  [`11011`], [`00100` (cell 3)],
  [`11100`], [`01000` (cell 2)],
))

Why does this algorithm work?
Notice that pressing a top-row pattern and chasing it down to row $5$ is a deterministic sequence of legal moves
whose net effect leaves rows $1$ through $4$ dark and changes only row $5$.
Since we are working over $FF_2$, pressing the top-row pattern from the table and chasing again
adds the _exact same_ bottom-row pattern modulo $2$, cancelling the remaining lights to `00000`.

Moreover, there are only seven nonzero bottom rows in the table; together with `00000`,
they form a three-dimensional subspace of $FF_2^5$ (only $2^3 = 8$ of the $32$ possible bottom rows).
What happens to the other $2^5 - 2^3 = 24$ top-row choices?
Pressing the top-row pattern `01110` or `10101` (or their sum `11011`) and chasing down
produces the all-off bottom row `00000`, and adding these patterns to the top row of each table entry
produces the same bottom row (so four top-row choices map to each reachable bottom row).
Move sequences that leave the entire board unchanged are called *quiet patterns*;
including the empty move, there are four of them, and adding each of the four quiet patterns in turn to a solution
produces the four distinct solutions of every solvable $5 times 5$ puzzle.
Conversely, if your first chase ends on one of the $24$ bottom rows missing from the table,
then the starting puzzle was unsolvable.

== Exercises

#exer[
  Prove that every possible $2 times 2$ Lights Out has a unique solution,
  by showing that the $4$ move vectors form a basis.
]

#exer[
  We will work on $4 times 4$ Lights Out puzzles.

  - Show that if all the lights are on, they can all be turned off.
  - Show that the solution you found is _not_ unique. (One way is to rotate or reflect.)
  - Conclude that not every $4 times 4$ Lights Out puzzle can be solved.
]
