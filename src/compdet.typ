#import "@local/evan:1.0.0":*

= Practical determinant calculation <ch-compdet>

== The impractical Leibniz formula for the determinant

#todo[impracticality of the Leibniz formula]

== Practical determinants using row and column operations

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
  and let $A$ and $B$ be an $s times n$ matrix and an $n times s$ matrix, respectively.
  (Hence $A B$ is an $s times s$ matrix.)
  For any subset $S subset.eq {1, 2, ..., n}$ with $abs(S) = s$,
  we let $A_S$ be the $s times s$ submatrix of $A$ of the columns with indices in $S$
  and let $B_S$ be the $s times s$ submatrix of $B$ of the rows with indices in $S$.
  Prove that
  $ det(A B) = sum_(abs(S) = s) det A_S det B_S. $
]
