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
  - Rotation by an angle around the origin.
  - Reflection across a line through the origin.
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
  Show that if $T : V -> W$ is a linear map then $T(bf(0)) = bf(0)$.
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
  If you know the outputs of $T$ on a basis,
  then you can deduce the value of $T$ at any other input.
]

Let's make sure you understand this principle well.
#exer[
  Let $T colon RR^3 -> RR^2$ be a linear map for which
  $T(bf(e)_1) = ⟨1,3⟩$, $T(bf(e)_2) = ⟨5,7⟩$ and  $T(bf(e)_3) = ⟨9,11⟩$.
  Find nonzero integers $a$, $b$, $c$ such that $T(⟨a,b,c⟩) = bf(0)$.
]

== Composing linear maps <sec-lin-compose>

#todo[write this]

#propn[
  If $T : V -> W$ and $S : W -> X$ are linear maps, then $S compose T : V -> X$ is a linear map.
]

== Example: repeatedly applying a map $T$

#todo[write this]


== Exercises

#todo[these exercises are probably still too abstract right now and should be concretized a bit]
#todo[eigen exercise here might be good]

#exer[
  Let $V$ and $W$ be finite-dimensional vector spaces, with $n = dim V$ and $m = dim W$.
  Show that the set of all linear maps from $V$ to $W$ is itself a vector space,
  and calculate its dimension in terms of $m$ and $n$.
]
