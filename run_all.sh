#!/usr/bin/env bash
# Runs every analysis in order (03 writes results read by 06): notebooks are executed in place,
# R Markdown files are rendered to HTML.
set -euo pipefail
cd "$(dirname "$0")/analysis"
for f in 01_sample_and_descriptives 02_manipulation_checks 03_regressions \
         04_equivalence_and_power 05_mediation 06_conversation_behaviors; do
  echo "== $f"
  if [ -f "$f.ipynb" ]; then
    jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=-1 "$f.ipynb"
  else
    Rscript -e "rmarkdown::render('$f.Rmd', quiet = TRUE)"
  fi
done
echo "All analyses run."
