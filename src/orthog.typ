#import "@local/evan:1.0.0":*

= Orthonormal bases <ch-orthog>

In Phase I, we emphasized that every finite-dimensional vector space has many bases,
none intrinsically better than another.
Once $RR^n$ has a dot product, however, some bases are far more convenient than the rest:
the *orthonormal bases*, whose vectors have length $1$ and meet at right angles.
In an orthonormal basis, computing coordinates, projecting onto subspaces,
and solving least-squares problems all reduce to taking dot products.

== Orthogonality and orthonormal bases

We begin with the geometric notion of perpendicularity:

#defn[Orthogonal vectors][
  Two vectors $bf(v)$ and $bf(w)$ in $RR^n$ are *orthogonal* if $bf(v) dot bf(w) = 0$.
]

As geometric intuition in $RR^3$ predicts, nonzero pairwise orthogonal vectors can never be linearly dependent:

#lem[Orthogonal vectors are independent][
  Every finite set of nonzero pairwise orthogonal vectors in $RR^n$
  is linearly independent.
] <lem-orthog-indep>
#proof[
  Let $bf(v)_1, ..., bf(v)_m$ be nonzero pairwise orthogonal vectors in $RR^n$,
  and suppose that $a_1 bf(v)_1 + dots.c + a_m bf(v)_m = bf(0)$ for real scalars $a_1, ..., a_m$.
  Fix an index $k$ in ${1, ..., m}$.
  Taking the dot product of both sides with $bf(v)_k$ kills every term with $j != k$, leaving
  $ 0 = bf(v)_k dot (sum_(j=1)^m a_j bf(v)_j) = a_k (bf(v)_k dot bf(v)_k) = a_k |bf(v)_k|^2. $
  Because $bf(v)_k != bf(0)$, we have $|bf(v)_k|^2 > 0$, forcing $a_k = 0$.
  Since $k$ was arbitrary, $a_k = 0$ for every $k = 1, ..., m$, so the vectors are linearly independent.
]

#defn[Orthonormal basis][
  Let $W$ be a subspace of $RR^n$.
  An *orthonormal basis* of $W$ is a basis $bf(u)_1, ..., bf(u)_m$ of $W$ such that
  $|bf(u)_i| = 1$ for every $i$ and $bf(u)_i dot bf(u)_j = 0$ whenever $i != j$.
]

#example(title: [The standard basis of $RR^n$ is orthonormal])[
  In $RR^n$ equipped with the standard dot product, the standard basis $ee_1, ..., ee_n$ is orthonormal.
  Similarly, for every angle $theta$, the rotated vectors $⟨cos theta, sin theta⟩$ and $⟨-sin theta, cos theta⟩$
  form an orthonormal basis of $RR^2$.
]

Why do mathematicians love orthonormal bases so much?
Normally, expressing a vector as a linear combination of a basis requires solving a linear system.
With an orthonormal basis, you read off every coordinate with a single dot product!

#propn[Coordinates in an orthonormal basis][
  Let $bf(u)_1, ..., bf(u)_m$ be an orthonormal basis of a subspace $W subset.eq RR^n$.
  Then for every vector $bf(v)$ in $W$,
  $ bf(v) = (bf(v) dot bf(u)_1) bf(u)_1 + (bf(v) dot bf(u)_2) bf(u)_2 + dots.c + (bf(v) dot bf(u)_m) bf(u)_m. $
  Moreover, if $bf(v) = sum_(i=1)^m a_i bf(u)_i$ and $bf(w) = sum_(i=1)^m b_i bf(u)_i$, then
  $ bf(v) dot bf(w) = a_1 b_1 + a_2 b_2 + dots.c + a_m b_m #h(1.5em) "and" #h(1.5em) |bf(v)|^2 = a_1^2 + dots.c + a_m^2. $
] <propn-onb-coords>

#proof[
  Write $bf(v) = a_1 bf(u)_1 + dots.c + a_m bf(u)_m$ in the basis.
  For each index $k = 1, ..., m$, taking the dot product with $bf(u)_k$ gives
  $ bf(v) dot bf(u)_k = sum_(i=1)^m a_i (bf(u)_i dot bf(u)_k) = a_k (bf(u)_k dot bf(u)_k) = a_k, $
  proving the coordinate formula.
  For the second claim, expand by bilinearity:
  $ bf(v) dot bf(w) = sum_(i=1)^m sum_(j=1)^m a_i b_j (bf(u)_i dot bf(u)_j) = sum_(i=1)^m a_i b_i, $
  because $bf(u)_i dot bf(u)_j$ is $1$ when $i = j$ and $0$ when $i != j$.
  Setting $bf(w) = bf(v)$ yields $|bf(v)|^2 = a_1^2 + dots.c + a_m^2$.
]

Notice what the second formula says: in _every_ orthonormal basis, the dot product looks just like the
standard algebraic dot product.

== The Gram-Schmidt process

Does every subspace of $RR^n$ have an orthonormal basis?
Yes---and better yet, we have an explicit algorithm that turns _every_ starting basis into an orthonormal one.

#thm[Gram-Schmidt][
  Every subspace of $RR^n$ has an orthonormal basis.
] <thm-gram-schmidt>

#proof[
  Let $W$ be a subspace of $RR^n$.
  If $W = {bf(0)}$, then the empty set is an orthonormal basis.
  Otherwise, let $bf(v)_1, ..., bf(v)_m$ be a basis of $W$.
  We construct nonzero pairwise orthogonal vectors $bf(u)_1, ..., bf(u)_m$ recursively so that for every $k = 1, ..., m$,
  $ op("span")(bf(u)_1, ..., bf(u)_k) = op("span")(bf(v)_1, ..., bf(v)_k). $
  At step $k$, subtract the projections of $bf(v)_k$ along all previously built orthogonal vectors:
  $
    bf(u)_1 &:= bf(v)_1, \
    bf(u)_2 &:= bf(v)_2 - op("proj")_(bf(u)_1)(bf(v)_2), \
    &dots.v \
    bf(u)_k &:= bf(v)_k - sum_(j=1)^(k-1) op("proj")_(bf(u)_j)(bf(v)_k)
      = bf(v)_k - sum_(j=1)^(k-1) (bf(v)_k dot bf(u)_j) / (bf(u)_j dot bf(u)_j) bf(u)_j.
  $
  We verify the inductive invariants at step $k$:
  1. *Same span:* Because each $bf(u)_j$ with $j < k$ lies in $op("span")(bf(v)_1, ..., bf(v)_(k-1))$,
     the formula expresses $bf(u)_k$ as $bf(v)_k$ minus a vector in $op("span")(bf(v)_1, ..., bf(v)_(k-1))$,
     so $op("span")(bf(u)_1, ..., bf(u)_k) = op("span")(bf(v)_1, ..., bf(v)_k)$.
  2. *Nonzero:* If $bf(u)_k = bf(0)$, then $bf(v)_k$ lies in $op("span")(bf(u)_1, ..., bf(u)_(k-1)) = op("span")(bf(v)_1, ..., bf(v)_(k-1))$,
     contradicting the linear independence of the basis $bf(v)_1, ..., bf(v)_m$.
  3. *Orthogonality:* For every $i < k$, taking the dot product of $bf(u)_k$ with $bf(u)_i$ kills every term with $j != i$
     by the inductive hypothesis, leaving
     $ bf(u)_k dot bf(u)_i = bf(v)_k dot bf(u)_i - (bf(v)_k dot bf(u)_i) / (bf(u)_i dot bf(u)_i) (bf(u)_i dot bf(u)_i) = 0. $

  Finally, normalize each vector to unit length by setting
  $ hat(bf(u))_k := bf(u)_k / (|bf(u)_k|) #h(1.5em) (k = 1, ..., m). $
  Then $hat(bf(u))_1, ..., hat(bf(u))_m$ are pairwise orthogonal unit vectors spanning $W$,
  and they are linearly independent by @lem-orthog-indep.
  Thus they form an orthonormal basis of $W$.
]

#sample[
  Apply Gram-Schmidt to the basis $bf(v)_1 = ⟨1, 0, -1⟩$ and $bf(v)_2 = ⟨0, 1, -1⟩$
  of our favorite plane $W = {⟨x, y, z⟩ in RR^3 | x + y + z = 0}$.
]

#soln[
  1. Set $bf(u)_1 = bf(v)_1 = ⟨1, 0, -1⟩$, which has $|bf(u)_1|^2 = 1^2 + 0^2 + (-1)^2 = 2$.
  2. Subtract the projection of $bf(v)_2$ onto $bf(u)_1$.
     Since $bf(v)_2 dot bf(u)_1 = 0 dot 1 + 1 dot 0 + (-1)(-1) = 1$, we obtain
     $ bf(u)_2 = bf(v)_2 - 1/2 bf(u)_1 = ⟨0, 1, -1⟩ - ⟨1/2, 0, -1/2⟩ = ⟨-1/2, 1, -1/2⟩. $
     Its squared length is $|bf(u)_2|^2 = 1 slash 4 + 1 + 1 slash 4 = 3 slash 2$, so $|bf(u)_2| = sqrt(6) slash 2$.
  3. Normalize both vectors:
     $ hat(bf(u))_1 = 1 / sqrt(2) vec(1, 0, -1), #h(2em) hat(bf(u))_2 = 1 / sqrt(6) vec(-1, 2, -1). $
  Quick check: we have $|hat(bf(u))_1| = |hat(bf(u))_2| = 1$, their dot product is
  $hat(bf(u))_1 dot hat(bf(u))_2 = (-1 + 0 + 1) slash sqrt(12) = 0$,
  and both vectors satisfy $x + y + z = 0$. #qedhere
]

== Orthogonal projections and least squares

In @ch-dot, we projected a vector onto a single line.
Now that we have @cor-orthog-decomp and orthonormal bases,
we can project a vector in $RR^n$ onto _every_ subspace $W subset.eq RR^n$ (using $RR^n = W plus.o W^perp$).

By @cor-orthog-decomp, every vector $bf(v)$ in $RR^n$ splits uniquely as
$ bf(v) = bf(w) + bf(z) #h(1.5em) "where" #h(1.5em) bf(w) in W #h(0.8em) "and" #h(0.8em) bf(z) in W^perp. $
We call $bf(w)$ the *orthogonal projection* of $bf(v)$ onto $W$, written $op("proj")_W (bf(v))$.

#propn[Formula and closest-point property of $op("proj")_W (bf(v))$][
  Let $W subset.eq RR^n$ be a subspace with orthonormal basis $bf(u)_1, ..., bf(u)_m$,
  and let $bf(v)$ be a vector in $RR^n$.
  1. The orthogonal projection of $bf(v)$ onto $W$ is given explicitly by
     $ op("proj")_W (bf(v)) = (bf(v) dot bf(u)_1) bf(u)_1 + dots.c + (bf(v) dot bf(u)_m) bf(u)_m. $
  2. Among all vectors $bf(w)$ in $W$, the projection $op("proj")_W (bf(v))$ is the _unique_ closest vector to $bf(v)$:
     for every vector $bf(w)$ in $W$,
     $ |bf(v) - op("proj")_W (bf(v))| <= |bf(v) - bf(w)|, $
     with equality if and only if $bf(w) = op("proj")_W (bf(v))$.
] <propn-orthog-proj>

#proof[
  1. Write $bf(p) := sum_(i=1)^m (bf(v) dot bf(u)_i) bf(u)_i$.
     Clearly $bf(p) in W$.
     For each basis vector $bf(u)_k$ of $W$,
     $ (bf(v) - bf(p)) dot bf(u)_k = bf(v) dot bf(u)_k - sum_(i=1)^m (bf(v) dot bf(u)_i)(bf(u)_i dot bf(u)_k)
       = bf(v) dot bf(u)_k - bf(v) dot bf(u)_k = 0. $
     Thus $bf(v) - bf(p)$ is orthogonal to every vector in $W$, meaning $bf(v) - bf(p) in W^perp$.
     By uniqueness of the direct sum $RR^n = W plus.o W^perp$, we have $bf(p) = op("proj")_W (bf(v))$.

  2. Let $bf(p) = op("proj")_W (bf(v))$ and let $bf(w)$ be a vector in $W$.
     Write $bf(v) - bf(w) = (bf(v) - bf(p)) + (bf(p) - bf(w))$.
     Because $bf(v) - bf(p) in W^perp$ and $bf(p) - bf(w) in W$, these two pieces are orthogonal.
     Expanding the squared length drops the cross term (the Pythagorean theorem):
     $ |bf(v) - bf(w)|^2 = |bf(v) - bf(p)|^2 + |bf(p) - bf(w)|^2 >= |bf(v) - bf(p)|^2, $
     with equality if and only if $|bf(p) - bf(w)|^2 = 0$, i.e., $bf(w) = bf(p)$.
]

#example(title: [Closest point in the plane $x + y + z = 0$])[
  Using our orthonormal basis $hat(bf(u))_1 = (1 slash sqrt(2)) ⟨1, 0, -1⟩$ and $hat(bf(u))_2 = (1 slash sqrt(6)) ⟨-1, 2, -1⟩$
  of the plane $W = {⟨x, y, z⟩ in RR^3 | x + y + z = 0}$, let's find the point in $W$ closest to $bf(v) = ⟨3, 0, 0⟩$.
  First compute the dot products:
  $ bf(v) dot hat(bf(u))_1 = 3 / sqrt(2), #h(2em) bf(v) dot hat(bf(u))_2 = -3 / sqrt(6). $
  Hence
  $ op("proj")_W (⟨3, 0, 0⟩) = 3/2 ⟨1, 0, -1⟩ - 3/6 ⟨-1, 2, -1⟩ = ⟨2, -1, -1⟩. $
  Check the residual: $⟨3, 0, 0⟩ - ⟨2, -1, -1⟩ = ⟨1, 1, 1⟩$, which indeed lies in $W^perp$.
]

#remark(title: [Application: Least-squares solutions to inconsistent systems])[
  Suppose that you encounter an overdetermined linear system $A bf(x) = bf(b)$ (more equations than unknowns,
  such as fitting a line to noisy experimental data) with _no_ exact solution because $bf(b) in.not op("im") A$.
  Instead of giving up, ask for a vector $hat(bf(x))$ that minimizes the error $|A bf(x) - bf(b)|$ over all $bf(x)$ in $RR^n$.
  By @propn-orthog-proj, the closest vector to $bf(b)$ inside $op("im") A$ is $A hat(bf(x)) = op("proj")_(op("im") A)(bf(b))$,
  which is characterized by $bf(b) - A hat(bf(x)) in (op("im") A)^perp$.
  By @thm-ker-row-perp, $(op("im") A)^perp = ker(A^top)$, so this condition becomes $A^top (bf(b) - A hat(bf(x))) = bf(0)$,
  or equivalently the *normal equations*
  $ A^top A hat(bf(x)) = A^top bf(b). $
  Whenever $A$ is injective, $A^top A$ is invertible (see the exercises in @ch-rowspace),
  yielding the unique least-squares solution $hat(bf(x)) = (A^top A)^(-1) A^top bf(b)$.
]

== $star.filled$ Orthogonal matrices and symmetric matrices

To close the book, let's meet two special classes of square matrices tied directly to the dot product.

#defn[Orthogonal matrix][
  An $n times n$ real matrix $Q$ is *orthogonal* if its columns form an orthonormal basis of $RR^n$.
]

Let $Q$ be an $n times n$ real matrix with columns $bf(q)_1, ..., bf(q)_n$.
The $(i, j)$-entry of $Q^top Q$ is the dot product $bf(q)_i dot bf(q)_j$,
so $Q$ is orthogonal if and only if
$ Q^top Q = I_n, $
meaning $Q^(-1) = Q^top$.
By @propn-transpose-adjoint, every orthogonal matrix preserves dot products, lengths, and angles:
for all vectors $bf(v)$ and $bf(w)$ in $RR^n$,
$ (Q bf(v)) dot (Q bf(w)) = bf(v) dot (Q^top Q bf(w)) = bf(v) dot bf(w). $
Geometrically, orthogonal matrices are the linear rigid motions (rotations, reflections, and their compositions) of $RR^n$.
Moreover, taking determinants of $Q^top Q = I_n$ using @thm-det-mult and @propn-det-transpose gives
$(det Q)^2 = 1$, so $det Q = pm 1$.

Finally, what about *symmetric* matrices, those satisfying $A^top = A$?
In Phase IV, we saw that a general real matrix can have complex eigenvalues or fail to be diagonalizable.
Real symmetric matrices behave far more cleanly.
For a first glimpse, eigenvectors with distinct real eigenvalues are automatically orthogonal---and the proof uses only @propn-transpose-adjoint.

#propn[Orthogonality of eigenvectors of symmetric matrices][
  Let $A$ be an $n times n$ real symmetric matrix ($A^top = A$).
  If $bf(v)$ and $bf(w)$ are eigenvectors of $A$ with distinct real eigenvalues,
  then $bf(v)$ and $bf(w)$ are orthogonal.
] <propn-sym-orthog>

#proof[
  Let $lambda$ and $mu$ be the distinct real eigenvalues of $bf(v)$ and $bf(w)$,
  so that $A bf(v) = lambda bf(v)$ and $A bf(w) = mu bf(w)$ with $lambda != mu$.
  Compute $(A bf(v)) dot bf(w)$ in two ways using $A^top = A$ and @propn-transpose-adjoint:
  $ lambda (bf(v) dot bf(w)) = (A bf(v)) dot bf(w) = bf(v) dot (A^top bf(w)) = bf(v) dot (A bf(w)) = mu (bf(v) dot bf(w)). $
  Hence $(lambda - mu)(bf(v) dot bf(w)) = 0$.
  Because $lambda != mu$, it follows that $bf(v) dot bf(w) = 0$.
]

In fact, though we will not prove it here, every real symmetric matrix has _only_ real eigenvalues
and admits an _orthonormal basis of eigenvectors_ (the *Spectral Theorem*).
That theorem is a fitting launching point for your next course in linear algebra or analysis!

== Exercises

#exer[
  Apply the Gram-Schmidt process to the basis
  $ bf(v)_1 = vec(1, 1, 1), #h(1.5em) bf(v)_2 = vec(1, 0, 2), #h(1.5em) bf(v)_3 = vec(2, 1, 0) $
  of $RR^3$ to produce an orthonormal basis of $RR^3$.
]

#exer[
  Let $W = op("span")(⟨1, 1, 1, 1⟩, ⟨1, -1, 1, -1⟩)$ in $RR^4$.
  #set enum(numbering: "(a)")
  + Find an orthonormal basis of $W$.
  + Compute the orthogonal projection of $bf(v) = ⟨1, 2, 3, 4⟩$ onto $W$.
  + Compute the shortest distance from $bf(v)$ to the subspace $W$.
]

#exer[
  Find the least-squares line $y = m x + c$ that best fits the three data points
  $(0, 1)$, $(1, 2)$, and $(2, 2)$ by writing the overdetermined system $A vec(m, c) = bf(b)$
  and solving the normal equations $A^top A vec(m, c) = A^top bf(b)$.
]

#exer[
  Prove that if $Q_1$ and $Q_2$ are $n times n$ orthogonal matrices,
  then their product $Q_1 Q_2$ and the inverse $Q_1^(-1)$ are also orthogonal matrices.
]

#exerstar[Taiwan IMO camp][
  In a town there are $n$ people and $k$ clubs.
  Each club has an odd number of members,
  and every two distinct clubs have an even number of common members.
  Prove that $k <= n$.
  (Hint: represent each club as a vector in $FF_2^n$, and adapt @lem-orthog-indep to $FF_2^n$.)
]
