#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE="${1:-files/example_minimal_note.tex}"

if [[ "$SOURCE" = /* ]]; then
  TEX_PATH="$SOURCE"
else
  TEX_PATH="$ROOT_DIR/$SOURCE"
fi

if [[ ! -f "$TEX_PATH" ]]; then
  printf 'ERROR: source file not found: %s\n' "$TEX_PATH" >&2
  exit 2
fi

if ! command -v latexmk >/dev/null 2>&1; then
  printf 'ERROR: latexmk is not installed or is not on PATH. Install MacTeX.\n' >&2
  exit 2
fi

printf 'Compiling %s\n' "$TEX_PATH"
(
  cd "$ROOT_DIR"
  latexmk -r "$ROOT_DIR/latexmkrc" -xelatex \
    -interaction=nonstopmode -halt-on-error "$TEX_PATH"
)

PDF_PATH="${TEX_PATH%.tex}.pdf"
if [[ ! -f "$PDF_PATH" ]]; then
  printf 'ERROR: compilation returned but PDF was not created: %s\n' "$PDF_PATH" >&2
  exit 1
fi

printf 'PASS: %s\n' "$PDF_PATH"
