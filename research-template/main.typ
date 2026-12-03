// Research proposal ("výskumný zámer") for VIB / VISS, uses the separate template in lib-research.typ.
// Same `thesis.with(...)` as a thesis; only these parameters are used: thesis-lang, thesis-type, paper-size, margin,
// title, author, thesis-supervisor-name, study-program, date, assignment, assignment-bibliography, bibliography,
// bib-style, underline-links.
#import "../lib.typ": thesis

#show: thesis.with(
  thesis-lang: "sk", // for English, use "en"
  thesis-type: "vib", // "vib" (Výskum v informačnej bezpečnosti) or "viss" (Výskum inteligentných softvérových systémov)
  title: (
    en: "The title of the thesis",
    sk: "Názov práce",
  ),
  author: "Bc. Antonio Margheriti", // "name surname" with titles in double quotes
  thesis-supervisor-name: "Ing. Enzo Gorlomi, PhD.", // "name surname" with titles in double quotes
  study-program: (
    en: "Information Security",
    sk: "Informačná bezpečnosť",
  ),
  date: (en: "2025, November", sk: "November 2025"),

  // "Zadanie" page, the title is added automatically above this text
  // - one paragraph, 150-200 words introducing the research problem in the context of the current state,
  //   incl. motivation and the tasks (2nd person plural: Analyzujte... Navrhnite... Implementujte... Overte...)
  assignment: [
    #lorem(170)
  ],
  // 2-3 research publications showing the research nature of the problem and its relevance, listed under the
  // assignment with their own numbering (all entries of the file are listed, no need to cite them)
  assignment-bibliography: bibliography("refs_dp0_assignment.bib"),

  // style alternative "iso-690-numeric" or "iso-690-author-date", default: "ieee"
  bibliography: bibliography("../thesis-template/refs.bib"),
  bib-style: "ieee",
)

// the document should have 8-10 standard pages (~2000-2500 words)

= Úvod

#lorem(150) @vaswani2023attentionneed

= Motivácia
// - Pomenovanie problému
// - Čo ideme riešiť
// - Prečo je tento problém dôležitý
// - Prečo ho treba riešiť

#lorem(200) #footnote[#link("https://typst.app/")]

= Analýza stavu problematiky
// - Stručne analýza minimálne z citovanej literatúry
// - (opierať sa o existujúce práce, ktoré treba aj korektne citovať, táto časť bude mať najväčší rozsah, môžete
//   štruktúrovať na menšie časti, používajte odrážky, píšte síce súvislé vety, ale nie „romány")
// - minimálne 3 ďalšie zdroje študijnej literatúry

#lorem(80)

== Prvá oblasť
#lorem(150) @einstein2005albert

== Druhá oblasť
#lorem(150) @newton

= Rozpracovanie problému
// - Tézy, výskumné otázky
// - (na základe analýzy súčasného stavu - aké sú vaše výskumné otázky/tézy, kde vidíte otvorené výskumné problémy,
//   ktoré má zmysel riešiť? je to pokračovanie/rozpracovanie stručnej úvodnej časti pomenovania problému)
// - Motivácie, ciele a predpokladané výstupy DP.

== Výskumné otázky
- #lorem(15)
- #lorem(12)

== Návrh riešenia
#lorem(150)

= Plán práce na projekte
// Plán na tri semestre pre spracovanie DP1, DP2, DP3.

== DP1
- #lorem(60)
- #lorem(50)

== DP2
- #lorem(10)
- #lorem(20)

== DP3
- #lorem(30)
- #lorem(40)
