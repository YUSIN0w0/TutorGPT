# Ch4--Ch7 Release Manifest

The first content release includes the student-facing lecture source, final PDF, and every external figure asset referenced by the chapter. Keep the current relative directory structure.

## Student-facing files

| Chapter | TeX source | PDF | Extra TeX source |
|---|---|---|---|
| 4 | `files/UCCGEO_ch4.tex` | `files/UCCGEO_ch4.pdf` | `files/UCCGEO_ch4_problem_457_figure.tex` |
| 5 | `files/UCCGEO_ch5.tex` | `files/UCCGEO_ch5.pdf` | none currently referenced outside the chapter |
| 6 | `files/UCCGEO_ch6.tex` | `files/UCCGEO_ch6.pdf` | none currently referenced outside the chapter |
| 7 | `files/UCCGEO_ch7.tex` | `files/UCCGEO_ch7.pdf` | none currently referenced outside the chapter |

## Figure assets

```text
figures/decorations/我的刀盾.png
figures/decorations/nazicat.png
figures/decorations/eggler.png
figures/decorations/巴巴.jpeg
figures/decorations/友情終結者2.jpg
figures/decorations/友情終結者3.jpg
figures/inserted/problem-4-28-isogonal-oncircle.jpg
```

Most geometry figures are embedded TikZ in the chapter sources. The Ch4 helper `.tex` file is still a release dependency and must travel with Ch4.

`config/released-crossrefs.tex` is a small label snapshot for references to
earlier chapters. It contains no unreleased chapter prose, but it is required
for standalone Ch4--Ch7 compilation without the private auxiliary files.

## Do not include as chapter assets

- `sources/pdfs/egmo/`;
- `build/latex-build/`;
- `tmp/` and geometry campaign state;
- unrelated decoration images not referenced by Ch4--Ch7;
- `*_sol.tex` and `*_sol.pdf` unless solutions are explicitly part of the release.

## Compile check

```bash
for n in 4 5 6 7; do
  bash harness/check_lecture.sh "files/UCCGEO_ch${n}.tex"
done
```

The released snapshot keeps the cross-chapter labels needed by Ch4--Ch7, so a
clean compile does not depend on private auxiliary files. Remaining LaTeX
warnings such as overfull boxes are layout-review items, not missing assets.
