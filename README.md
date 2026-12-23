# TutorGPT

My LaTeX style for creating math competition handouts, lecture notes, and
student and teacher editions.

## UCC LaTeX style

[`ucc.sty`](ucc.sty) provides shared theorem, definition, example and problem
environments, solution visibility controls, headers, a watermark, mathematical
notation, and Traditional Chinese font support.

### Quick start

Place `ucc.sty` beside your `.tex` file and compile with XeLaTeX using a TeX
Live installation. For example:

```latex
\documentclass{scrartcl}
\newcommand{\ChapterNumber}{1}
\newcommand{\NoteTitleEnglish}{Number Theory}
\def\showsolutionsflag{1}
\usepackage{ucc}

\begin{document}
\uccmaketitle
\section{Divisibility}
\begin{problem}
Find the greatest common divisor of $24$ and $36$.
\end{problem}
\begin{soln}
The greatest common divisor is $12$.
\end{soln}
\end{document}
```

Run `xelatex filename.tex` twice to resolve references.

### Options

- Set `\showsolutionsflag` to `0` for the student edition or `1` for the teacher edition, before loading the package.
- Use `nowatermark`, `nohdr`, `secthm`, or `darkmode` to customize the document.
- The default font setup uses Quicksand, Comic Neue, and available CJK fonts.
  Install the fonts locally or place the corresponding font files in a `fonts/`
  directory beside the document. The package also supports `portablefonts`.
- Use `nochinese,nowatermark` for English-only documents without CJK fonts.

Font files and other external assets are not included in this repository.
