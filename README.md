# Introduction to R Shiny — cumulative draft, Chapters 1–16

Install R, RStudio (optional), and Quarto CLI. In R run:

```r
install.packages(c("shiny","ggplot2","plotly","DT","dplyr","bslib","quarto","knitr","rmarkdown"))
```

Run `quarto render` from this project directory to render the book. Code blocks are displayed, not executed by the book. Run standalone apps using e.g. `shiny::runApp("apps/ch05-example01")`. The report example requires Quarto CLI. The dataset is synthetic, generated independently for this draft, not the original Statistics in Action dataset. No R or Quarto runtime was available for verification.

## Phase 4
Chapters 9–12 and 16 additional applications. Install additional packages with `install.packages(c("survival", "metafor"))`. Synthetic patient and study data are instructional only. R execution and Quarto rendering are not verified.

## Phase 5
Chapters 13–16, six additional runnable app source directories, and six capstone briefs. Additional optional packages: testthat, shinytest2, rsconnect, shinylive, renv. R and Quarto runtime testing remains pending.

## Phase 6
Seven appendices and sixteen extended worked investigations added. Appendix G addresses the new investigations, not every original exercise. R and Quarto execution pending.

## Phase 7
Application gallery, source ZIPs, six capstone starters, optional Shinylive export script and QA scripts. See QA.md. Browser exports and runtime tests are pending.

## Phase 9: ebook integration
Cover, navigation, preface, author page and custom CSS are integrated. Render with `quarto render --to html`. To add browser demos, install shinylive in R and PyYAML in Python, run `Rscript scripts/export-browser.R`, then `python scripts/integrate-browser.py` and render again. Verify the resulting site over HTTP, not file://. Browser exports, R execution and Quarto rendering remain unverified. The cover dashboard is illustrative.

## Phase 10: GitHub build automation
See [PUBLISHING.md](PUBLISHING.md) for upload and review instructions. The workflow builds and uploads a website artifact without deploying it. CI execution remains unverified.

## Offline editions (Phase 11)

The `editions/` folder contains preliminary PDF and EPUB copies generated from the current manuscript using ReportLab and Pandoc, respectively. They are static and do not execute R. Source archives referenced in the offline editions are in `downloads/`. The Quarto configuration now also supports `quarto render --to pdf` and `quarto render --to epub`; these native Quarto builds remain untested. The GitHub workflow attempts both formats after installing TinyTeX. The manuscript is not yet the planned 420-page textbook.
