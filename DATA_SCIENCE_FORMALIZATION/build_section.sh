#!/bin/bash
# Standalone build of ONE section, e.g.:  ./build_section.sh s04_walker
# Produces _test_<name>.pdf and _test_<name>.log in this directory.
set -u
cd "$(dirname "$0")"
S="$1"
[ -f "sections/$S.tex" ] || { echo "no such section file sections/$S.tex"; exit 2; }
{
  echo '\input{preamble}'
  for b in bib/*.bib; do [ -f "$b" ] && echo "\\addbibresource{$b}"; done
  echo '\begin{document}'
  echo "\\input{sections/$S}"
  echo '\printbibliography'
  echo '\end{document}'
} > "_test_$S.tex"
J="_test_$S"
pdflatex -interaction=nonstopmode -halt-on-error "$J.tex" > /dev/null 2>&1
biber --quiet "$J" > "$J.biberlog" 2>&1
pdflatex -interaction=nonstopmode "$J.tex" > /dev/null 2>&1
pdflatex -interaction=nonstopmode "$J.tex" > /dev/null 2>&1
echo "=== LaTeX errors (must be empty):"
grep -n "^!" "$J.log" | head -20
echo "=== Undefined citations (must be empty):"
grep -i "citation.*undefined" "$J.log" | sort -u | head -20
echo "=== Undefined references (only labels of OTHER sections are acceptable):"
grep -i "reference.*undefined" "$J.log" | sed 's/.*Reference `\([^'"'"']*\).*/\1/' | sort -u | head -40
echo "=== Floats too large for the page (must be empty):"
grep -n "Float too large" "$J.log" | head -10
echo "=== Overfull boxes > 5pt:"
grep -E "Overfull \\\\hbox \(([5-9]|[1-9][0-9]+)\." "$J.log" | head -10
echo "=== biber warnings/errors:"
grep -iE "WARN|ERROR" "$J.biberlog" | head -10
echo "=== Pages:"
pdfinfo "$J.pdf" 2>/dev/null | grep Pages
