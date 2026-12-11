#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
# Dependencies: Graphviz, Pandoc, XeLaTeX, DejaVu fonts.
dot -Tpng -Gdpi=180 assets/workflow.dot -o assets/workflow.png
cd docs
pandoc technical-reference.md -o technical-reference.pdf --pdf-engine=xelatex -V mainfont='DejaVu Serif' -V sansfont='DejaVu Sans' -V monofont='DejaVu Sans Mono' -V documentclass=article
