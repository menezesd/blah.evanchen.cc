#import "@local/evan:1.0.0":*

= Spans and subspaces

== Subspaces

In general, when a vector space lives inside a bigger one, we use the word "subspace"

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

#example(title: [Spans in $RR^3$ and $PP_2$])[
  - In $RR^3$, the subspace $op("span")(bf(e)_1, bf(e)_2)$ is the $x y$-plane
    ${⟨x, y, 0⟩ | x, y in RR}$.
  - In $RR^3$, the subspace $op("span")(⟨1, 2, 3⟩, ⟨2, 4, 6⟩)$ is just the line through the origin
    containing $⟨1, 2, 3⟩$, because the second vector is twice the first and adds nothing new.
  - In $RR^3$, the subspace $op("span")(⟨1, 0, -1⟩, ⟨0, 1, -1⟩)$ is the plane $x + y + z = 0$
    from @sec-example-vspace.
  - In $PP_2$, the two-dimensional subspace $op("span")(1, x^2)$ consists of all even polynomials
    ${a x^2 + c | a, c in RR}$.
]

== Subspaces of $RR^3$

Because every linearly independent subset of a subspace $W$ of $RR^3$ is also linearly independent in $RR^3$,
the Steinitz exchange lemma (@thm-steinitz) forces $0 <= dim W <= 3$.
This bound gives a complete geometric catalog of all subspaces of $RR^3$ (shown in @fig-subspaces-r3):

- *Dimension $0$ ($dim W = 0$):* Only the single point ${bf(0)}$, the origin.
- *Dimension $1$ ($dim W = 1$):* A line passing through the origin, namely $op("span")(bf(v)) = {c bf(v) | c in RR}$
  for some nonzero vector $bf(v)$ in $RR^3$.
- *Dimension $2$ ($dim W = 2$):* A plane passing through the origin, namely $op("span")(bf(v)_1, bf(v)_2)$
  for two linearly independent vectors $bf(v)_1$ and $bf(v)_2$ in $RR^3$.
- *Dimension $3$ ($dim W = 3$):* The entire space $RR^3$, by @propn-50-off-basis.

Notice that every subspace must contain the zero vector $bf(0)$ (scale a vector in the subspace by $0$),
so a line or plane that misses the origin is never a subspace.
For instance, the shifted plane $x + y + z = 1$ is not a subspace, whereas the plane $x + y + z = 0$ is.

#figure(
  image("/figures/subspaces-r3.svg", width: auto),
  caption: [The four types of subspaces of $RR^3$: the origin (zero-dimensional),
    a line through the origin (one-dimensional), a plane through the origin (two-dimensional),
    and all of $RR^3$ (three-dimensional).],
) <fig-subspaces-r3>

== Completion of bases

Subspaces behave nicely with respect to bases.

#thm[Basis completion][
  Let $V$ be an $n$-dimensional space.
  Let $V'$ be a $k$-dimensional subspace of $V$, with basis $bf(v)_1$, ..., $bf(v)_k$.
  Then we can choose $n-k$ additional vectors $bf(v)_(k+1)$, ..., $bf(v)_n$ in $V$
  such that the $n$ vectors collectively form a basis of $V$.
] <thm-basis-completion>

#proof[of @thm-basis-completion][
  We add vectors greedily, one at a time, starting from the linearly independent set
  $S_k = {bf(v)_1, ..., bf(v)_k}$.
  If $S_k$ already spans $V$, then $k = n$ by @thm-dimension and we are done.
  Otherwise, some vector $bf(v)_(k+1)$ in $V$ lies outside $op("span")(S_k)$.
  We claim that the larger set $S_(k+1) = {bf(v)_1, ..., bf(v)_k, bf(v)_(k+1)}$
  remains linearly independent.
  Indeed, in a linear relation
  $ c_1 bf(v)_1 + dots.c + c_k bf(v)_k + c_(k+1) bf(v)_(k+1) = bf(0), $
  the scalar $c_(k+1)$ must equal $0$; otherwise, we could divide by $c_(k+1)$ and write $bf(v)_(k+1)$
  as a linear combination of $bf(v)_1$, ..., $bf(v)_k$, contradicting our choice of $bf(v)_(k+1)$.
  With $c_(k+1) = 0$, the remaining coefficients $c_1, ..., c_k$ all vanish
  because $S_k$ is linearly independent.

  Repeating this greedy step adds one vector at a time while preserving linear independence.
  By @thm-steinitz, a linearly independent subset of $V$ can contain at most $n$ vectors,
  so the procedure must stop with a spanning, linearly independent set (a basis of $V$).
  By @thm-dimension, this final basis contains exactly $n$ vectors,
  meaning that we have added $n - k$ new vectors $bf(v)_(k+1)$, ..., $bf(v)_n$.
]

== Direct sums

Let's return to the quadratic polynomial example
$ PP_2 = {a x^2 + b x + c | a, b, c in RR}. $
You may have noticed that the $x^2$, $x$, and $1$ terms do not interact with one another.
They live in three separate one-dimensional subspaces:
$
  RR x^2 &:= {a x^2 | a in RR}, \
  RR x &:= {b x | b in RR}, \
  RR &:= {c | c in RR}.
$
Every element of $PP_2$ can be written _uniquely_ as the sum of one element from each of these three subspaces.
This motivates us to write
$ PP_2 = RR x^2 plus.o RR x plus.o RR. $
The concept that captures this decomposition formally is the *direct sum*.

#defn[Direct sum of subspaces][
  Let $V$ be a vector space, and let $V_1$ and $V_2$ be subspaces of $V$.
  We write $V = V_1 plus.o V_2$ and say that $V$ is the *direct sum* of $V_1$ and $V_2$
  if every vector $bf(v)$ in $V$ can be written _uniquely_ in the form
  $ bf(v) = bf(v)_1 + bf(v)_2, $
  where $bf(v)_1 in V_1$ and $bf(v)_2 in V_2$.
]

#example(title: [The plane $RR^2$ as the direct sum of the $x$- and $y$-axes])[
  Take the vector space $RR^2 = {⟨x, y⟩ | x, y in RR}$.
  We can view $RR^2$ as the direct sum of its $x$-axis and $y$-axis:
  $ X = {⟨x, 0⟩ | x in RR} #h(1.5em) "and" #h(1.5em) Y = {⟨0, y⟩ | y in RR}. $
  Every vector $⟨x, y⟩$ splits uniquely as $⟨x, 0⟩ + ⟨0, y⟩$, so $RR^2 = X plus.o Y$.
]

Just as "unique linear combination" splits into spanning and linear independence in @propn-basis-iff,
the uniqueness requirement in a direct sum splits into two concrete checks.

#propn[Criterion for a direct sum][
  Let $V_1$ and $V_2$ be subspaces of a vector space $V$.
  Then $V = V_1 plus.o V_2$ if and only if both of the following conditions hold:
  - Every vector in $V$ can be written as $bf(v)_1 + bf(v)_2$, where $bf(v)_1 in V_1$ and $bf(v)_2 in V_2$.
  - The intersection $V_1 inter V_2$ contains only the zero vector; that is, $V_1 inter V_2 = {bf(0)}$.
] <propn-direct-sum-criterion>

#proof[
  If $V = V_1 plus.o V_2$, then the first condition holds by definition.
  Moreover, if a vector $bf(w)$ belongs to both $V_1$ and $V_2$,
  then $bf(w)$ has two decompositions of the form $bf(v)_1 + bf(v)_2$, namely $bf(w) + bf(0)$ and $bf(0) + bf(w)$.
  Uniqueness forces $bf(w) = bf(0)$, so $V_1 inter V_2 = {bf(0)}$.

  Conversely, assume that both conditions hold.
  The first condition ensures that every vector in $V$ has at least one decomposition.
  To prove uniqueness, suppose that a vector in $V$ has two decompositions
  $bf(v)_1 + bf(v)_2 = bf(v)'_1 + bf(v)'_2$, where $bf(v)_1, bf(v)'_1 in V_1$ and $bf(v)_2, bf(v)'_2 in V_2$.
  Rearranging gives $bf(v)_1 - bf(v)'_1 = bf(v)'_2 - bf(v)_2$.
  The left-hand side lies in $V_1$ and the right-hand side lies in $V_2$,
  so this common vector lies in $V_1 inter V_2 = {bf(0)}$.
  Therefore $bf(v)_1 = bf(v)'_1$ and $bf(v)_2 = bf(v)'_2$, which proves uniqueness.
]

The same idea extends to a finite number of subspaces $V_1$, ..., $V_k$ of a vector space $V$:
we write
$ V = V_1 plus.o V_2 plus.o dots.c plus.o V_k $
if every vector in $V$ can be written uniquely as $bf(v)_1 + dots.c + bf(v)_k$,
where $bf(v)_i in V_i$ for each index $i = 1, ..., k$.
(In particular, our motivating decomposition $PP_2 = RR x^2 plus.o RR x plus.o RR$ is a three-way direct sum.)
Whenever $V$ is finite-dimensional and $V = V_1 plus.o dots.c plus.o V_k$,
joining bases of $V_1$, ..., $V_k$ yields a basis of $V$ (a quick check we leave to you), so dimensions add:
$ dim(V_1 plus.o dots.c plus.o V_k) = dim V_1 + dots.c + dim V_k. $

#warning[
  For three or more subspaces that together span $V$, checking only pairwise intersections ($V_i inter V_j = {bf(0)}$ for $i != j$)
  is _not_ enough to guarantee a direct sum.
  For instance, in $RR^2$, take the $x$-axis $L_1$, the $y$-axis $L_2$, and the diagonal line $L_3$ where $y = x$.
  Every pair of these lines meets only at $bf(0)$, yet the vector $⟨1, 1⟩$ can be written as both
  $⟨1, 0⟩ + ⟨0, 1⟩ + ⟨0, 0⟩$ and $⟨0, 0⟩ + ⟨0, 0⟩ + ⟨1, 1⟩$.
]

== Exercises

#exer[
  For each set $S$ of vectors in $RR^3$, determine whether $op("span")(S)$ is a point, a line,
  a plane, or all of $RR^3$, and give its dimension:
  #set enum(numbering: "(a)")
  + $S = {⟨1, 2, -1⟩, ⟨-2, -4, 2⟩}$.
  + $S = {⟨1, 2, -1⟩, ⟨0, 1, 3⟩}$.
  + $S = {⟨1, 2, -1⟩, ⟨0, 1, 3⟩, ⟨2, 5, 1⟩}$.
  + $S = {⟨1, 0, 1⟩, ⟨0, 1, 1⟩, ⟨1, 1, 0⟩}$.
]

#exer[
  In $RR^3$, let $W = op("span")(⟨1, 1, 0⟩, ⟨0, 1, 1⟩)$.
  For each of the vectors $⟨3, 5, 2⟩$ and $⟨1, 0, 1⟩$, decide whether it belongs to $W$.
  Then find a linear equation $a x + b y + c z = 0$ (with real coefficients $a$, $b$, and $c$) whose solution set is $W$.
]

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
      $S$ is subspace $<==>$ $S$ is $op("span")(S)$.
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
  - Show that the odd polynomials in $PP_(100)$ form a subspace $V_1$, and compute $deg V_1$.
  - Show that the even polynomials in $PP_(100)$ form a subspace $V_2$, and compute $deg V_2$.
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
