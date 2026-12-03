# Issues and TODOs:

## Fixed issues / Completed tasks (first is oldest)
- [x] add `none`/`false` option for list of figures (not show if none)
- [x] add `none`/`false` option for list of tables (not show if none)
- [x] add `none`/`false` option for list of abbreviations (not show if none)
- [x] add parameter for 2nd consultant or supervisor (Departmental advisor / Consultant) SK: Pedagogický vedúci - Konzultant
- [x] fix pagebreaks to be like in a book, where every chapter starts on odd page
- [x] appendices should also start on odd page
- [x] assignment image, dont know if it must be .png .jpg or that typst can input .pdf (test the .pdf input method as it was added in new compiler version 0.13.x i think)
- [x] maybe make honest declaration as user input because of `vypracoval(a)` is gender dependent (NOTE: the slovak version with `vypracoval(a)` is okay and this was not needed to be changed)
- [x] make 1st level headings to be bold/strong in Table of Contents but not in List of figures, and list of tables
- [x] fix bibliography to show in Table of Contents without numbering (it should actually be there as the guidelines say)
- [x] fix 2nd and deeper level headings to not show or show properly in Table of Contents for appendices
- [x] turn off resume heading numbering
- [x] create better organizational strucutre for the `.typ` content files (chapters, appendices, preliminaries, etc.)
- [x] fix page numbering to now show on blank pages before ToC (Table of Contents) and Introduction (on blank pages in general)
- [x] rework how the appendices are handled and imported to the document
- [x] fix heading numbering of appendices (just 1st lvl heading) (ToC is OKAY)
- [x] fix page numbering of appendices
- [x] fix page numbering of appendices in ToC
- [x] add every hand written text as blue or some visible colour to distinguish it from the Lorem Ipsum text
- [x] make all heading further away from its numbering using ~ (NOTE: made only the 1st level headings further away, the rest is not needed, used h())
- [x] add word appendix before the appendix title in ToC and also in the document heading

## TODOs (sorted by priority - first is most important)
- [x] make the numbering for figures (images and tables) to start with the chapter number (e.g. 1.1, 1.2, 2.1, etc.)
  - [x] add colon after the numbering (e.g. Figure 1.1: Figure title) in List of Figures and List of Tables
  - [x] fix the numbering for figures and tables in text when referencing them (it is correct in LoF/LoT and in captions)
  - [x] these fixes caused that `underline links` fearure underlines these references in text so that needs to be addressed (only URL links are underlined now)
  - [x] fix figure and table numbering in appendices (captions) (e.g. Figure A.1, numbered per appendix)
  - [x] figures with `numbering: none` no longer crash the build, figures in unnumbered chapters (Resumé) have no chapter prefix
- [x] fix appendix page counter (first appendix page was A-0 or A-2 depending on whether a blank page followed the bibliography)
- [x] `none` and `false` both hide list of figures/tables/abbreviations (`none` crashed, `false` printed "false")
- [x] appendices in ToC and headings in guideline form `Appendix A: Title` (the "Appendices" label was also misplaced after chapters with formatted titles)
- [x] assignment uses native Typst PDF images instead of `muchpdf` (which broke with Typst 0.15), path is relative to `main.typ`, multiple pages supported
- [x] make honest-declaration and acknowledgement sections optional (not show if none, basically just for testing purposes to toggle off)
- [x] vib/viss (Výskum v .../Research in ...) get a completely separate template in `lib-research.typ`, selected by `thesis-type: "vib"/"viss"`
  - [x] `thesis()` delegates to `research()` in `lib-research.typ`
  - [x] layout based on the VIB research proposal ("výskumný zámer"): title page, Contents, Zadanie, main part, Literatúra; demo in `research-template/main.typ`
  - [ ] uses the template font STIX Two Text (the original zámer used Typst's default Libertinus Serif)
  - [ ] VIB and VISS currently share the same layout; verify against a real VISS document whether it differs
  <!-- - [ ] NOTE: can use plevko's template for inspiration -->
- [x] replace concrete values for text sizes, margins, etc. with variables and make them as parameters for user to change
  - [x] `main-text-size`, `text-sizes` (each size overridable), `auto-scale-text-sizes` (derive sizes from main size), `margin`
- [x] make page numbering position parameter to choose the numbering to be like in a book (on specific side when page is even/odd) or in the middle for just digital version (`"center"`, `"book"`, `none`)
  - [x] `appendix-page-numbering` parameter: `"continuous"` (A-1, A-2, B-3) or `"per-appendix"` (A-1, A-2, B-1)
  - [x] `blank-pages` parameter (`auto` = blank pages only with book numbering, `true`/`false`), first chapter is always page 1
- [x] add some guidelines / explanation to README.md for each param and also for other important stuff
- [x] add list of features to README.md
- [ ] add header for pages to show the chapter name (needs a spec: content, line, which pages)
- [ ] add honest-declaration as an option in translations (unclear what was meant, `honest-declaration` parameter already allows custom text)
- [ ] option to switch the second supervisor label between "Pedagogický vedúci" / "Departmental advisor" and "Konzultant" / "Consultant" (guidelines allow both; unclear what was originally meant)
- [ ] possibly remove trailing dot from heading numbers in ToC and headings (`1.` / `1.1.`), guidelines show `1 ÚVOD`
- [ ] figure kinds other than image/table (e.g. code listings) are not reset per chapter
- [ ] publish to Typst Universe (translations import in `lib.typ` points into `thesis-template/`)
