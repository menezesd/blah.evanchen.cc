#import "@local/evan:1.0.0":*

= Practical determinant calculation <ch-compdet>

== The impractical Leibniz formula for the determinant

In @ch-dets, we computed the determinant of a $2 times 2$ matrix (two terms)
and a $3 times 3$ matrix (six terms) by expanding the wedge product
$ T(bf(e)_1) and T(bf(e)_2) and dots.c and T(bf(e)_n) $
of the corresponding linear map $T : RR^n -> RR^n$ into basis terms.
What happens for an arbitrary $n times n$ matrix $M = (a_(i j))$ encoding $T : RR^n -> RR^n$?

In the $j$th column, we have $T(bf(e)_j) = sum_(i=1)^n a_(i j) bf(e)_i$.
When we expand the product of these $n$ sums by distributivity, we obtain $n^n$ terms.
Just as in @ch-wedge, every term that picks the same basis vector $bf(e)_i$ twice vanishes.
The surviving terms correspond precisely to *permutations* (rearrangements) of ${1, 2, ..., n}$:
each permutation $sigma$ assigns to each column $j$ a row $sigma(j)$ with no two columns sharing a row, yielding
$ a_(sigma(1), 1) a_(sigma(2), 2) dots.c a_(sigma(n), n) thin (bf(e)_(sigma(1)) and bf(e)_(sigma(2)) and dots.c and bf(e)_(sigma(n))). $
Sorting the indices $sigma(1), ..., sigma(n)$ back into increasing order $1, 2, ..., n$
multiplies the wedge by $op("sgn")(sigma) := (-1)^("number of swaps")$,
called the *sign* of the permutation $sigma$.
(You can verify---for instance, by counting inverted pairs $i < j$ with $sigma(i) > sigma(j)$---that whether the number of swaps is even or odd depends only on $sigma$,
not on how you make the swaps.)
Collecting all $n!$ permutations produces the *Leibniz formula*:
$ det M = sum_(sigma) op("sgn")(sigma) thin a_(sigma(1), 1) a_(sigma(2), 2) dots.c a_(sigma(n), n). $

This formula is theoretically clean, and it immediately implies a useful symmetry:
taking the *transpose* $M^top$ (flipping $M$ across its main diagonal, so $(M^top)_(i j) = a_(j i)$)
leaves the determinant unchanged.

#propn[Transpose invariance][
  For every square matrix $M$, we have $det(M^top) = det(M)$.
] <propn-det-transpose>

#proof[
  Write $M = (a_(i j))$ as an $n times n$ matrix, so $(M^top)_(i j) = a_(j i)$.
  In the Leibniz formula for $det(M^top)$, the summand for a permutation $sigma$ is
  $op("sgn")(sigma) product_(j=1)^n a_(j, sigma(j))$.
  Reindexing the product by setting $i = sigma(j)$ (so $j = sigma^(-1)(i)$) turns this term into
  $op("sgn")(sigma) product_(i=1)^n a_(sigma^(-1)(i), i)$.
  Because reversing a sequence of swaps that sorts $sigma$ into increasing order yields an equal-length
  sequence of swaps that sorts $sigma^(-1)$, we have $op("sgn")(sigma^(-1)) = op("sgn")(sigma)$.
  As $sigma$ runs over all permutations of ${1, ..., n}$, so does $sigma^(-1)$,
  so the sums for $det(M^top)$ and $det(M)$ have the same summands.
]

For numerical computation, however, the Leibniz formula is a disaster.
Because there are $n!$ permutations of ${1, ..., n}$, the number of terms grows catastrophically:

- For $n = 3$, there are $3! = 6$ terms (tedious by hand).
- For $n = 5$, there are $5! = 120$ terms (unusable by hand).
- For $n = 10$, there are $10! = 3,628,800$ terms.
- For $n = 20$, there are $20! approx 2.43 times 10^(18)$ terms---even a computer adding one billion
  terms per second would spend more than $77$ years on a single $20 times 20$ matrix!

We clearly need a smarter method.

== Practical determinants using row and column operations

Our wedge product definition hands us the exact tool we need.
Write the columns of an $n times n$ matrix $M$ as $bf(c)_1, bf(c)_2, ..., bf(c)_n$ in $RR^n$, so that
$ bf(c)_1 and bf(c)_2 and dots.c and bf(c)_n = (det M)(bf(e)_1 and bf(e)_2 and dots.c and bf(e)_n). $
Watch what each of the three elementary column operations does to this wedge product:

#propn[How column operations affect the determinant][
  Let $M$ be an $n times n$ matrix with columns $bf(c)_1, ..., bf(c)_n$.
  1. *Adding a multiple of one column to another:*
     Replacing column $bf(c)_j$ with $bf(c)_j + r bf(c)_i$ (for $i != j$ and every scalar $r$)
     *does not change* $det M$.
  2. *Swapping two columns:*
     Swapping columns $bf(c)_i$ and $bf(c)_j$ (for $i != j$) *multiplies $det M$ by $-1$*.
  3. *Scaling a column:*
     Multiplying column $bf(c)_i$ by a scalar $r$ *multiplies $det M$ by $r$*.
] <propn-det-col-ops>

#proof[
  Each rule is a one-line consequence of the wedge product axioms:
  1. By distributivity and the scaling axiom, replacing $bf(c)_j$ with $bf(c)_j + r bf(c)_i$ adds
     $r (bf(c)_1 and dots.c and bf(c)_i and dots.c and bf(c)_i and dots.c and bf(c)_n)$,
     which equals $0$ because $bf(c)_i$ appears twice.
  2. Swapping two factors in a wedge product negates it by anticommutativity.
  3. By the scaling axiom, scaling a single factor by $r$ scales the entire wedge product by $r$.
]

By @propn-det-transpose, rows of $M$ are simply columns of $M^top$,
so the same three rules hold for *row operations*:

- Adding a multiple of one row to another row leaves $det M$ unchanged.
- Swapping two rows negates $det M$.
- Scaling a row by a scalar $r$ multiplies $det M$ by $r$.

Why are these operations so powerful?
Because row and column operations let us turn $M$ into a *triangular matrix*---one in which every entry
below the main diagonal (or every entry above it) is $0$---whose determinant is effortless to read off.

#propn[Determinant of a triangular matrix][
  If an $n times n$ matrix $M = (a_(i j))$ is upper triangular (all entries below the main diagonal are $0$)
  or lower triangular (all entries above the main diagonal are $0$),
  then $det M$ equals the product of its diagonal entries $a_(11) a_(22) dots.c a_(n n)$.
] <propn-det-triangular>

#proof[
  Suppose that $M$ is upper triangular.
  Then its first two columns are $bf(c)_1 = a_(11) bf(e)_1$ and
  $bf(c)_2 = a_(12) bf(e)_1 + a_(22) bf(e)_2$, and in general its $j$th column is
  $bf(c)_j = a_(1 j) bf(e)_1 + dots.c + a_(j-1, j) bf(e)_(j-1) + a_(j j) bf(e)_j$.
  When we expand the wedge product $bf(c)_1 and bf(c)_2 and dots.c and bf(c)_n$ from left to right,
  each off-diagonal term $a_(i j) bf(e)_i$ with $i < j$ repeats a basis vector already present in
  $bf(e)_1 and dots.c and bf(e)_(j-1)$ and drops out.
  Only the diagonal terms survive, leaving
  $ bf(c)_1 and dots.c and bf(c)_n = (a_(11) a_(22) dots.c a_(n n)) (bf(e)_1 and dots.c and bf(e)_n), $
  so $det M = a_(11) a_(22) dots.c a_(n n)$.
  If $M$ is lower triangular, apply @propn-det-transpose to the upper-triangular matrix $M^top$.
]

#recipe(title: [Computing a determinant by elimination])[
  To compute $det M$ for an $n times n$ matrix $M$:
  1. Use row operations (or column operations) to clear all entries below the main diagonal,
     keeping track of every row swap (multiply by $-1$) and every scaling of a row by a nonzero scalar $r$ (divide by $r$ at the end).
     Adding multiples of one row to another costs nothing.
  2. Once the matrix is upper triangular, multiply its diagonal entries together
     and adjust for the sign flips and scalings you recorded.
]

#sample[
  Compute $det M$ for
  $ M = mat(2, 4, 6; 1, 3, 5; 3, 7, 14). $
]

#soln[
  We clear the entries below the diagonal using row operations (writing $R_i$ for row $i$):
  - First, swap $R_1$ and $R_2$ to put a convenient $1$ in the top-left corner (this swap flips the sign):
    $ det M = - detmat(1, 3, 5; 2, 4, 6; 3, 7, 14). $
  - Subtract $2 R_1$ from $R_2$, and subtract $3 R_1$ from $R_3$ (no change to the determinant):
    $ det M = - detmat(1, 3, 5; 0, -2, -4; 0, -2, -1). $
  - Subtract $R_2$ from $R_3$ (again, no change to the determinant):
    $ det M = - detmat(1, 3, 5; 0, -2, -4; 0, 0, 3). $
  The matrix is now upper triangular, so by @propn-det-triangular,
  $ det M = -(1 dot (-2) dot 3) = #boxed[$ 6 $]. #qedhere $
]

Even for a $20 times 20$ matrix, elimination uses only a few thousand arithmetic operations
(for an $n times n$ matrix, proportional to $n^3$ instead of $n!$), taking microseconds on a laptop rather than $77$ years.
We will study row reduction systematically in Phase III.

#remark(title: [Remark: Cofactor expansion])[
  You may have seen *cofactor (Laplace) expansion* in school.
  Expanding an $n times n$ matrix $M = (a_(i j))$ along column $j$ gives
  $ det M = sum_(i=1)^n (-1)^(i+j) a_(i j) det M_(i j), $
  where $M_(i j)$ is the $(n-1) times (n-1)$ submatrix obtained by deleting row $i$ and column $j$
  (an analogous formula holds along each row $i$).
  This formula follows directly by splitting the $j$th column $bf(c)_j = sum_(i=1)^n a_(i j) bf(e)_i$ in the wedge product.
  Cofactor expansion is handy when a row or column contains almost all zeros,
  but for dense matrices it still takes roughly $n!$ operations, so elimination is far faster in general.
]

== Exercises

#exer[
  Let $M$ be an $n times n$ matrix whose entries are all digits in ${0,1,...,9}$.
  Suppose each of the $n$ rows, when read as an $n$-digit decimal number,
  gives a multiple of $d$, for some positive integer $d$.
  Show that $det M$ is a multiple of $d$.

  (For example, if $d=163$, then one choice of $M$ might be $M = mat(3,2,6;4,8,9;8,1,5)$,
  since $326$, $489$, and $815$ are all multiples of $d$.
  Indeed, $det M = -163$.)
]

#exerstar[Cauchy-Binet formula][
  Let $n >= s >= 1$ be integers,
  and let $A$ and $B$ be an $s times n$ matrix and $n times s$ matrix, respectively.
  (Hence $A B$ is an $s times s$ matrix.)
  For any subset $S subset.eq {1, 2, ..., n}$ with $|S| = s$,
  we let $A_S$ be the $s times s$ submatrix of $A$ of the rows with indices in $S$
  and let $B_S$ be the $s times s$ submatrix of $B$ of the columns with indices in $S$.
  Prove that
  $ det(A B) = sum_(|S| = s) det A_S det B_S. $
]
