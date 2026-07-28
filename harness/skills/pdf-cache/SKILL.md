---
name: public-pdf-cache
description: Build a local page-bounded cache for PDF-to-TeX work so an AI assistant does not repeatedly reread the same PDF.
---

# Public PDF Cache Skill

The cache is a retrieval aid, not a second copy for publication. Keep it outside the public release unless the source license explicitly allows redistribution.

## One-time preparation

```bash
PDF="$1"
NAME="${2:-source}"
CACHE="work/source-cache/$NAME"
mkdir -p "$CACHE/pages"
pdfinfo "$PDF" > "$CACHE/pdfinfo.txt"
pdftotext -layout "$PDF" "$CACHE/full.txt"
shasum -a 256 "$PDF" > "$CACHE/SHA256SUMS"
```

Render a page only when a figure or layout question requires it:

```bash
pdftoppm -png -r 160 -f 12 -l 12 "$PDF" "$CACHE/pages/page"
```

## Retrieval notes

Maintain three small files alongside the cache:

- `manifest.md`: page ranges and the section they support;
- `notation.md`: symbols, abbreviations, and translation choices;
- `open-questions.md`: unreadable symbols, uncertain figures, and items requiring human review.

For a revision, retrieve the relevant text slice and page image from the cache. Reuse the hash and manifest. Do not attach the whole PDF again unless the task genuinely spans the whole document.

## Suggested page slice

```bash
awk 'NR >= 1200 && NR <= 1450' work/source-cache/source/full.txt \
  > work/source-cache/source/pages-12-13.txt
```

The line range is only a retrieval convenience; always record the actual PDF page numbers in `manifest.md`. If text extraction loses the page boundary, use a page-aware extraction or a small page-specific `pdftotext -f ... -l ...` call.

## Failure modes

- Scanned PDF: run OCR locally or use page images; mark uncertain text explicitly.
- Multi-column PDF: compare `-layout` output with the page image.
- Dense geometry figure: cache the crop and use the GeoGebra-first figure workflow.
- Repeated model mistakes: update `open-questions.md`; do not keep resending the entire PDF.
