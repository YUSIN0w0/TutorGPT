---
name: public-pdf-to-tex
description: Convert a permitted external PDF into bounded, reviewable XeLaTeX without repeatedly sending the whole PDF to an AI model.
---

# Public PDF-to-TeX Skill

## Scope and rights gate

Use this workflow only when the user has the right to copy, transform, or otherwise process the source. A local cache does not grant redistribution rights. Do not place the source PDF, extracted pages, or copied source text in a public repository unless its license permits that use.

## Workflow

1. Record the source filename, page range, owner / license, and SHA-256 hash.
2. Extract text once with `pdftotext -layout`.
3. Render only the pages needed for the current section with `pdftoppm`.
4. Create a page manifest containing page number, text path, image path, and unresolved visual questions.
5. Give the AI the relevant cached text plus one or a few page images, not the whole PDF.
6. Request only a LaTeX body fragment. Do not let the model invent a preamble, citations, or missing hypotheses.
7. Insert the body into a known starter document and compile with XeLaTeX.
8. Compare the generated source against the source page and manually verify mathematical claims.

## Suggested prompt contract

```text
You are converting only pages 12--13 of a permitted source into XeLaTeX.
Use the cached text at work/source-cache/book-a/pages-12-13.txt and the attached page images.
Return only the LaTeX body. Preserve hypotheses and notation. Do not invent citations.
For an unreadable symbol, write a TODO comment rather than guessing.
For a complex geometry figure, write a TODO figure placeholder and list the required objects.
```

## Acceptance

A conversion is not accepted merely because it compiles. Check:

- theorem and problem statements against the source;
- equation symbols, subscripts, and quantifiers;
- page order and section boundaries;
- figure objects and their relations;
- source attribution and redistribution status.
