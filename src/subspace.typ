#import "@local/evan:1.0.0":*

= Spans and subspaces

== Subspaces

In general, when a vector space lives inside a bigger one, we use the word "subspace".

#defn[Subspace][
  Let $V$ be a vector space.
  A *subspace* $V'$ of $V$ is a vector space $V'$
  such that every element of $V'$ is also an element of $V$.
]


Given a vector space, many other vector spaces live inside it.
This short chapter will introduce the words we use to describe them,
but otherwise be rather boring.

#example(title: [Example: Subspaces of $PP_2$])[
  The following are examples of subspaces of $PP_2 = {a x^2 + b x + c | a,b,c in RR}$:

  - The subset of polynomials $f$ in $PP_2$ that are even functions, meaning $f(x) = f(-x)$.\
    (In $PP_2$, this is equivalent to $b = 0$.)
  - The subset of polynomials $f$ in $PP_2$ that are odd functions, meaning $f(x) = -f(-x)$.\
    (In $PP_2$, this is equivalent to $a = c = 0$.)
  - The subset of polynomials $f$ in $PP_2$ such that $x-3$ divides $f(x)$.
  - The subset of polynomials $f$ in $PP_2$ such that $f(2+i) = 0$.
    (Here $i=sqrt(-1)$.)
]

#exer[
  Show that the subspaces in the previous example have dimension $2$, $1$, $2$, $1$, respectively.
]

#example(title: [Example: Subspaces of $RR^n$])[
  Let $V = RR^n$.
  The set of vectors $⟨x_1, ..., x_n⟩$ for which $x_1 + ... + x_n = 0$
  is also a subspace of $V$.
]

#exer[
  Show that this subspace has dimension $n-1$.
]

// #todo[illustrations from LAMV]

== Spans

Earlier, we referred to the concept that a set of vectors can be spanning.
We can generalize this as follows:

#defn[Span of a set][
  Let $V$ be a vector space and $S$ be any subset of vectors of $V$ (possibly infinite).
  The *span* of $S$, denoted $op("span")(S)$,
  consists of any vector that can be written as a linear combination of vectors in $S$.
]
By definition, a span always contains $bf(0)$.
Colloquially, the way you should think of this in your head is:
#align(center)[
  "$op("span")(S)$ is anything you can make out of $S$".
]
In particular, a set $S$ of vectors is _spanning_ if $op("span")(S) = V$ is the whole space.
So the span measures how much you can make out of $S$.

The first thing you should know about spans is this:

#propn[
  For any set $S$, $op("span")(S)$ is a subspace of $V$.
]

#exer[Prove this.]

Conversely, if $V'$ is a subspace of $V$, and $bf(v)_1$, ..., $bf(v)_k$ form a basis of $V'$,
then it's also true that
$ V' = op("span")(bf(v)_1, ..., bf(v)_k). $
So spans and subspaces are two ways of expressing the same idea.

#todo[provide examples]

== Subspaces of $RR^3$

== Completion of bases

Subspaces behave nicely with respect to bases.

#thm[Basis completion][
  Let $V$ be an $n$-dimensional space.
  Let $V'$ be a $k$-dimensional subspace of $V$, with basis $bf(v)_1$, ..., $bf(v)_k$.
  Then we can choose $n-k$ additional vectors $bf(v)_(k+1)$, ..., $bf(v)_n$ in $V$
  such that the $n$ vectors collectively form a basis of $V$.
] <thm-basis-completion>

#todo[prove this]

== Direct sums

#todo[clean this section up]

Let's return to the quadratic polynomial example
$ PP_2 = {a x^2 + b x + c | a, b, c in RR}. $
You may have noticed that somehow
the $x^2$, $x$ and $1$ terms don't "talk to each other".
They're totally unrelated.
In other words, we can consider the three sets
$
  RR x^2 &:= {a x^2 | a in RR} \
  RR x &:= {b x | b in RR} \
  RR &:= {c | c in RR}.
$
Then $PP_2$ quite literally consists of the "sums of these sets".
Specifically, every element of $PP_2$ can be written _uniquely_
as the sum of one element from each of these sets.
This motivates us to write
$ PP_2 = RR x^2 plus.o RR x plus.o RR. $
The notion which captures this formally is the *direct sum*.

#defn[Direct sum of subspaces][
  Let $V$ be a vector space.
  Let $V_1$ and $V_2$ be subsets of $V$ which are themselves vector spaces.
  Then we write $V = V_1 plus.o V_2$ and say $V$ is a *direct sum* of $V_1$ and $V_2$
  if every element from $V$ can be written uniquely as the sum
  of an element from $V_1$ and an element from $V_2$.
]

#example(title: [$RR^2$ is the direct sum of the $x$ and $y$ axes])[
  Take the vector space $RR^2 = {⟨x, y⟩ | x in RR, y in RR}$.
  We can consider it as a direct sum of its $x$-axis and $y$-axis:
  $ X = {⟨x, 0⟩ | x in RR} "and" Y = {⟨0, y⟩ | y in RR}. $
  Then $RR^2 = X plus.o Y$.
]

#todo[mention many directed sums]

== Exercises

#todo[$RR^3$ spans from LAMV]

#exer[
  Take your birthday and write it in eight-digit $Y_1 Y_2 Y_3 Y_4$-$M_1 M_2$-$D_1 D_2$ format.
  Consider the two vectors
  $ bf(v)_1 = vec(M_1 M_2, D_1 D_2) " and " bf(v)_2 = vec(Y_1 Y_2, Y_3 Y_4). $
  For example, if your birthday was May 17, 1994
  you would take $bf(v)_1 = vec(5, 17)$ and $bf(v)_2 = vec(19, 94)$.

  - Compute the span of those two vectors in $RR^2$.
  - Find a current or former K-pop idol who gets a different answer from you
    when they use their birthday.
] <exer-basis-birthday>

#exer[
  Let $V$ be a vector space and $S$ a subset of $V$ (not necessarily finite).

  - Wrap your head around the following tongue-twister:
    #align(center)[
      $S$ is a subspace $<==>$ $S$ is $op("span")(S)$.
    ]

  - Come up with a better (true) tongue-twister.
  // In other words, prove that $S$ is a subspace of $V$ if and only if $S = op("span")(S)$.
]

#exer[
  Let $V$ be an $n$-dimensional vector space, let $bf(v)_1$, ..., $bf(v)_k$ be vectors,
  and set $W = op("span")(bf(v)_1, ..., bf(v)_k)$.
  Consider the following nine assertions:

  1. $bf(v)_1$, ..., $bf(v)_k$ are linearly independent.
  2. $bf(v)_1$, ..., $bf(v)_k$ span $V$.
  3. $bf(v)_1$, ..., $bf(v)_k$ are a basis of $V$.
  4. $bf(v)_1$, ..., $bf(v)_k$ span $W$.
  5. $bf(v)_1$, ..., $bf(v)_k$ are a basis of $W$.
  6. $V = W$.
  7. $n = k$.
  8. $2 + 2 = 4$.
  9. $2 + 2 = 5$.

  Label @fig-logictree with the numbers 1 through 9
  showing the logical dependencies between these statements.
  (There are exactly $16$ possible valid labellings.)
] <exer-logictree>

#figure(
  image("/figures/logictree.svg", width: auto),
  caption: [The diagram of implications in @exer-logictree. Fill in with 1 through 9.],
) <fig-logictree>


#exer[
  - Show that the odd polynomials in $PP_(100)$ form a subspace $V_1$, and compute $dim V_1$.
  - Show that the even polynomials in $PP_(100)$ form a subspace $V_2$, and compute $dim V_2$.
  - Show that $PP_(100) = V_1 plus.o V_2$.
]

#exer[
  Let $V$ and $W$ be two subspaces of $RR^7$, with $dim V = 3$ and $dim W = 5$.
  Prove that there exists a nonzero vector in both $V$ and $W$.
]

#exerstar[Putnam 2003][
  Do there exist polynomials $a(x)$, $b(x)$, $c(y)$, $d(y)$ such that
  $ 1 + x y + (x y)^2 = a(x) c(y) + b(x) d(y) $
  holds identically?
]
