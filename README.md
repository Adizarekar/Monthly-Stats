# Monthly Stats Example

A minimal example demonstrating an R-based reproducible pipeline for monthly official statistics using `targets`, `renv`, tests, and an RMarkdown report.

## Quick start (locally)

1. Clone the repo.
2. Open an R session in the project directory.
3. Initialize environment: `renv::restore()` (or build Docker image below).
4. Run: `Rscript run_monthly.R` or `tar_make()`.

Artifacts: HTML report in `reports/output/` and parquet/CSV outputs in `data_processed/`.

For the interview: open `reports/slides.md` for a 5-slide deck.
