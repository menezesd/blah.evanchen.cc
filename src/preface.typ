#import "@local/evan:1.0.0":*

= Preface

These notes correspond to a first undergraduate semester of linear algebra,
aimed at students who would consider majoring in math.

== Prerequisites

This book assumes only high-school algebra and a willingness to read and write short proofs.
You do _not_ need calculus, multivariable calculus, or abstract algebra.
(A few scattered examples and optional exercises mention derivatives of polynomials or complex numbers,
and you can skip those examples and exercises without losing the main thread.)

== Notes to fellow instructors

If you are using these notes for your own course,
here are some points about what makes this book different.

=== Matrices are supporting characters that encode linear maps

The majority of undergraduate treatments of linear algebra are based mostly on matrices.
This book instead postpones matrices for several chapters
in favor of developing vector spaces and linear maps as intrinsic objects.
A matrix is instead described as an _encoding_ of a linear map,
and matrix multiplication is described as coming out of function composition.

It has been said that such an approach is too abstract for most undergraduates.
However, I can't bring myself to agree.
Indeed, I did this while teaching 18.02 at MIT,#footnote[The
  course 18.02 is nominally multivariable calculus at MIT,
  but there is a crash course in linear algebra at the start of the class,
  since $2 times 2$ and $3 times 3$ matrices are ubiquitous there.
]
even though 18.02 is actually a course for _all_ undergraduates, not just math majors.
And it worked.
Thus, for a prospective-math-major book (which certainly should be pitched at a higher level),
I insisted on taking this approach as well.

=== We consider abstract vector spaces, but don't emphasize a list of axioms

Developing the abstraction further,
I consider arbitrary finite-dimensional vector spaces, not merely $RR^n$.
This allows me to define "basis" and "dimension" in more natural ways.

However, despite this, I chose to avoid introducing vector spaces as
abstract objects via a list of axioms like is traditionally done in abstract algebra.
Not only is this bewildering for normal undergraduates, nobody thinks this way in real life.
When you encounter a new object and someone claims it's a vector space,
do you actually go and run through the list of axioms:
"Okay, I'll check the addition is commutative, associative, has an identity ..."?

Of course not.
Instead, what you really do is check that it's closed under addition and scaling.
If you are using the symbol $+$ at all,
the addition operation is already understood to be commutative and associative, say.

So that's how I initially introduce it in @defn-provisional-vspace,
and then include the "official" definition in @sec-full-def-vspace.

=== Wedge products and determinants

The determinant is a really thorny object.
Sheldon Axler, the author of _Linear Algebra Done Right_,
won an expository writing award for a paper#footnote[See
  _Down with Determinants!_,
  American Mathematical Monthly 102 (1995), 139-154.
  Linked at #link("https://www.axler.net/DwD.html").]
on why determinants should be postponed as long as possible when teaching linear algebra.

This book ignores Axler's advice and introduces determinants almost as early as possible,
by means of the wedge product, in @ch-wedge.
In fact, the wedge product is defined _before_ we even get to linear maps
(in part because it's good practice with a vector space that isn't $RR^n$).
This is an unusual decision and I'm not aware of many other books that do this.
However, even with one-off talks for high school audiences,
I have had great success using the wedge product to motivate the determinant.
I think wedge products are great and it's astonishing how few other people use them.

In order to have such a natural-looking definition of determinant early on,
I have to "cheat" in some way.
The way I do so in these notes is by postponing the proof of @thm-wedge-basis,
that $Lam^k RR^n$ is an $binom(n,k)$-dimensional space.
I feel happy to do so because after doing some concrete calculations,
I think students are convinced that @thm-wedge-basis _has_ to be true,
even though they cannot prove it.
In fact, it seems so obvious that some students don't even realize it _needs_ to be proved.

=== Nouns before verbs: somewhat postponing the linear map

Phase I spends six chapters on vector spaces, bases, dimension, subspaces, wedge products, and fields
before linear maps ever appear in Phase II.
There is a simple pedagogical reason for this ordering:
students need time to get comfortable with the _objects_ of linear algebra---especially vector spaces
other than $RR^n$, such as polynomial spaces $PP_n$, exterior powers $Lam^k V$, and binary spaces $FF_2^n$---before studying maps between them.
Once students instinctively ask for the dimension and a basis of every new space they meet,
linear maps and their matrix encodings arrive as a natural continuation rather than a second wall of abstraction.

=== Linear before quadratic: really postponing dot products

We don't start taking the dot product until Phase V.
I intentionally want to stretch out the part of the class that doesn't depend on it,
because I think it's easier to think about just addition and scaling
before adding the dot product into the mix.
You can do a surprisingly large amount without the dot product.

=== Omitted topics

Compared to my #link("https://web.evanchen.cc/napkin.html")[Napkin] textbook,
this book is intended to be more accessible and undergraduate-friendly.
Consequently, dual spaces and tensor products do not appear.

Also, because abelian groups are not covered the same way they appeared as a prerequisite
in Napkin, comparisons relying on analogies to those are de-emphasized.
For example, the concept of isomorphism of vector spaces is only mentioned
and not emphasized as much here. (Sorry to the category theorists!)

The pace of the book is also much slower,
and there is a greater emphasis on concrete calculations.
