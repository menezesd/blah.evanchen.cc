#import "@local/evan:1.0.0":*

= Echelon form <ch-echelon>

In the previous chapter, we solved linear systems in high-school style, without mentioning vector spaces or matrices.
Now we reconnect Gaussian elimination to the abstract language of Phase II: kernels, images, ranks, and inverses of linear maps.
The underlying theory of linear equations $T(bf(v)) = bf(b)$ works for _every_ linear map $T$ between abstract vector spaces, with no coordinates in sight.
Only when we want to crunch actual numbers do we pick ordered bases, encode the map $T$ as a matrix,
and put it into *echelon form*.

== Linear equations and the structure of solutions

Given a linear map $T : V -> W$ and a target vector $bf(b)$ in $W$,
consider the linear equation
$ T(bf(v)) = bf(b) $
for an unknown vector $bf(v)$ in $V$.
When $bf(b) = bf(0)$, we call the equation *homogeneous*; its solution set is literally $ker T$.

For a general target $bf(b)$ in $W$, the equation $T(bf(v)) = bf(b)$ has at least one solution
if and only if $bf(b) in op("im") T$.
When a solution exists, the entire solution set is just a shifted copy of $ker T$:

#propn[Structure of solutions to $T(bf(v)) = bf(b)$][
  Let $T : V -> W$ be a linear map and let $bf(b)$ be a vector in $W$.
  Suppose that $bf(v)_0$ in $V$ is a particular solution satisfying $T(bf(v)_0) = bf(b)$.
  Then a vector $bf(v)$ in $V$ satisfies $T(bf(v)) = bf(b)$ if and only if $bf(v) - bf(v)_0 in ker T$.
  Equivalently, the full solution set is
  $ { bf(v)_0 + bf(h) | bf(h) in ker T }. $
] <propn-affine-solutions>

#proof[
  Since $T(bf(v)_0) = bf(b)$, linearity of $T$ and the definition of the kernel give
  $ T(bf(v)) = bf(b) <==> T(bf(v)) = T(bf(v)_0) <==> T(bf(v) - bf(v)_0) = bf(0) <==> bf(v) - bf(v)_0 in ker T. $
  Writing $bf(h) := bf(v) - bf(v)_0$, this equivalence says precisely that $bf(v) = bf(v)_0 + bf(h)$ for some vector $bf(h)$ in $ker T$.
]

@propn-affine-solutions immediately pins down the "common sense" we noticed on the three $pi$-digit systems in @sec-instincts,
where a system of $m$ linear equations in $n$ unknowns encodes a map $T : V -> W$ between finite-dimensional spaces ($V = RR^n$, $W = RR^m$):
- *More variables than equations ($dim V > dim W$):*
  By @thm-rank-nullity, $dim ker T = dim V - rank(T) >= dim V - dim W >= 1$,
  so a consistent equation never has a unique solution.
- *Equal dimensions ($dim V = dim W$):*
  By @cor-det-nonzero, $T$ is an isomorphism if and only if its matrix relative to a choice of bases for $V$ and $W$ has nonzero determinant;
  when it does, $T(bf(v)) = bf(b)$ has a unique solution for every vector $bf(b)$ in $W$.
- *Fewer variables than equations ($dim V < dim W$):*
  Here $dim op("im") T = rank(T) <= dim V < dim W$, so $op("im") T$ is a proper subspace of $W$,
  and most targets $bf(b)$ in $W$ lie outside $op("im") T$ (leaving no solution).

There is one more basis-free observation that powers every elimination method:

#propn[Post-composing with an isomorphism preserves solutions][
  Let $T : V -> W$ be a linear map, let $bf(b)$ be a vector in $W$,
  and let $E : W -> W$ be an isomorphism.
  Then the equation $(E compose T)(bf(v)) = E(bf(b))$ has the same solution set as $T(bf(v)) = bf(b)$.
  In particular, $ker(E compose T) = ker T$.
] <propn-left-iso-preserve>

#proof[
  Let $bf(v)$ be a vector in $V$.
  If $T(bf(v)) = bf(b)$, then applying $E$ to both sides gives $E(T(bf(v))) = E(bf(b))$.
  Conversely, because $E$ is an isomorphism, it has an inverse $E^(-1) : W -> W$;
  applying $E^(-1)$ to both sides of $E(T(bf(v))) = E(bf(b))$ recovers $T(bf(v)) = bf(b)$.
  Setting $bf(b) = bf(0)$ (so that $E(bf(b)) = bf(0)$) yields $ker(E compose T) = ker T$.
]

The idea behind Gaussian elimination is to pick a sequence of simple isomorphisms $E_1, E_2, ..., E_s$
of the codomain $W$ that simplify the map $T$ until the equation
$ (E_s compose dots.c compose E_1 compose T)(bf(v)) = (E_s compose dots.c compose E_1)(bf(b)) $
can be solved by inspection.

== Elementary row operations in coordinates

To carry out this simplification numerically, we commit to ordered bases for $V$ and $W$,
reducing our problem to a matrix equation $A bf(x) = bf(b)$ with an $m times n$ matrix $A$,
an unknown vector $bf(x) = ⟨x_1, ..., x_n⟩$ in $RR^n$, and a target $bf(b)$ in $RR^m$.
(Everything in this section works identically over $CC$, $QQ$, or $FF_2$,
but it _does_ depend on choosing ordered bases so that we have explicit rows and columns to manipulate.)

To avoid copying the variable names $x_1, ..., x_n$ over and over,
we glue $bf(b)$ onto the right side of $A$ to form the *augmented matrix* $[A | bf(b)]$.
For example, the system
$
  x_1 + 2 x_2 - x_3 + 3 x_4 &= 5 \
  2 x_1 + 4 x_2 + x_3 + 9 x_4 &= 13 \
  x_1 + 2 x_2 + 2 x_3 + 6 x_4 &= 8
$
is encoded by
$ mat(1, 2, -1, 3, 5; 2, 4, 1, 9, 13; 1, 2, 2, 6, 8; augment: #4). $

Writing $R_i$ for the $i$th row of $[A | bf(b)]$, the three *elementary row operations* correspond
to left-multiplying by particularly simple invertible $m times m$ matrices:

1. *Row swap:* Exchange two rows (written $R_i <-> R_j$).
2. *Row scaling:* Multiply a row by a _nonzero_ scalar $c$ (written $R_i <- c R_i$).
3. *Row replacement:* Add a scalar multiple $c R_j$ of one row to a different row $R_i$ (written $R_i <- R_i + c R_j$, with $i != j$).

Because each operation is reversible (swapping back, dividing by $c$, or subtracting $c R_j$),
it encodes an isomorphism $RR^m -> RR^m$.
By @propn-left-iso-preserve, row operations never change the solution set of $A bf(x) = bf(b)$,
never change $ker A$, and never change which linear combinations of the columns of $A$ sum to $bf(0)$.

== Gaussian elimination and echelon form

Call the first (leftmost) nonzero entry of a nonzero row its *leading entry* or *pivot*.
Our goal is to use elementary row operations to put the matrix into a staircase shape---called
*echelon form*---defined by two conditions:
1. Every all-zero row sits at the bottom.
2. For every nonzero row after the first, its pivot lies strictly to the right of the pivot in the row above it.

Columns of $A$ that contain a pivot are *pivot columns* (corresponding to *pivot variables*);
the remaining columns of $A$ are *free columns* (corresponding to *free variables*).
If you go one step further---scaling every pivot to $1$ and clearing all nonzero entries _above_
each pivot as well as below it---then each pivot variable appears in only one equation,
so you can read off every solution immediately without separate back-substitution.

#sample[
  Solve the $3 times 4$ system from the previous section by Gaussian elimination:
  $ mat(1, 2, -1, 3, 5; 2, 4, 1, 9, 13; 1, 2, 2, 6, 8; augment: #4). $
]

#soln[
  We work left to right, clearing below each pivot first and then clearing above each pivot:

  1. Use the top-left pivot $1$ to clear column $1$ below it (via $R_2 <- R_2 - 2 R_1$ and $R_3 <- R_3 - R_1$):
     $ mat(1, 2, -1, 3, 5; 0, 0, 3, 3, 3; 0, 0, 3, 3, 3; augment: #4). $
  2. Column $2$ has only zeros below row $1$, so we move to column $3$, where row $2$ has pivot $3$.
     Clear below it (via $R_3 <- R_3 - R_2$) and scale the pivot to $1$ (via $R_2 <- (1 slash 3) R_2$):
     $ mat(1, 2, -1, 3, 5; 0, 0, 1, 1, 1; 0, 0, 0, 0, 0; augment: #4). $
     The matrix is now in echelon form.
  3. Clear _above_ the pivot in column $3$ (via $R_1 <- R_1 + R_2$) so that each pivot variable is isolated:
     $ mat(1, 2, 0, 4, 6; 0, 0, 1, 1, 1; 0, 0, 0, 0, 0; augment: #4). $

  The pivot columns are columns $1$ and $3$ (variables $x_1$ and $x_3$);
  the free columns are columns $2$ and $4$ (variables $x_2$ and $x_4$).
  Translating the two nonzero rows back into equations gives
  $ x_1 &= 6 - 2 x_2 - 4 x_4, \
    x_3 &= 1 - x_4. $
  Setting the free variables to arbitrary real parameters $x_2 = s$ and $x_4 = t$
  yields the complete parametric solution:
  $ vec(x_1, x_2, x_3, x_4) = vec(6, 0, 1, 0) + s vec(-2, 1, 0, 0) + t vec(-4, 0, -1, 1). $
  Notice @propn-affine-solutions in full color:
  the vector $⟨6, 0, 1, 0⟩$ is a particular solution, and the two vectors
  $⟨-2, 1, 0, 0⟩$ and $⟨-4, 0, -1, 1⟩$ form a basis of $ker A$. #qedhere
]

What does an _inconsistent_ system look like after elimination?
If a pivot lands in the augmented right-hand column---producing a row $[0, 0, dots.c, 0 | c]$ with $c != 0$---then
that row translates to the impossible equation $0 = c$, certifying that $bf(b) in.not op("im") A$ and that no solution exists.

== Extracting kernels, images, rank, and inverses

Because row operations encode an isomorphism $RR^m -> RR^m$ applied on the left,
putting a matrix $A$ into echelon form computes its rank, kernel, and column space in a single pass.

#recipe(title: [Reading off $ker A$, $op("im") A$, and $rank(A)$ from elimination])[
  Let $A$ be an $m times n$ matrix, and reduce $A$ by row operations to an echelon form $U = E A$ with $r$ pivots,
  where $E : RR^m -> RR^m$ is the corresponding isomorphism.
  - *Basis of $ker A$:* Solve $U bf(x) = bf(0)$ by writing each pivot variable in terms of the $n - r$
    free variables (clearing above pivots first makes this step effortless).
    Setting each free variable in turn to $1$ and the remaining free variables to $0$ yields $n - r$
    linearly independent vectors that form a basis of $ker A$.
    (If $r = n$, then there are no free variables and $ker A = {bf(0)}$.)
  - *Rank:* By @thm-rank-nullity, $rank(A) = n - dim ker A = n - (n - r) = r$, the number of pivots.
  - *Basis of $op("im") A$:* Select the $r$ columns of the _original_ matrix $A$ sitting in the pivot
    positions of $U$.
    The pivot columns of $U$ are linearly independent by the staircase of zeros below each pivot,
    and because $E$ is an isomorphism, the corresponding columns of $A$ are linearly independent as well;
    since there are $r = dim op("im") A$ of them, @propn-50-off-basis guarantees that they form a basis of $op("im") A$.
]

#warning(title: [Warning: Use the ORIGINAL columns of $A$ for $op("im") A$!])[
  Applying an isomorphism $E$ on the left maps $op("im") A$ to $E(op("im") A)$,
  which generally _changes_ the subspace inside $RR^m$.
  In our $3 times 4$ sample above, the pivot columns are columns $1$ and $3$:
  - Columns $1$ and $3$ of the eliminated matrix are $⟨1, 0, 0⟩$ and $⟨0, 1, 0⟩$,
    which span the horizontal plane $z = 0$.
  - Columns $1$ and $3$ of the _original_ matrix $A$ are $⟨1, 2, 1⟩$ and $⟨-1, 1, 2⟩$,
    which span the true column space $op("im") A$---a tilted plane in $RR^3$ distinct from the plane $z = 0$.

  Elimination tells you _which_ columns are linearly independent; always grab those columns from the original matrix $A$.
]

Gaussian elimination also computes the inverse $A^(-1)$ of an invertible $n times n$ matrix $A$.
Remember: for each $j = 1, ..., n$, the $j$th column of $A^(-1)$ is the unique vector $bf(x)_j$ satisfying $A bf(x)_j = bf(e)_j$.
Rather than solving $n$ separate linear systems, we augment $A$ with the full identity matrix $I_n$
and eliminate all $n$ right-hand sides simultaneously.
When the left block reaches $I_n$, the product $E$ of the corresponding elementary matrices satisfies $E A = I_n$,
meaning $E = A^(-1)$, so the right block $E I_n$ automatically displays $A^(-1)$.

#recipe(title: [Computing $A^(-1)$ by elimination])[
  Let $A$ be an $n times n$ matrix.
  Form the $n times 2n$ block matrix $[A | I_n]$ and apply elementary row operations to turn the left half into $I_n$.
  - If the left half reaches $I_n$, then the right half is $A^(-1)$, symbolized by $[A | I_n] ~> [I_n | A^(-1)]$.
  - If elimination produces a row of zeros on the left (fewer than $n$ pivots),
    then $rank(A) < n$ and $A$ is _not_ invertible.
]

#sample[
  Compute the inverse of
  $ A = mat(1, 2, 1; 2, 5, 3; 1, 3, 3). $
]

#soln[
  Form $[A | I_3]$ and eliminate until the left half becomes $I_3$:
  $ mat(1, 2, 1, 1, 0, 0; 2, 5, 3, 0, 1, 0; 1, 3, 3, 0, 0, 1; augment: #3)
    &~> mat(1, 2, 1, 1, 0, 0; 0, 1, 1, -2, 1, 0; 0, 1, 2, -1, 0, 1; augment: #3)
      #h(1.2em) (R_2 <- R_2 - 2 R_1, #h(0.5em) R_3 <- R_3 - R_1) \
    &~> mat(1, 2, 1, 1, 0, 0; 0, 1, 1, -2, 1, 0; 0, 0, 1, 1, -1, 1; augment: #3)
      #h(1.2em) (R_3 <- R_3 - R_2) \
    &~> mat(1, 2, 0, 0, 1, -1; 0, 1, 0, -3, 2, -1; 0, 0, 1, 1, -1, 1; augment: #3)
      #h(1.2em) (R_2 <- R_2 - R_3, #h(0.5em) R_1 <- R_1 - R_3) \
    &~> mat(1, 0, 0, 6, -3, 1; 0, 1, 0, -3, 2, -1; 0, 0, 1, 1, -1, 1; augment: #3)
      #h(1.2em) (R_1 <- R_1 - 2 R_2). $
  Reading off the right half gives
  $ A^(-1) = #boxed[$ mat(6, -3, 1; -3, 2, -1; 1, -1, 1) $]. $
  You can check your arithmetic in five seconds by verifying that $A A^(-1) = I_3$. #qedhere
]

== Exercises

#exer[
  Use Gaussian elimination to describe the full solution set of the linear system encoded by each augmented matrix:
  #set enum(numbering: "(a)")
  + $mat(1, 1, 1, 6; 1, 2, 3, 14; 1, 4, 9, 36; augment: #3)$.
  + $mat(1, -2, 1, 2, 4; 2, -4, 3, 7, 11; -1, 2, 0, 1, -1; augment: #4)$.
  + $mat(1, 2, 3, 1; 2, 5, 7, 2; 1, 3, 4, 5; augment: #3)$.
]

#exer[
  For the $3 times 5$ matrix
  $ A = mat(1, 3, 1, 2, 4; 2, 6, 3, 7, 11; -1, -3, 0, 1, -1), $
  put $A$ into echelon form, find a basis for $ker A$, find a basis for $op("im") A$,
  and verify @thm-rank-nullity.
]

#exer[
  Use elimination on $[M | I_3]$ to find the inverse of
  $ M = mat(1, 0, 2; 2, 1, 3; 0, 1, -2), $
  and check your answer by computing the product $M M^(-1)$.
]

#exer[
  Find all values of the real parameter $k$ for which the system
  $
    x + y + k z &= 1 \
    x + k y + z &= 1 \
    k x + y + z &= 1
  $
  has (a) a unique solution, (b) infinitely many solutions, or (c) no solution.
]

#exer[
  Explain why every invertible $n times n$ matrix can be written as a product of elementary matrices
  (matrices obtained by performing a single elementary row operation on $I_n$).
  Use this factorization to give a second proof of @thm-det-mult for matrices.
]
