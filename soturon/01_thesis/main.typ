#import "template.typ": chapter-start, thesis
#show: thesis

#include "chapters/00_cover.typ"
#pagebreak()
#set page(numbering: "1")
#block[#text(size: 22pt, font: "Noto Sans JP")[目次]]
#v(35pt)
#outline(title: none, depth: 3, indent: 2em)

#chapter-start()
#include "chapters/01_introduction.typ"

#chapter-start()
#include "chapters/02_related.typ"

#chapter-start()
#include "chapters/03_method.typ"

#chapter-start()
#include "chapters/04_experiment.typ"

#chapter-start()
#include "chapters/05_results.typ"

#chapter-start()
#include "chapters/06_discussion.typ"

#chapter-start()
#include "chapters/07_conclusion.typ"

#chapter-start()
#include "chapters/08_references.typ"

#pagebreak()
#set page(numbering: none)
#v(46pt)
#include "chapters/09_acknowledgments.typ"
