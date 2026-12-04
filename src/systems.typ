#import "@local/evan:1.0.0":*

= The easiest chapter: Gaussian elimination

The most important thing to know about solving systems of equations is that
_you probably already know how to do this_.

#todo[i think there should be some meme here about like "you've always known the truth"]

For this chapter, we are intentionally _not_ going to use any of the notation
we have seen in Phases I and II --- so no vector spaces or linear maps yet.
Just good old-fashioned systems of linear equations.
So in principle, this entire chapter could be taught in a high school algebra class.
Please enjoy this chapter as a nice break from all the linear algebra you've been learning.

== What does "simplest form" mean?

The main difference between how linear systems will be treated in this chapter
versus how you might have handled them in school is that
we will be a bit more general about what a "final answer" might look like.
In high school algebra, when you were given a system of equations like
$x + 2y = 3$ and $4x + 5y = 6$, you probably only had three "kinds" of possible answers:

1. A single solution, like $(x,y) = (-1,2)$.
2. On occasion, just "no solutions".
3. And on occasion, "infinitely many solutions".

The first two cases make sense.
But now that you're doing college math,
we'd like to zoom in more on the "infinitely many solutions" case and be able
to say something more precise than just "there's too many to count I give up!!!".

The question is, what kind of final answer are we looking for?
In order for your teacher to ask you "solve this system of equations",
you need to first have a mutual agreement on what constitutes a final answer.

== An example of a system with lots of solutions

To make things more concrete, let's consider the following example:
$ x + 2 y + 4 z + 8 w &= 13 \
  x + 4 y + 3 z + 4 w &= 37. $
You can probably already tell there are going to be _lots_ of solutions.
We're going to keep hacking away at this until we reach a state for which
we can pretty confidently say, "yeah, there's no point going further".

#table(
  columns: (60%, 40%),
  align: left,
  [Here's the starting problem statement.],
  [$ x + 2 y + 4 z + 8 w &= 13 \
    x + 4 y + 3 z + 4 w &= 37. $],
  [To start, I'll subtract the first equation from the second equation
  to clear the $x$ from the second equation.],
  [
    $ x + 2 y + 4 z + 8 w &= 13 \
    2 y - z - 4 w &= 24. $
  ],
  [Then we can subtract off the second equation from the first,
  to clear out the $2 y$ from the first equation.],
  [
    $ x + 5 z + 12 w &= -11 \
    2 y - z - 4 w &= 24. $
  ],
  [Okay, but at this point, we could also just move the $z$ and $w$ over.],
  [
    $ x &= - 5 z - 12 w - 11 \
    2 y &= z + 4 w + 24. $
  ],
  [And divide the second equation by $2$.],
  [
    $ x &= - 5 z - 12 w - 11 \
    y &= 1/2 z + 2 w + 12. $
  ]
)

At this point, I think we can comfortably say
that the result we got is a pretty good stopping point.
There are two parameters, $z$ and $w$, that can do whatever they want.
And then for each choice of ordered pair $(z,w)$,
we have an explicit formula that tells you the unique $(x,y)$ that goes with them.
It's hard to say we could be more "simplified" than that.

If you prefer ordered tuples, we could say that the set of solutions is given by exactly
$ (x,y,z,w) = (-5z-12w-11, 1/2 z+2w+12, z, w) $
for any choice of $z$ and $w$.

Now, of course, this is not the _only_ way to get something that is arguably simplest form.
For example, our strategy was to eliminate $x$ and $y$
but we could equally well have chosen to get rid of $z$ and $w$ instead.
#exer[
  Show that another way to write the set of solutions would be
  $ (x,y,z,w) = (x, y, (-x-6y+61)/2, (x+10y-109)/8). $
]
However, in the absence of more context, we will not yet take a position on
whether some variables are "better" than others.
For now, let's just agree that our goal when we have systems of equations is this.

#goal[
  When we have a system of equations, we want to either

  - prove there are no solutions, or
  - reach a state where there are some "free" variables
    and every remaining variable is written in terms of only those free variables, like above.
    (The case of $0$ free variables corresponds to the system having a unique solution.)
]

== Gaussian elimination

#todo[describe the algorithm]

#todo[bunch of examples (no sols, redundant equation)]

== Exercises
