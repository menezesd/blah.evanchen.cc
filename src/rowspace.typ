#import "@local/evan:1.0.0":*

= The row space <ch-rowspace>

Back in Phase II, we gave a prominent role to the _columns_ of an $m times n$ matrix $A$:
their span is the image (or column space) $op("im") A subset.eq RR^m$,
and its dimension is $rank(A)$.
We barely mentioned the _rows_ of $A$.
Why did we wait until Phase V to introduce the row space?

Because once $RR^n$ carries the dot product, the equation $A bf(x) = bf(0)$ has a crisp geometric meaning:
each entry of $A bf(x)$ equals the dot product between a _row_ of $A$ and $bf(x)$,
so $bf(x) in ker A$ says literally that *$bf(x)$ is perpendicular to every row of $A$*!
That single geometric observation unlocks the *four fundamental subspaces* of a matrix
and gives a five-line proof of the famous miracle that row rank always equals column rank.

== The transpose and the row space

Recall from @ch-compdet that for an $m times n$ matrix $A$, its *transpose* $A^top$
is the $n times m$ matrix obtained by flipping $A$ across its main diagonal:
$(A^top)_(j i) := A_(i j)$.
In particular, the _rows_ of $A$ become the _columns_ of $A^top$.

#defn[Row space][
  Let $A$ be an $m times n$ matrix.
  The *row space* of $A$, denoted $op("row") A$, is the subspace of $RR^n$ spanned by the $m$ rows of $A$
  (viewed as column vectors in $RR^n$).
  Equivalently,
  $ op("row") A = op("im")(A^top) subset.eq RR^n. $
]

The transpose interacts with the dot product via a fundamental symmetry:

#propn[The transpose shifts across the dot product][
  Let $A$ be an $m times n$ matrix.
  For every vector $bf(v)$ in $RR^n$ and every vector $bf(w)$ in $RR^m$,
  $ (A bf(v)) dot bf(w) = bf(v) dot (A^top bf(w)). $
] <propn-transpose-adjoint>

#proof[
  Write $bf(v) = ⟨v_1, ..., v_n⟩$ and $bf(w) = ⟨w_1, ..., w_m⟩$.
  Expanding the left-hand side directly from the entrywise definitions of $A bf(v)$ and the dot product gives
  $ (A bf(v)) dot bf(w)
    = sum_(i=1)^m (A bf(v))_i w_i
    = sum_(i=1)^m ( sum_(j=1)^n A_(i j) v_j ) w_i
    = sum_(j=1)^n v_j ( sum_(i=1)^m (A^top)_(j i) w_i )
    = bf(v) dot (A^top bf(w)). $
  Notice that the dot product on the left lives in $RR^m$, while the one on the right lives in $RR^n$.
]

#exer[
  Use @propn-transpose-adjoint to prove that $(A B)^top = B^top A^top$
  whenever $A$ is $m times n$ and $B$ is $n times p$.
]

== Orthogonal complements

To express "$bf(x)$ is perpendicular to every row of $A$" cleanly, we introduce a piece of notation.

#defn[Orthogonal complement][
  Let $W$ be a subspace of $RR^n$.
  The *orthogonal complement* of $W$, denoted $W^perp$ (read "$W$-perp"), is the set of all vectors in $RR^n$
  that are orthogonal to every vector in $W$:
  $ W^perp := { bf(u) in RR^n | bf(u) dot bf(w) = 0 "for every" bf(w) in W }. $
]

#propn[Basic properties of $W^perp$][
  Let $W$ be a subspace of $RR^n$. Then:
  1. The set $W^perp$ is a subspace of $RR^n$.
  2. The intersection $W inter W^perp$ equals ${bf(0)}$.
] <propn-perp-basic>

#proof[
  1. First, $bf(0) in W^perp$ because $bf(0) dot bf(w) = 0$ for every $bf(w)$ in $W$.
     Moreover, if $bf(u)_1, bf(u)_2 in W^perp$ and $c in RR$, then for every $bf(w)$ in $W$,
     $(bf(u)_1 + bf(u)_2) dot bf(w) = bf(u)_1 dot bf(w) + bf(u)_2 dot bf(w) = 0 + 0 = 0$
     and $(c bf(u)_1) dot bf(w) = c (bf(u)_1 dot bf(w)) = 0$.
     Thus $W^perp$ contains $bf(0)$ and is closed under addition and scaling, so it is a subspace of $RR^n$.
  2. Both $W$ and $W^perp$ are subspaces, so $bf(0)$ lies in $W inter W^perp$.
     Conversely, if a vector $bf(v)$ lies in both $W$ and $W^perp$, then $bf(v)$ is orthogonal to itself,
     so $|bf(v)|^2 = bf(v) dot bf(v) = 0$, forcing $bf(v) = bf(0)$.
]

#example(title: [Orthogonal complement of the plane $x + y + z = 0$])[
  Let $W = {⟨x, y, z⟩ in RR^3 | x + y + z = 0}$.
  Every vector $⟨x, y, z⟩$ in $W$ satisfies $⟨1, 1, 1⟩ dot ⟨x, y, z⟩ = x + y + z = 0$,
  so the line $op("span")(⟨1, 1, 1⟩)$ lies in $W^perp$.
  In fact, every vector $⟨a, b, c⟩$ orthogonal to the basis vectors $⟨1, 0, -1⟩$ and $⟨0, 1, -1⟩$ of $W$
  satisfies $a - c = 0$ and $b - c = 0$, so $a = b = c$.
  Hence $W^perp = op("span")(⟨1, 1, 1⟩)$.
]

Now we connect orthogonal complements back to matrices.
Reading $A bf(x) = bf(0)$ one row at a time turns the kernel of a matrix into the orthogonal complement of its row space:

#thm[Kernel is orthogonal to row space][
  For every $m times n$ matrix $A$,
  $ ker A = (op("row") A)^perp #h(2em) "and" #h(2em) ker(A^top) = (op("im") A)^perp. $
] <thm-ker-row-perp>

#proof[
  Let $bf(r)_1, ..., bf(r)_m$ in $RR^n$ be the rows of $A$, and let $bf(x)$ be a vector in $RR^n$.
  The $i$th coordinate of $A bf(x)$ is $bf(r)_i dot bf(x)$, so $A bf(x) = bf(0)$ holds if and only if
  $bf(r)_i dot bf(x) = 0$ for every $i = 1, ..., m$---which is equivalent to $bf(w) dot bf(x) = 0$
  for every linear combination $bf(w)$ of the rows, that is, $bf(x) in (op("row") A)^perp$.
  (Alternatively, by @propn-transpose-adjoint, $A bf(x) = bf(0)$ if and only if $(A bf(x)) dot bf(w) = 0$
  for all $bf(w)$ in $RR^m$, if and only if $bf(x) dot (A^top bf(w)) = 0$ for all $bf(w)$ in $RR^m$,
  if and only if $bf(x) in (op("im")(A^top))^perp = (op("row") A)^perp$.)
  Replacing $A$ with $A^top$ yields the second identity.
]

== Row rank equals column rank

Here is one of the most surprising facts about matrices:
an $m times n$ matrix $A$ has $m$ rows living in $RR^n$ and $n$ columns living in $RR^m$.
A priori, the maximum number of linearly independent rows ($dim op("row") A = rank(A^top)$)
and the maximum number of linearly independent columns ($dim op("im") A = rank(A)$)
have no obvious reason to agree.
Yet with @thm-ker-row-perp in hand, the proof takes five lines:

#thm[Row rank equals column rank][
  For every $m times n$ matrix $A$,
  $ dim op("row") A = dim op("im") A; #h(1.5em) "equivalently," #h(1.5em) rank(A^top) = rank(A). $
] <thm-row-col-rank>

#proof[
  Restrict the linear map $A : RR^n -> RR^m$ to the subspace $op("row") A subset.eq RR^n$,
  obtaining a linear map $T : op("row") A -> op("im") A$ given by $T(bf(v)) := A bf(v)$.
  What is $ker T$?
  A vector in $op("row") A$ maps to $bf(0)$ precisely when it lies in both $op("row") A$ and $ker A$.
  By @thm-ker-row-perp and @propn-perp-basic,
  $ ker T = (op("row") A) inter ker A = (op("row") A) inter (op("row") A)^perp = {bf(0)}. $
  Thus $T : op("row") A -> op("im") A$ is injective.
  By @thm-inj-surj-full-rank, an injective linear map into $op("im") A$ satisfies
  $ dim op("row") A = rank(T) <= dim op("im") A, $
  meaning $rank(A^top) <= rank(A)$.
  Applying the same inequality to $A^top$ gives
  $ rank(A) = rank((A^top)^top) <= rank(A^top). $
  Combining both inequalities yields $rank(A^top) = rank(A)$.
]

And look at the bonus payoff that drops out immediately:

#cor[Orthogonal decomposition of $RR^n$][
  For every subspace $W$ of $RR^n$,
  $ dim W + dim W^perp = n #h(2em) "and" #h(2em) RR^n = W plus.o W^perp. $
] <cor-orthog-decomp>

#proof[
  If $W = {bf(0)}$, then $W^perp = RR^n$ and both claims hold immediately.
  Otherwise, let $k = dim W >= 1$, choose a basis of $W$, and stack its $k$ vectors
  as the rows of a $k times n$ matrix $A$.
  By construction, $op("row") A = W$, and $ker A = W^perp$ by @thm-ker-row-perp.
  Combining @thm-rank-nullity with @thm-row-col-rank gives
  $ dim W^perp = dim ker A = n - rank(A) = n - dim op("row") A = n - dim W. $
  Because $W inter W^perp = {bf(0)}$ (@propn-perp-basic) and $dim W + dim W^perp = n$,
  joining a basis of $W$ with a basis of $W^perp$ produces $n$ linearly independent vectors in $RR^n$,
  which form a basis of $RR^n$ by @propn-50-off-basis.
  Hence $RR^n = W plus.o W^perp$.
]

== The four fundamental subspaces

Putting @thm-ker-row-perp, @thm-row-col-rank, and @cor-orthog-decomp together reveals the complete
architecture of every $m times n$ matrix $A$ of rank $r$:

- Inside the domain $RR^n$, we have the orthogonal direct sum
  $ RR^n = (op("row") A) plus.o (ker A), $
  with $dim op("row") A = r$ and $dim ker A = n - r$.
- Inside the codomain $RR^m$, we have the orthogonal direct sum
  $ RR^m = (op("im") A) plus.o ker(A^top), $
  with $dim op("im") A = r$ and $dim ker(A^top) = m - r$.
- Moreover, as our proof of @thm-row-col-rank shows, the map $A$ kills $ker A$
  and restricts to an _isomorphism_ from $op("row") A$ onto $op("im") A$!

#example(title: [All four fundamental subspaces of a $3 times 3$ matrix])[
  Consider the $3 times 3$ matrix (with $B^top != B$)
  $ B = mat(1, 2, 1; 1, 2, 2; 2, 4, 3). $
  Notice that row $3$ equals row $1$ plus row $2$, while column $2$ equals twice column $1$.
  Let's compute all four subspaces explicitly:
  - *Row space ($op("row") B subset.eq RR^3$):* Generated by the first two rows,
    $op("row") B = op("span")(⟨1, 2, 1⟩, ⟨1, 2, 2⟩)$ (dimension $2$).
  - *Kernel ($ker B subset.eq RR^3$):* Solving $x + 2y + z = 0$ and $x + 2y + 2z = 0$ gives
    $z = 0$ and $x = -2y$, so $ker B = op("span")(⟨-2, 1, 0⟩)$ (dimension $1$).
    Check orthogonality: $⟨1, 2, 1⟩ dot ⟨-2, 1, 0⟩ = 0$ and $⟨1, 2, 2⟩ dot ⟨-2, 1, 0⟩ = 0$.
  - *Column space ($op("im") B subset.eq RR^3$):* Generated by columns $1$ and $3$,
    $op("im") B = op("span")(⟨1, 1, 2⟩, ⟨1, 2, 3⟩)$ (dimension $2$).
    Notice that $op("im") B != op("row") B$, yet both have dimension $2$.
  - *Left kernel ($ker(B^top) subset.eq RR^3$):* Solving $a + b + 2c = 0$ and $a + 2b + 3c = 0$ gives
    $a = b = -c$, so $ker(B^top) = op("span")(⟨1, 1, -1⟩)$ (dimension $1$).
    Check orthogonality: $⟨1, 1, 2⟩ dot ⟨1, 1, -1⟩ = 0$ and $⟨1, 2, 3⟩ dot ⟨1, 1, -1⟩ = 0$.
]

== Exercises

#exer[
  For the $2 times 4$ matrix
  $ A = mat(1, 2, -1, 3; 2, 4, 1, 9), $
  find bases for all four fundamental subspaces ($op("row") A$, $ker A$, $op("im") A$, and $ker(A^top)$),
  and verify every orthogonality relation and dimension formula.
]

#exer[
  Let $W$ be a subspace of $RR^n$.
  Prove that $(W^perp)^perp = W$.
  (Hint: show that $W subset.eq (W^perp)^perp$ directly from the definition, and then compare dimensions using @cor-orthog-decomp.)
]

#exer[
  Let $A$ be an $m times n$ real matrix, and consider the $n times n$ matrix $A^top A$.
  #set enum(numbering: "(a)")
  + Prove that $ker(A^top A) = ker A$.
    (Hint: if $A^top A bf(x) = bf(0)$, take the dot product of both sides with $bf(x)$ and apply @propn-transpose-adjoint.)
  + Deduce that $rank(A^top A) = rank(A)$.
  + Conclude that $A^top A$ is invertible if and only if $A$ is injective (has full column rank $n$).
]

#exer[
  Row rank still equals column rank over every field (for instance, by counting pivots
  in Gaussian elimination), yet our proof of @thm-row-col-rank breaks over $FF_2$.
  Pinpoint which step fails (hint: consider the vector $bf(v) = ⟨1, 1⟩$ in $FF_2^2$).
]

#exer[
  Let $W_1$ and $W_2$ be subspaces of $RR^n$, and define their sum
  $ W_1 + W_2 := {bf(w)_1 + bf(w)_2 | bf(w)_1 in W_1 "and" bf(w)_2 in W_2}. $
  Prove that $(W_1 + W_2)^perp = W_1^perp inter W_2^perp$.
]
