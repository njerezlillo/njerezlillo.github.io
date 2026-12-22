#!/bin/sh
# Regenera los SVG de los diagramas TikZ (requiere pdflatex y pdftocairo).
# Uso: sh figures/survival/tikz/build.sh  (desde la raíz del proyecto)
cd "$(dirname "$0")"
for f in *.tex; do
  pdflatex -interaction=nonstopmode "$f" > /dev/null
  pdftocairo -svg "${f%.tex}.pdf" "../${f%.tex}.svg"
done
rm -f *.aux *.log *.pdf
