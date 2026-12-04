#import "@local/evan:1.0.0":*

= Linear maps <ch-linmap>

Up until now we have looked only at individual vector spaces in isolation.
We now study how different vector spaces talk to each other.

== Definition and examples <sec-linmap-def>

#defn[Linear map][
  Let $V$ and $W$ be vector spaces.
  A *linear map* is a function $T : V -> W$ satisfying two axioms:

  - We have $T(bf(v)_1 + bf(v)_2) = T(bf(v)_1) + T(bf(v)_2)$
    for any $bf(v)_1, bf(v)_2 in V$.
  - For any $c in RR$ and $bf(v) in V$, $T(c dot bf(v)) = c dot T(bf(v))$.
]

Other words for "map" include "mapping", "operator", "transform",
"transformation", "function", and "morphism"; we draw no distinction between them.
If $T(bf(v)) = bf(w)$, we can also write $bf(v) |-> bf(w)$,
particularly if we don't want to bother naming $T$.

Let's start with some examples in $RR^2$.

#example(title: [Examples of linear transformations])[
  The following are all linear transformations from $RR^2$ to $RR^2$:

  - The constant function where $bf(v) |-> bf(0)$.
  - Projection onto the $x$-axis: $⟨x,y⟩ |-> ⟨x,0⟩$.
  - Rotation by an angle.
  - Reflection across a line.
  - Projection onto the line $y = x$.
  - The formula
    $ vec(x,y) |-> vec(x+2y,3x+4y) $
    is a linear transformation.
    (If you've seen matrix multiplication before,
    you may recognize this as multiplication by the matrix $mat(1,2;3,4)$.)
]

Here are some more general ones:

#example(title: [Examples of linear maps])[
  - $RR^3 -> RR$ by $⟨a, b, c⟩ |-> 4a + 2b + c$.
  - $RR^3 -> PP_2$ by $⟨a, b, c⟩ |-> a x^2 + b x + c$.
  - $PP_2 -> RR$ by $a x^2 + b x + c |-> 9a + 3b + c$, that is, "evaluation at $3$".
]
#exer[
  Show that if $T : V |-> W$ is a linear map then $T(bf(0)) = bf(0)$ in any linear transformation.
]

*More broadly, pretty much every operator you'll meet in this book is linear.*
We won't have any practical use of maps that aren't linear.

== Linear maps are determined by a basis <sec-lintransf-def>

The important principle to understand is that if you know the values of a transformation $T$
at enough points, you can recover the rest.

Here's an easy example to start:

#ques[
  If $T : RR^2 -> RR^2$ is a linear transform and it's given that
  $ T( vec(3,4) ) = vec(pi, 9) " and " T( vec(100, 100) ) = vec(0, 12) $
  what are the vectors for $T( vec(103,104) )$ and $T( vec(203, 204) )$?
]
#soln[
  $
  T( vec(103,104) ) = vec(pi, 9) + vec(0, 12) = vec(pi, 21) \
  T( vec(203,204) ) = vec(pi, 9) + 2 vec(0, 12) = vec(pi, 33). #qedhere
  $
]

Here's another example.
#ques[
  If $T : RR^2 -> RR^2$ is a linear transform and it's given that
  $ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4) $
  what is $T( vec(50, 70) )$?
] <qn-1234-50-70>
#soln[
  $ T( vec(50, 70) ) = 50 vec(1,3) + 70 vec(2,4) = vec(190, 430). #qedhere $
]

More generally, the second question shows that if you know
$T( vec(1,0) )$ and $T( vec(0,1) )$
you ought to be able to _calculate_ the output of $T$ at any other vector like $vec(50,70)$:
$ T( vec(a,b) ) = a T( vec(1,0) ) + b T( vec(0,1) ). $

More generally, from understanding the solution to the above two questions,
you should understand the following important statement that we'll use over and over.

#idea[
  Let $T : RR^n -> RR^m$ be a linear transformation.
  If you know the outputs $T$ on a basis,
  then you can deduce the value of $T$ at any other input.
]

Let's make sure you understand this principle well.
#exer[
  Let $T colon RR^3 -> RR^2$ be a linear map for which
  $T(bf(e)_1) = ⟨1,3⟩$, $T(bf(e)_2) = ⟨5,7⟩$ and  $T(bf(e)_3) = ⟨9,11⟩$.
  Find nonzero integers $a$, $b$, $c$ such that $T(⟨a,b,c⟩) = bf(0)$.
]

== Composing linear maps <sec-lin-compose>

Suppose that we have two linear maps $T : V -> W$ and $S : W -> X$,
where the codomain of $T$ matches the domain of $S$.
We can chain them together by feeding the output of $T$ into $S$:
for each vector $bf(v)$ in $V$, the *composition* $S compose T : V -> X$ is defined by
$ (S compose T)(bf(v)) := S(T(bf(v))). $
Pay attention to the order: in $S compose T$, the map $T$ on the right acts _first_,
and the map $S$ on the left acts _second_.

#example(title: [Order matters in composition])[
  On $RR^2$, let $R : RR^2 -> RR^2$ be counterclockwise rotation by $90 degree$
  (so $R(⟨x, y⟩) = ⟨-y, x⟩$) and let $F : RR^2 -> RR^2$ be reflection across the $x$-axis
  (so $F(⟨x, y⟩) = ⟨x, -y⟩$).
  Evaluating both compositions on $⟨1, 0⟩$ gives
  $ (F compose R)(⟨1, 0⟩) = F(⟨0, 1⟩) = ⟨0, -1⟩, $
  whereas
  $ (R compose F)(⟨1, 0⟩) = R(⟨1, 0⟩) = ⟨0, 1⟩. $
  Thus $F compose R != R compose F$: composition of linear maps is generally _not_ commutative.
]

#propn[
  If $T : V -> W$ and $S : W -> X$ are linear maps, then $S compose T : V -> X$ is a linear map.
]

#proof[
  We check the two axioms of a linear map directly.
  For all vectors $bf(v)_1$ and $bf(v)_2$ in $V$, applying the definition of composition and then the linearity of $T$ and $S$ gives
  $ (S compose T)(bf(v)_1 + bf(v)_2)
    = S(T(bf(v)_1 + bf(v)_2))
    = S(T(bf(v)_1) + T(bf(v)_2))
    = S(T(bf(v)_1)) + S(T(bf(v)_2))
    = (S compose T)(bf(v)_1) + (S compose T)(bf(v)_2). $
  Similarly, for every scalar $c$ and every vector $bf(v)$ in $V$, pulling $c$ out of $T$ and then out of $S$ gives
  $ (S compose T)(c dot bf(v))
    = S(T(c dot bf(v)))
    = S(c dot T(bf(v)))
    = c dot S(T(bf(v)))
    = c dot (S compose T)(bf(v)). $
  Hence $S compose T$ is linear.
]

== Example: repeatedly applying a map $T$ <sec-linmap-powers>

When a linear map goes from a vector space $V$ back to itself ($T : V -> V$),
we can compose $T$ with itself as many times as we like.
For a positive integer $k$, we write $T^k$ for "$T$ applied $k$ times":
$ T^k := underbrace(T compose T compose dots.c compose T, k "times"). $
By convention, $T^0 := op("id")_V$ is the identity map $bf(v) |-> bf(v)$.

#example(title: [Three iterated maps in $RR^2$])[
  - *Rotation:* Let $R : RR^2 -> RR^2$ be counterclockwise rotation by $30 degree$.
    Then $R^2$ is rotation by $60 degree$, $R^3$ is rotation by $90 degree$,
    and $R^(12) = op("id")_(RR^2)$ returns every vector to where it started.
  - *Projection:* Let $P : RR^2 -> RR^2$ be projection onto the $x$-axis, defined by $P(⟨x, y⟩) = ⟨x, 0⟩$.
    Once a vector lies on the $x$-axis, projecting it again does nothing,
    so $P^2 = P$, and hence $P^k = P$ for every integer $k >= 1$.
  - *Fibonacci map:* Define $T : RR^2 -> RR^2$ by $T(⟨a, b⟩) = ⟨a + b, a⟩$.
    Starting at $⟨1, 0⟩$ and applying $T$ repeatedly gives
    $ T(⟨1, 0⟩) = ⟨1, 1⟩, #h(1.2em)
      T^2(⟨1, 0⟩) = ⟨2, 1⟩, #h(1.2em)
      T^3(⟨1, 0⟩) = ⟨3, 2⟩, #h(1.2em)
      T^4(⟨1, 0⟩) = ⟨5, 3⟩, dots.c . $
    In general, $T^k (⟨1, 0⟩) = ⟨F_(k+1), F_k⟩$, where $F_k$ is the $k$th Fibonacci number (with $F_0 = 0$ and $F_1 = 1$).
]

For a general map $T : RR^2 -> RR^2$, computing $T^(100)$ directly looks tedious.
We will revisit this problem with matrices in the next chapter,
and solve it cleanly in Phase IV using eigenvectors.

== Exercises

#exer[
  Determine which of the following functions are linear maps (and give a counterexample for each that fails):
  #set enum(numbering: "(a)")
  + The map $T : RR^2 -> RR^2$ given by $T(⟨x, y⟩) = ⟨2x - y, x + 3y⟩$.
  + The map $T : RR^2 -> RR^2$ given by $T(⟨x, y⟩) = ⟨x + 1, y⟩$.
  + The map $T : RR^2 -> RR^2$ given by $T(⟨x, y⟩) = ⟨x y, 0⟩$.
  + The map $T : PP_2 -> PP_2$ given by $(T f)(x) = f'(x) + 2 f(0)$.
]

#exer[
  Let $T, S : RR^2 -> RR^2$ be the linear maps defined by
  $ T(⟨x, y⟩) = ⟨x + 2y, y⟩ #h(2em) "and" #h(2em) S(⟨x, y⟩) = ⟨y, -x⟩. $
  Compute formulas for both $(S compose T)(⟨x, y⟩)$ and $(T compose S)(⟨x, y⟩)$,
  and verify that $S compose T != T compose S$.
]

#exer[A preview of eigenvectors][
  Let $T : RR^2 -> RR^2$ be the linear map defined by $T(⟨x, y⟩) = ⟨2x + y, 3y⟩$.
  #set enum(numbering: "(a)")
  + Compute $T(⟨1, 0⟩)$ and $T(⟨1, 1⟩)$, and notice that each output is a scalar multiple of its input.
  + Use part (a) to compute $T^(100)(⟨1, 0⟩)$ and $T^(100)(⟨1, 1⟩)$ immediately.
  + Express $⟨0, 1⟩$ as a linear combination of $⟨1, 0⟩$ and $⟨1, 1⟩$,
    and deduce a closed-form formula for $T^(100)(⟨0, 1⟩)$.
]

#exer[
  Let $V$ and $W$ be finite-dimensional vector spaces, with $n = dim V$ and $m = dim W$.
  Show that the set of all linear maps from $V$ to $W$ is itself a vector space,
  and calculate its dimension in terms of $m$ and $n$.
]

#exer[Proving @thm-lights-num-solutions][
  Return to $n times n$ _Lights Out_ (@ch-lights-out),
  and define the linear map $L : FF_2^(n^2) -> FF_2^(n^2)$ that sends a vector of moves
  $⟨c_1, ..., c_(n^2)⟩$ to the resulting board $c_1 bf(m)_1 + dots.c + c_(n^2) bf(m)_(n^2)$.
  Let $K = { bf(x) in FF_2^(n^2) | L(bf(x)) = bf(0) }$ be the subspace of "quiet patterns"
  (move sequences that leave the board unchanged).
  #set enum(numbering: "(a)")
  + Show that if $bf(x)_0$ solves a puzzle $bf(p)$ (meaning that $L(bf(x)_0) = bf(p)$),
    then another move vector $bf(x)$ solves $bf(p)$ if and only if $bf(x) - bf(x)_0 in K$.
  + Conclude that every solvable puzzle has the same number of solutions, namely $|K| = 2^(dim K)$.
    (After @thm-rank-nullity in Chapter 11, you will see immediately that $dim K = n^2 - k$,
    where $k = dim op("im") L$ is the dimension of the subspace of solvable puzzles,
    completing the proof of @thm-lights-num-solutions.)
]

#exerstar[Proving @thm-lights-grobber][
  Keep the linear map $L : FF_2^(n^2) -> FF_2^(n^2)$ from the previous exercise,
  and let $bf(1) = ⟨1, 1, ..., 1⟩$ denote the all-lights-on board.
  Write $bf(u) dot bf(v) := sum_(i=1)^(n^2) u_i v_i$ (modulo $2$) for vectors $bf(u) = ⟨u_1, ..., u_(n^2)⟩$ and $bf(v) = ⟨v_1, ..., v_(n^2)⟩$ in $FF_2^(n^2)$.
  #set enum(numbering: "(a)")
  + Explain why the matrix encoding $L$ is symmetric with $1$s on its main diagonal,
    and deduce that $bf(x) dot L(bf(y)) = L(bf(x)) dot bf(y)$ for all vectors $bf(x)$ and $bf(y)$ in $FF_2^(n^2)$.
  + Show that $bf(x) dot L(bf(x)) = bf(x) dot bf(1)$ modulo $2$ for every vector $bf(x)$ in $FF_2^(n^2)$.
    (Hint: off-diagonal pairs $(i, j)$ and $(j, i)$ cancel modulo $2$, and $x_i^2 = x_i$ in $FF_2$.)
  + Conclude that every quiet pattern $bf(x)$ in $K$ satisfies $bf(x) dot bf(1) = 0$.
  + Define $K^perp := { bf(w) in FF_2^(n^2) | bf(w) dot bf(x) = 0 "for all" bf(x) in K }$.
    Show that $L(bf(y)) in K^perp$ for every vector $bf(y)$ in $FF_2^(n^2)$,
    and use @thm-rank-nullity (from Chapter 11) to show that $dim K^perp = n^2 - dim K = dim op("im") L$,
    so $K^perp = op("im") L$.
    Deduce that $bf(1) in op("im") L$, proving @thm-lights-grobber!
]
