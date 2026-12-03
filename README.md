# Unofficial FIIT STU template for final theses in Typst

## About

This is an **unofficial** template for [FIIT STU](https://www.fiit.stuba.sk/) students writing their final theses in Typst. It is based on the official FIIT STU thesis guidelines and the unofficial FIIT STU LaTeX template.

It was created to make writing theses easier with [Typst](https://typst.app/home) rather than `LaTeX` and more accessible to students of the FIIT STU.

## Installation

For local use, first you need to install Typst. You can find the installation instructions and other usefull information on their [Github repository](https://github.com/typst/typst). It is recommended to use `VS Code` with the [tinymist extension](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) for good writing experience, but you can also use any other editor.

Typst 0.14 or newer is required (the assignment is inserted as a native PDF image); `assignment-bibliography` (VIB / VISS) needs Typst 0.15 (multiple bibliographies).

If you want to use this template, because it has not been yet uploaded to [Typst Universe](https://typst.app/universe/) you need to clone this repository and then you can start modying the `.typ` files mainly [main.typ](./thesis-template/main.typ) and other content files in the [thesis-template](./thesis-template/) directory.

When the template will be available on [Typst Universe](https://typst.app/universe/) you will be able to use it directly from there by importing it as a package.

If you do not have or do not want to use Typst locally, you can use the [Typst Web Editor](https://typst.app/). You need to upload the whole project there and you can start editing the `.typ` files.

## Features

- cover page, title page, assignment (PDF), honest declaration, acknowledgement and annotations (SK + EN) in the order required by the FIIT STU guidelines
- English and Slovak thesis language (`thesis-lang`), all fixed texts in [translations.typ](./thesis-template/translations.typ)
- thesis types: BP1, BP2, DP1, DP2, DP3, and the research proposal ("výskumný zámer") for VIB / VISS with its own layout (title page, Contents, Zadanie, main part, Literatúra), example in [research-template/main.typ](./research-template/main.typ)
- book style layout for double-sided print: blank pages so every chapter and appendix starts on an odd (right) page (on by default with `"book"` numbering, configurable), blank pages are not numbered
- page numbering: roman in preliminaries, arabic in the main part, `A-1` style in appendices (continuous `A-1, A-2, B-3` or per appendix `A-1, A-2, B-1`); centered, on the outer edge (`"book"`) or hidden
- table of contents, optional list of abbreviations, list of figures and list of tables
- figures and tables numbered per chapter (`Figure 2.1`, `Table A.1` in appendices), same label in captions, references and lists
- appendices in the guideline form `Appendix A: Title`
- unnumbered References (bibliography) in the table of contents, IEEE or ISO 690 citation style
- configurable text sizes (scaled from the main text size or set one by one) and page margins
- word count helper (in the introduction, can be turned off)

## Usage

Most, if not all of the parameters that you need to set are in the [main.typ](./thesis-template/main.typ) file and are pretty self-explanatory. You can also check the [lib.typ](lib.typ) file for more information on the document setup.

You can change anything anywhere, but be careful with the `lib.typ`. Even some minor changes can break the whole document if you do not know what you are doing.

Example of rendered document can be found in the [thesis.pdf](./thesis-template/thesis.pdf) file.

### Parameters of `thesis`

| Parameter | Default | Description |
|---|---|---|
| `thesis-lang` | `"en"` | language of the thesis, `"en"` or `"sk"` |
| `thesis-type` | `"bp1"` | `"bp1"`, `"bp2"`, `"dp1"`, `"dp2"`, `"dp3"`; `"vib"` / `"viss"` switch to the research proposal template in `lib-research.typ` (see [research-template/main.typ](./research-template/main.typ)); it uses only `thesis-lang`, `paper-size`, `margin`, `title`, `author`, `thesis-supervisor-name`, `study-program`, `date`, `assignment` (text of the "Zadanie" page), `assignment-bibliography`, `bibliography`, `bib-style`, `underline-links` |
| `paper-size` | `"a4"` | paper size |
| `margin` | `auto` | page margins, anything accepted by Typst `page(margin: ...)`, e.g. `(x: 2.5cm, y: 2.5cm)` |
| `page-numbering-position` | `"center"` | `"center"`, `"book"` (outer edge, for double-sided print) or `none` (no page numbers) |
| `appendix-page-numbering` | `"continuous"` | `"continuous"` (`A-1, A-2, B-3, ...`) or `"per-appendix"` (`A-1, A-2, B-1, ...`) |
| `blank-pages` | `auto` | add blank pages so every part/chapter starts on an odd (right) page; `auto` = only with `"book"` numbering, `true`/`false` = always/never |
| `evidence-number` | `"FIIT-XXXXX-XXXXXX"` | thesis ID from AIS |
| `title` | | `(en: "...", sk: "...")`, both languages are needed for the annotations |
| `author` | | name with titles |
| `thesis-supervisor-name` | | name with titles |
| `departmental-advisor` | | name with titles or `none` |
| `study-program` | | `(en: "...", sk: "...")` |
| `study-field`, `workplace` | | in the language of the thesis |
| `date` | | `(en: "2026, May", sk: "Máj 2026")` |
| `assignment` | `none` | `image("assets/assignment.pdf")`, or an array of images for more pages, e.g. `(image("assets/assignment.pdf", page: 1), image("assets/assignment.pdf", page: 2))`; path is relative to `main.typ` |
| `assignment-bibliography` | `none` | VIB / VISS only: literature of the "Zadanie" page, e.g. `bibliography("refs_dp0_assignment.bib")`; lists all entries of the file with its own numbering, separate from `bibliography` |
| `bibliography` | `none` | e.g. `bibliography("refs.bib")` |
| `bib-style` | `"ieee"` | or `"iso-690-numeric"`, `"iso-690-author-date"` |
| `underline-links` | `true` | underline URL links (references to figures, sections etc. are never underlined) |
| `annotations` | | `(sk: [...], en: [...])`, 150-200 words each |
| `acknowledgement` | | content, or `none` to leave the page out |
| `honest-declaration` | `auto` | `auto` uses the text from `translations.typ`, your own content replaces it, `none` leaves the page out |
| `list-of-abbrev` | `none` | content (table of abbreviations), or `none`/`false` to leave it out |
| `list-of-figures`, `list-of-tables` | `true` | `false` or `none` to leave them out |
| `appendices` | `[]` | content of the appendices, each 1st level heading is one appendix |
| `main-text-size` | `12pt` | size of the main text |
| `auto-scale-text-sizes` | `true` | derive the other sizes from `main-text-size` using the 12pt proportions, otherwise use the fixed 12pt-based sizes |
| `text-sizes` | `(:)` | override single sizes: `heading-1`..`heading-4`, `caption`, `table`, `title-page-title`, `title-page-large`, `title-page-small`, `section-title`, e.g. `(heading-1: 24pt)` |

## First time users to Typst

Using Typst is pretty simple, and pretty straightforward. It is basically combination of `LaTeX` and `Markdown`. They have a solid [documentation](https://typst.app/docs/reference/) and also this basic [tutorial](https://typst.app/docs/tutorial/) on their website which you can follow.

## Contributing

If you want to help with perfecting this template, feel free to create an issue or a pull request. Hopefully all tasks that need to be implemented are listed in the [TODO.md](TODO.md) file.

## Credits

- [Unofficial FIIT STU LaTeX Template](https://www.overleaf.com/latex/templates/stu-fiit-bachelor-thesis-template-slovak-university-of-technology/pppyykvvhqgq)
- [Official FIIT STU thesis guidelines](https://www.fiit.stuba.sk/studium/bakalarsky-projekt/bp.html?page_id=1862) ([PDF example](https://www.fiit.stuba.sk/buxus/docs/organizacia_studia/pokyny/ZP-clenenie-pokyny_2022.pdf))
- [charged-ieee Typst package](https://typst.app/universe/package/charged-ieee) - Inspiration for this template
- [wordometer Typst package](https://typst.app/universe/package/wordometer/) - Used package for word count

## License

This project is licensed under the `MIT` License. See the [LICENSE](LICENSE) file for more details.