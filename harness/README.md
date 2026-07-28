# UCCGEO Minimal Harness

The public Harness is intentionally smaller than the private UCCGEO maintenance workspace. It answers one question first:

> Can a clean machine compile this lecture source and produce the expected PDF?

It does not certify a proof, a diagram, a citation, or redistribution rights. Those require human review and, for geometry, an independent construction check.

## Contents

- `check_lecture.sh`: compile smoke test;
- `skills/pdf-to-tex/SKILL.md`: page-bounded PDF-to-TeX workflow;
- `skills/pdf-cache/SKILL.md`: cache-first workflow to avoid repeatedly sending PDFs to an AI model;
- `skills/geometry-figures/SKILL.md`: GeoGebra-first geometry guidance.

## Run

From the `UCCGEO` project root:

```bash
bash harness/check_lecture.sh files/example_minimal_note.tex
```

For a released chapter:

```bash
bash harness/check_lecture.sh files/UCCGEO_ch4.tex
```

The script deliberately fails loudly when `latexmk` or the source file is missing. It does not download dependencies or send source material to an external service.
