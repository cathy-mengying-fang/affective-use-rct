# affective-use-rct

Data and analysis code for a four-week randomized controlled trial of how chatbot modality (text, neutral voice,
engaging voice) and conversation type (open-ended, non-personal, personal) affect loneliness, socialization,
emotional dependence on AI and problematic AI use (N = 981).

## Contents

```
analysis/                  the six analyses, run in order (01-06)
R/setup.R, py/setup.py     shared loaders and helpers for the R and Python analyses
data/                      de-identified data; columns documented in data/codebook.md
materials/classifiers/     classifier definitions and display names
output/                    written by the analyses
```

| # | Analysis | Format |
|---|---|---|
| 01 | [Sample and descriptives](analysis/01_sample_and_descriptives.ipynb) | Python notebook |
| 02 | [Manipulation checks](analysis/02_manipulation_checks.ipynb) | Python notebook |
| 03 | [Regression models](analysis/03_regressions.Rmd) | R Markdown |
| 04 | [Equivalence tests and sensitivity power](analysis/04_equivalence_and_power.Rmd) | R Markdown |
| 05 | [Duration mediation](analysis/05_mediation.Rmd) | R Markdown |
| 06 | [Conversation behaviors](analysis/06_conversation_behaviors.ipynb) | Python notebook |

Notebooks are saved with their outputs and each R Markdown file has a rendered `.html` next to it, so results can be
read without running anything. Each analysis writes its tests to `output/statistics/<analysis>.csv` (one row per
test) and its estimates to `output/results/<analysis>_<item>.csv`.

Each analysis section starts with a *Paper:* line naming the figures and tables it produces. Not produced by the
code: Figure 1 (study design), Tables S1–S2 (conversation topics; study materials), Tables S3–S4 (classifier prompts;
in `materials/classifiers/`), Table S5 (literature norms), Table S22 (demographics beyond age and gender; withheld)
and Tables S25–S28 (human validation of the classifiers; annotation data not released).

## Running

```
pip install -r requirements.txt
Rscript -e 'install.packages(c("tidyverse", "sandwich", "lmtest", "emmeans", "lme4", "lmerTest", "clubSandwich", "mediation", "jsonlite", "rmarkdown", "knitr"))'
./run_all.sh
```

R Markdown also needs Pandoc (included with RStudio). Versions used: `requirements.txt` and `R_session_info.txt`.
Analysis 06 reads results written by 03, so run 03 first when running analyses individually. Analyses 04 and 05
take about 15-20 minutes each the first time; later runs use the cache.

## Data use

The data contain no conversation text, free-text answers, timestamps or contact and platform IDs. Of the
demographics, only age and gender are included. The data are de-identified, not anonymous: do not attempt to
re-identify participants or link the data to other sources.

## Citation and license

Citation: [`CITATION.cff`](CITATION.cff). License: code under MIT ([`LICENSE`](LICENSE)); data and outputs under CC BY 4.0 ([`LICENSE-data.md`](LICENSE-data.md)).
