#import "@local/evan:1.0.0":*

= Endomorphisms

There is a special word for a linear map from a space to itself:

#defn[Endomorphism][
  An *endomorphism* is a linear map $T : V -> V$.
  If $T$ is also bijective (has full rank), we say $T$ is *invertible*.
]
We'll explain momentarily why the word "invertible" is common,
but _automorphism_ is another word that is often used in other places.

In this book the most important things you'll learn about endomorphisms are:

- How to define the *determinant* in theory, covered in @ch-dets.
  In particular, $T$ is an automorphism if and only if $det(T) != 0$.
- How to actually compute the determinant in practice, covered in @ch-compdet.
- How to define the *trace*, covered in @ch-trace.
- Eigenvalues and eigenvectors, and the Jordan form, in Phase IV.

== Square matrices

Normally, when one encodes a linear map $V -> W$ as a matrix,
we need to pick a basis for $V$ and $W$.
For an endomorphism we agree to make things simpler,
since there is only one vector space $V$ in play:
#defn[
  When we encode an endomorphism as a matrix,
  we agree to choose the same basis of $V$ for both the domain and codomain.
]
Thus an endomorphism is always encoded as a square matrix.

== Similar matrices

#defn[Similar matrices][
  Two square matrices are *similar*
  if they could arise as encodings of the same endomorphism.
]

#todo[$x+y+z=0$ plane]

#todo[$PP_2 -> PP_2$ by $x |-> x+1$]

== Invertible matrices
