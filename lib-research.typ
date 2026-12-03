// Separate template for the research types VIB / VISS (research proposal, DP0):
//   vib  = Výskum v informačnej bezpečnosti (Research in Information Security)
//   viss = Výskum inteligentných softvérových systémov (Research in Intelligent Software Systems)
// `thesis()` in lib.typ delegates here when `thesis-type` is one of `research-types`, so a research proposal
// uses the same `#show: thesis.with(...)` call as a thesis (see research-template/main.typ).
// Layout follows the VIB "výskumný zámer": title page, Contents (roman numbers), unnumbered "Zadanie" page,
// main part (arabic numbers from 1), bibliography. Single-sided, no blank pages.

#import "thesis-template/translations.typ": university, faculty, supplements, toc-str, study-program-str, supervisor-str, research-proposal-str, research-assignment-str

#let research-types = ("vib", "viss")

#let research(
  thesis-lang: "sk",
  paper-size: "a4",
  margin: auto,
  title: (en: "", sk: ""),
  author: "",
  thesis-supervisor-name: "",
  study-program: (en: "", sk: ""),
  date: (en: "", sk: ""),
  assignment: none, // text of the assignment ("Zadanie"), shown under the title
  assignment-bibliography: none, // literature of the assignment, e.g. bibliography("refs_dp0_assignment.bib"), lists all entries
  bibliography: none,
  bib-style: "ieee",
  underline-links: true,
  body,
) = {
  let lang(v) = v.at(thesis-lang)

  set document(title: lang(title), author: author)
  set page(paper: paper-size, margin: margin)
  set text(lang: thesis-lang, font: "STIX Two Text")
  set std.bibliography(title: lang(supplements.at("bib-name")), style: bib-style)
  // same rule as the thesis: only URL links are underlined
  show link: it => if underline-links and type(it.dest) == str { underline(it) } else { it }

  // title page
  [
    #set align(center + top)
    #set text(16pt)
    #lang(university) \
    #lang(faculty) \
    #set text(14pt)
    #lang(study-program-str): #lang(study-program) \
    #set align(center + horizon)
    #set text(16pt)
    #author

    #set text(20pt)
    *#lang(title)*

    #set text(14pt)
    #lang(research-proposal-str)
    #set align(left + bottom)
    #lang(supervisor-str): #thesis-supervisor-name \
    #lang(date) \
  ]
  pagebreak()

  // main text setup
  set text(size: 13pt)
  set heading(numbering: "1.1")
  set par(first-line-indent: (amount: 1.5em, all: true), spacing: 0.75em, justify: true)
  show heading: set block(above: 1.4em, below: 1em)
  set math.equation(numbering: "(1)")

  // contents
  set page(numbering: "i")
  counter(page).update(1)
  outline(title: lang(toc-str))
  pagebreak()

  // assignment ("Zadanie"): unnumbered page, not in the contents
  {
    set page(numbering: none)
    set heading(numbering: none, outlined: false)
    [= #lang(research-assignment-str)]
    [== #lang(title)]
    if assignment == none {
      text(blue)[Write the assignment here (`assignment` parameter): one paragraph of 150-200 words and 2-3 research publications.]
    } else {
      assignment
    }
    // own numbering ([1], [2]) separate from the main bibliography; title as a level-3 heading
    set std.bibliography(full: true, group: none)
    show std.bibliography: set heading(offset: 2)
    assignment-bibliography
  }
  pagebreak()

  // main part
  set page(numbering: "1")
  counter(page).update(1)
  body

  pagebreak(weak: true)
  bibliography
}
