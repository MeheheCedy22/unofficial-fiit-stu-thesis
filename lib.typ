#import "thesis-template/translations.typ": *
#import "lib-research.typ": research, research-types

// heading numbering used in appendices (also identifies appendix headings in the outline)
#let appendix-numbering = "A.1.1"

// default text sizes for 12pt main text (proportions of the original template)
#let default-text-sizes = (
  heading-1: 23pt,
  heading-2: 16pt,
  heading-3: 14pt,
  heading-4: 13pt,
  caption: 10pt, // figure and table captions
  table: 10pt, // text inside tables
  title-page-title: 20pt, // thesis title on cover/title page
  title-page-large: 15pt, // university, faculty and author on cover/title page
  title-page-small: 10pt, // evidence number on cover/title page
  section-title: 17pt, // "Acknowledgement" and "Annotation" titles
)

// where chapters start: "odd" (blank pages added, book style) or none (no blank pages); set by `thesis(blank-pages: ...)`
#let page-break-to = state("thesis-page-break-to", "odd")

// `to: auto` follows the `blank-pages` setting of `thesis`
#let page-break(to: auto, weak: true) = {
  set page(numbering: none)
  context pagebreak(to: if to == auto { page-break-to.get() } else { to }, weak: weak)
  set page(numbering: "1")
}

#let thesis(
  thesis-lang: "en", // for Slovak, use "sk"
  thesis-type: "bp1", // bp1, bp2, dp1, dp2, dp3 (vib, viss use the separate template in lib-research.typ)
  paper-size: "a4",
  margin: auto, // page margins, any value accepted by `page(margin: ...)`
  page-numbering-position: "center", // "center", "book" (outer edge, for double-sided print) or none (no page numbers)
  blank-pages: auto, // start parts/chapters on odd pages by adding blank pages; auto = only for "book" numbering, or true/false
  appendix-page-numbering: "continuous", // "continuous" (A-1, A-2, B-3, ...) or "per-appendix" (A-1, A-2, B-1, ...)
  evidence-number: "FIIT-XXXXX-XXXXXX", // thesis ID number obtained from AIS
  title: (
    en: "The title of the thesis",
    sk: "Názov práce"
  ),
  author: "Placeholder for author name", // "name surname" with titles in double quotes
  thesis-supervisor-name: "Placeholder for thesis supervisor name", // "name surname" with titles in double quotes
  // departmental-advisor == pedagogical supervisor == pedagogický vedúci
  departmental-advisor: "Placeholder for departmental advisor name", // "name surname" with titles in double quotes or `none` if you do not have additional supervisor
  study-program: (en: "Informatics", sk: "Informatika"),
  study-field: "9.2.1 Computer Science / 9.2.1 Informatika",
  workplace: "Institute of Computer ... / Ústav počítačového ...",
  date: (en: "20xx, May", sk: "Máj 20xx"),
  assignment: none,
  assignment-bibliography: none, // vib/viss only: literature of the "Zadanie" page, e.g. bibliography("refs_dp0_assignment.bib")
  bibliography: none,
  bib-style: "ieee",
  underline-links: true,
  annotations: (
    sk: [
      Text anotácie. #underline("Dĺžka by mala byť 150-200 slov.")
      #lorem(200)
    ],
    en: [
      Annotation text. #underline("Size should be 150-200 words.")
      #lorem(200)
    ],
  ),
  acknowledgement: [
    Write your acknowledgement. #underline("Do not forget") to mention your
    thesis supervisor.

    Napíšte svoje poďakovanie. #underline("Nezabudnite") spomenúť svojho vedúceho práce.
  ], // `none` hides the page
  honest-declaration: auto, // auto = text from translations, custom content, or `none` to hide the page
  list-of-abbrev: none,
  list-of-figures: true,
  list-of-tables: true,
  appendices: [],
  // text sizes
  main-text-size: 12pt, // the document is tested mainly for default value of this variable which is 12pt
  auto-scale-text-sizes: true, // derive sizes not set in `text-sizes` from `main-text-size` (else fixed 12pt-based defaults)
  text-sizes: (:), // override any key of `default-text-sizes`, e.g. (heading-1: 24pt)
  body,
) = {
  // research types (VIB / VISS) have their own template
  if thesis-type in research-types {
    return research(
      thesis-lang: thesis-lang,
      paper-size: paper-size,
      margin: margin,
      title: title,
      author: author,
      thesis-supervisor-name: thesis-supervisor-name,
      study-program: study-program,
      date: date,
      assignment: assignment,
      assignment-bibliography: assignment-bibliography,
      bibliography: bibliography,
      bib-style: bib-style,
      underline-links: underline-links,
      body,
    )
  }

  // setting text to selected language for typst paragraph justification (build-in function)
  set text(lang: thesis-lang)

  // for translating from dictionaries
  let lang(v) = {
    return v.at(thesis-lang)
  }

  // resolved text sizes: explicit overrides > scaled or fixed defaults
  let size = default-text-sizes.pairs().map(((k, v)) => {
    (k, text-sizes.at(k, default: if auto-scale-text-sizes { v / 12pt * main-text-size } else { v }))
  }).to-dict()

  // `none`/`false` hide an optional part
  let enabled(v) = v not in (none, false)

  // blank pages only make sense for double-sided print, so by default they follow "book" numbering
  let break-to = if blank-pages == true or (blank-pages == auto and page-numbering-position == "book") { "odd" } else { none }
  page-break-to.update(break-to)

  // document global settings
  set document(title: lang(title), author: author)
  set page(paper: paper-size, margin: margin)
  set text(font: "STIX Two Text", size: main-text-size, spacing: 0.35em)

  // page number in the footer; blank pages (numbering none) stay unnumbered
  set page(footer: context {
    let num = here().page-numbering()
    if num != none and page-numbering-position != none {
      let side = if page-numbering-position == "book" {
        // odd physical pages are right-hand pages -> outer edge is right
        if calc.odd(here().page()) { right } else { left }
      } else { center }
      align(side, counter(page).display(num))
    }
  })
  set list(indent: 10pt, body-indent: 9pt, marker: ([•], [--], [∗]))
  set enum(indent: 10pt, body-indent: 9pt, numbering: "1)a)i)")

  set std.bibliography(title: text(1em)[#lang(supplements.at("bib-name"))], style: bib-style)
  // line spacing {default: set par(leading: 0.65em)} src: https://github.com/typst/typst/issues/106#issuecomment-1497030336
  set par(leading: 1.5em)
  set heading(numbering: "1.1.1.", supplement: lang(supplements.at("section-supplement")))
  // long headings wrap without hyphenation or stretched spaces (body text is justified + hyphenated)
  show heading: set text(hyphenate: false)
  show heading: set par(justify: false)

  // underline URL links based on user choice (internal links like references and outline entries stay plain)
  show link: it => {
    if underline-links and type(it.dest) == str {
      underline[#it]
    } else {
      it
    }
  }

  // tables & figures setup
  show figure: set block(spacing: 15.5pt)
  show figure: set place(clearance: 15.5pt)

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set text(size: size.table)

  show figure.where(kind: table): set figure(supplement: lang(supplements.at("table-supplement")), numbering: "1.1")
  show figure.where(kind: image): set figure(supplement: lang(supplements.at("figure-supplement")), numbering: "1.1")

  show figure.caption: set text(size: size.caption)
  show figure.caption: set align(start)

  show figure.caption.where(kind: table): set align(center)
  show figure.caption.where(kind: image): set align(center)

  // "Figure 2.1" / "Table A.3": supplement + chapter (or appendix letter) + number within the chapter;
  // used by captions, references and list of figures/tables so all three always match
  let fig-label(fig) = {
    let loc = fig.location()
    let num = numbering(fig.numbering, ..fig.counter.at(loc))
    let chapter = query(selector(heading.where(level: 1)).before(loc))
    // no chapter prefix before the first chapter or in unnumbered chapters (e.g. Resumé)
    if chapter != () and chapter.last().numbering != none {
      let prefix = numbering(chapter.last().numbering, counter(heading).at(loc).first()).trim(".", at: end)
      num = prefix + "." + num
    }
    [#fig.supplement~#num]
  }

  show figure: fig => {
    if fig.numbering == none { return fig }
    show figure.caption: it => [#fig-label(fig): #it.body]
    fig
  }

  // references setup
  // configure equation numbering and spacing
  set math.equation(numbering: "(1)")
  show math.equation: set block(spacing: 2em)

  // configure appearance of equation and figure references
  show ref: it => {
    if it.element != none and it.element.func() == math.equation {
      link(it.element.location(), numbering(it.element.numbering, ..counter(math.equation).at(it.element.location())))
    } else if it.element != none and it.element.func() == figure and it.element.numbering != none {
      link(it.element.location(), fig-label(it.element))
    } else {
      it
    }
  }

  // heading setup
  show heading: it => {
    // find out the final number of the heading counter
    let levels = counter(heading).get()
    let deepest = if levels != () {
      levels.last()
    } else {
      1
    }

    if it.level == 1 {
      // start each new chapter (1st level heading) on odd page like in a book
      page-break()


      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)


      set text(size: size.heading-1)
      show: block.with(above: 15pt, below: 2em, sticky: true)
      if it.numbering != none {
        numbering("1", deepest)
        h(0.75em, weak: true)
      }
      it.body
    } else if it.level == 2 {
      set text(size: size.heading-2)
      show: block.with(above: 30pt, below: 1.75em, sticky: true)
      it
    } else if it.level == 3 {
      set text(size: size.heading-3)
      show: block.with(above: 30pt, below: 1.5em, sticky: true)
      it
    } else if it.level == 4 {
      set text(size: size.heading-4)
      show: block.with(above: 30pt, below: 1.5em, sticky: true)
      it
    } else {
      it
    }
  }
  // ========== END OF GENERAL SETUP ===============

  // cover page
  [
    #set align(center + top)
    #set text(size.title-page-large)
    #lang(university) \
    #lang(faculty) \
    #set text(size.title-page-small)
    #evidence-number \
    #set align(center + horizon)
    #set text(size.title-page-large)
    *#author* \
    #set text(size.title-page-title)
    *#lang(title)* \
    #set text(main-text-size)
    #lang(thesis-type-name.at(thesis-type))
    #set align(left + bottom)
    #lang(supervisor-str): #thesis-supervisor-name \
    #if departmental-advisor != none [
      #lang(departmental-advisor-str): #departmental-advisor \
    ]
    #lang(date) \
  ]
  pagebreak(to: break-to)

  // title page
  [
    #set align(center + top)
    #set text(size.title-page-large)
    #lang(university) \
    #lang(faculty) \
    #set text(size.title-page-small)
    #evidence-number \
    #set align(center + horizon)
    #set text(size.title-page-large)
    *#author* \
    #set text(size.title-page-title)
    *#lang(title)* \
    #set text(main-text-size)
    #lang(thesis-type-name.at(thesis-type))
    #set align(left + bottom)
    #lang(study-program-str): #lang(study-program) \
    #lang(study-field-str): #study-field \
    #lang(training-workplace-str): #workplace \
    #lang(supervisor-str): #thesis-supervisor-name \
    #if departmental-advisor != none [
      #lang(departmental-advisor-str): #departmental-advisor \
    ]
    #lang(date) \
  ]
  pagebreak(to: break-to)

  // assignment: native PDF images (one `image(...)` or an array of them, one per page), each on a full page
  if assignment == none [
    #text(blue)[
      Input your assignment as `.pdf`. The `.pdf` can be generated by AIS in the `Final Theses` section. Use the `assignment` parameter of `thesis`, e.g.\ `assignment: image("assets/assignment.pdf")` \
    ]
  ] else {
    set image(width: 100%)
    for p in (if type(assignment) == array { assignment } else { (assignment,) }) {
      page(margin: 0pt, p)
    }
  }
  pagebreak(to: break-to)

  // honest declaration
  if honest-declaration != none {
    [
      #set align(bottom)
      #if honest-declaration == auto { lang(honest-declaration-str) } else { honest-declaration }
      #v(3em)
      #lang(in-place), #lang(date)
      #set align(right)
      #v(2em)
      #for letter in author {
        [..]
      }\.\.\.\.
      #v(1em)
      #author
    ]
    pagebreak(to: break-to)
  }

  // acknowledgement
  if acknowledgement != none {
    [
      #set text(size: size.section-title)
      *#lang(acknowledgement-str)* \
      #v(10pt)
      #set text(size: main-text-size)
      #set par(leading: 1.5em, justify: true)
      #acknowledgement
    ]
    pagebreak(to: break-to)
  }

  // annotation is done in special way because it is included in both languages regardless of the thesis language
  let annotate(lang-anotate) = block[
    #set text(size: size.section-title)
    *#(en: "Annotation", sk: "Anotácia").at(lang-anotate)* \
    #v(10pt)
    #set text(size: main-text-size)
    #set par(leading: 0.5em)
    #university.at(lang-anotate) \ \
    #upper[#faculty.at(lang-anotate)] \

    #table(
      // setup
      inset: (left: 0pt, right: 3em),
      align: left,
      row-gutter: 0.5em,
      stroke: none,
      columns: 2,
      // content (1 row divided by \n in the code for better clarity)
      (en: "Degree course:", sk: "Študijný program:").at(lang-anotate), study-program.at(lang-anotate),

      (en: "Author:", sk: "Autor:").at(lang-anotate), author,

      if thesis-type.starts-with("bp") [
        #thesis-type-name.at("bp2").at(lang-anotate):
      ] else [
        #thesis-type-name.at("dp3").at(lang-anotate):
      ],
      title.at(lang-anotate),

      (
        en: "Supervisor:",
        sk: if thesis-type.starts-with("bp") [Vedúci bakalárskej práce:] else [Vedúci diplomovej práce:],
      ).at(lang-anotate),
      [#thesis-supervisor-name],

      ..if departmental-advisor != none {
        (
          (en: "Departmental advisor:", sk: "Pedagogický vedúci:").at(lang-anotate),
          departmental-advisor,
        )
      },
    )

    #set text(size: main-text-size)
    #set par(leading: 1.4em, justify: true)
    #date.at(lang-anotate)
    #v(1em)
    #annotations.at(lang-anotate)
  ]

  annotate("sk")
  pagebreak(to: break-to)

  annotate("en")
  pagebreak(to: break-to)

  // table of contents (1)
  set page(numbering: "I")
  // make 1st level headings bold in the outline
  show outline.entry: it => {
    if it.element != none and it.element.func() == heading and it.level == 1 {
      if it.element.numbering == appendix-numbering {
        // guideline form: "Appendix A: Title"; written into the body, not as prefix, so `indent: auto`
        // does not widen the number column of all entries
        strong(link(it.element.location(), it.indented(
          none,
          [#lang(supplements.at("appendix-supplement-singular"))~#it.prefix(): ] + it.inner(),
        )))
      } else {
        strong(it)
      }
    } else if it.element != none and it.element.func() == figure and it.element.numbering != none {
      // "Figure X.Y:" prefix matching captions and references
      link(it.element.location(), it.indented([#fig-label(it.element):], it.inner()))
    } else {
      it
    }
  }

  // table of contents (2)
  outline(title: lang(toc-str), indent: auto)

  // list of abbreviations
  if enabled(list-of-abbrev) [
    #set heading(numbering: none, outlined: false)
    = #lang(list-of-abbrev-str)
    #list-of-abbrev
  ]

  // list of figures
  if enabled(list-of-figures) [
    #outline(title: lang(list-of-figures-str), target: figure.where(kind: image))
  ]

  // list of tables
  if enabled(list-of-tables) [
    #outline(title: lang(list-of-tables-str), target: figure.where(kind: table))
  ]

  // paragraph setting for the body of the thesis
  set par(spacing: 3em, justify: true, leading: 1em)
  // flush first so the first chapter page is 1 with or without blank pages (same as for appendices below)
  page-break()
  set page(numbering: "1")
  counter(page).update(1)
  body

  // display bibliography
  set par(spacing: 2em)
  set heading(numbering: none, outlined: true)
  bibliography
  set par(spacing: 3em, justify: true, leading: 1em)

  // appendices (skipped when there are none, otherwise the flush below adds a blank last page)
  if appendices in (none, []) { return }
  // flush to the next odd page first, so the page counter reset below lands on the first appendix page
  // (otherwise it depends on whether a blank page follows the bibliography)
  page-break()
  set page(numbering: (..nums) => {
    let h = counter(heading).get()
    let n = nums.at(0)
    // "per-appendix": count from the first page of the current appendix; computed here instead of resetting the
    // page counter, because a reset inside the heading would come after it and the ToC would show the old value
    if appendix-page-numbering == "per-appendix" and h.len() > 0 and h.first() > 0 {
      let starts = query(heading.where(level: 1)).filter(x => x.numbering == appendix-numbering)
      n = n - counter(page).at(starts.at(h.first() - 1).location()).first() + 1
    }
    if h.len() > 0 {
      let letter = numbering("A", h.at(0))
      return letter + "-" + str(n)
    }
    return "A-" + str(n)
  })

  set heading(numbering: appendix-numbering, outlined: true)
  counter(heading).update(0)

  show heading.where(level: 1): it => {
    page-break()
    // figures and tables are numbered per appendix (A.1, A.2, ...)
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    set text(size: size.heading-1)
    show: block.with(above: 15pt, below: 2em, sticky: true)
    // guideline form: "Appendix A: Title"
    if it.numbering != none {
      [#lang(supplements.at("appendix-supplement-singular")) #numbering("A", counter(heading).get().first()): ]
    }
    it.body
  }

  // level 2-4 appendix headings are styled by the general heading show rule above

  counter(page).update(1)
  appendices
}
