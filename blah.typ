#import "@local/evan:1.0.0":*
#let epigraph(quote_text, attribution: none) = {
  set text(size: 10pt)
  pad(left: 35%)[
    #emph(quote_text)
    #line(length: 100%)
    #if attribution != none { align(right)[--- #attribution] }
  ]
}

#show: evan.with(
  title: [Basic Linear Algebra Handbook],
  author: "Evan Chen",
  date: datetime.today(),
  report-style: true,
)

#todo[provide actual cover artwork rather than placeholder]

#image("/media/lovevectors.png")

#pagebreak()

#toc

#pagebreak()

#include "src/preface.typ"
#pagebreak()

#include "src/orientation.typ"
#pagebreak()

#part[Phase I --- Vector spaces]
#epigraph(attribution: [Camille in Galactic Puzzle Hunt 2026])[
  But it's guidance, right?
  Sometimes you're lost and you don't really know what to do.
  But then you check your horoscope, or do a tarot reading, or whatever,
  and it gives you a little suggestion.
  Like, "You can try this! See what happens!"
  Gives you a little foundation to stand on.
]

#include "src/vspace.typ"
#pagebreak()

#include "src/tech.typ"
#pagebreak()

#include "src/subspace.typ"
#pagebreak()

#include "src/wedge.typ"
#pagebreak()

#include "src/vspace2.typ"
#pagebreak()

#include "src/lights-out.typ"
#pagebreak()

#part[Phase II --- Linear maps]
#include "src/linmap.typ"
#pagebreak()

#include "src/matrices.typ"
#pagebreak()

#include "src/rank.typ"
#pagebreak()

#include "src/endo.typ"
#pagebreak()

#include "src/dets.typ"
#pagebreak()

#include "src/compdet.typ"
#pagebreak()

#include "src/trace.typ"
#pagebreak()

#part[Phase III --- Systems of equations]
#include "src/systems.typ"
#pagebreak()

#include "src/echelon.typ"
#pagebreak()

#part[Phase IV --- Eigenvectors]
#include "src/eigen.typ"
#pagebreak()

#include "src/jordan.typ"
#pagebreak()

#part[Phase V --- Normed vector spaces]
#include "src/dot.typ"
#pagebreak()

#include "src/rowspace.typ"
#pagebreak()

#include "src/orthog.typ"
#pagebreak()

#part[Appendix]
#include "src/pfwedge.typ"
#pagebreak()

#include "src/pfdot.typ"
