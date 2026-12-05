#!/bin/bash
# Assemble and compile the full paper: main.tex -> main.pdf
set -u
cd "$(dirname "$0")"
BIBS=""
for b in bib/*.bib; do [ -s "$b" ] && BIBS="$BIBS\\addbibresource{$b}
"; done
{
  echo '% Main file: Stochastic, Financial and Econometric Foundations for Omni-Intelligence.'
  echo '\input{preamble}'
  printf '%s' "$BIBS"
  echo '\begin{document}'
  for s in s00_front s01_prelim s02_lenses s03_obscnn s04_walker s05_dynamics s06_star s07_count s08_highdim s09_continuum s10_config s11_oagsi s12_millennium s13_plan; do
    [ -f "sections/$s.tex" ] && echo "\\input{sections/$s}"
  done
  echo '\printbibliography'
  echo '\end{document}'
} > main.tex
pdflatex -interaction=nonstopmode main.tex > /dev/null 2>&1
biber --quiet main > main.biberlog 2>&1
pdflatex -interaction=nonstopmode main.tex > /dev/null 2>&1
pdflatex -interaction=nonstopmode main.tex > /dev/null 2>&1
echo "=== errors:"; grep -n "^!" main.log | head -20
echo "=== undefined citations:"; grep -i "citation.*undefined" main.log | sort -u | head -20
echo "=== undefined references:"; grep -i "reference.*undefined" main.log | sed "s/.*Reference \`\([^']*\)'.*/\1/" | sort -u | head -60
echo "=== multiply defined labels:"; grep -i "multiply" main.log | head -10
echo "=== floats too large for the page:"; grep -n "Float too large" main.log | head -10
echo "=== overfull > 5pt:"; grep -E "Overfull \\\\hbox \(([5-9]|[1-9][0-9]+)\." main.log | head -20
echo "=== biber:"; grep -iE "WARN|ERROR" main.biberlog | grep -v "Missing mandatory field 'editor'" | head -20
pdfinfo main.pdf 2>/dev/null | grep Pages
