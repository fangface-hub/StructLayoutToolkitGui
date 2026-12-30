#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

uv run --python 3.14 --locked --group docs python -m sphinx -W -b html docs docs/_build/html
uv run --python 3.14 --locked --group docs python -m sphinx -W -b latex docs docs/_build/latex
make -C docs/_build/latex LATEXMKOPTS="-silent" all-pdf
cp docs/_build/latex/struct-layout-toolkit-gui.pdf docs/_build/html/struct-layout-toolkit-gui.pdf
