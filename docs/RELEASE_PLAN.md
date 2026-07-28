# UCCGEO Public Release Plan

這份文件把目前的 UCCGEO 工作區整理成一個適合 GitHub 公開、也適合第一次使用 AI 製作講義的最小版本。它是發布前的範圍與 provenance checklist，不代表目前整個工作區已經可以直接公開。

## 1. Recommended public repository

```text
uccgeo-lecture-kit/
├── README.md
├── LICENSE-CODE.md
├── LICENSE-DOCS.md
├── NOTICE.md
├── latexmkrc
├── .gitignore
├── .vscode/
│   ├── extensions.json
│   └── settings.json
├── docs/
│   ├── GETTING_STARTED.md
│   ├── CUSTOMIZATION_PROMPT.md
│   ├── CHAPTER_PROVENANCE_TEMPLATE.md
│   └── RELEASE_PLAN.md
├── config/
│   └── ucc-user-config.tex.example
├── template/
│   ├── ucc.sty
│   ├── lecture.tex
│   ├── fonts/
│   │   ├── NotoSansTC-Regular.ttf
│   │   └── OFL.txt
│   └── README.md
├── examples/
│   ├── minimal_note.tex
│   └── expected-output.md
├── chapters/
│   ├── ch4/                 # .tex + .pdf + referenced figures
│   ├── ch5/                 # .tex + .pdf + referenced figures
│   ├── ch6/                 # .tex + .pdf + referenced figures
│   └── ch7/                 # .tex + .pdf + referenced figures
├── harness/
│   ├── check_lecture.sh
│   ├── README.md
│   └── skills/
│       ├── pdf-to-tex/SKILL.md
│       ├── pdf-cache/SKILL.md
│       └── geometry-figures/SKILL.md
└── scripts/
    └── install-macos.sh        # optional; keep it small and inspectable
```

The current workspace may use `UCCGEO/files/` as its canonical document bucket. A public repository can either preserve that layout or rename it to `chapters/` and `examples/`; do not maintain two live copies of the same `.tex` file.

## 2. Release now

These are the pieces that form the minimum usable kit:

| Item | Public status | Notes |
|---|---|---|
| A small, portable `ucc.sty` | Release | Remove absolute home-directory paths and make the watermark opt-in or configurable. |
| One OFL-licensed CJK fallback font | Release | The smoke test includes `template/fonts/NotoSansTC-Regular.ttf` and its `OFL.txt`; Quicksand and Comic Neue remain optional. |
| One minimal lecture template | Release | It should compile with XeLaTeX before any chapter is added. |
| `latexmkrc` | Release | Keep final PDFs beside sources and auxiliary files under `build/latex-build/`. |
| VS Code / Cursor settings | Release | Use `${workspaceFolder}`, UTF-8, and XeLaTeX; never publish machine-specific paths. |
| One-file personalization prompt | Release | Generate `config/ucc-user-config.tex` instead of editing every chapter. |
| Minimal Harness | Release | Compile check, output check, and a short provenance checklist. |
| PDF-to-TeX skill | Release | Provider-neutral; it must not assume a private API key or a particular AI vendor. |
| PDF cache / low-token skill | Release | Cache text, page images, hashes, and page-level notes. |
| GeoGebra-to-TeX guidance | Release | Recommend GeoGebra plus an export plugin for geometry figures. |
| Ch4--Ch7 source and final PDFs | Release | Publish the student-facing `.tex` and `.pdf` files together. |
| Ch4--Ch7 figure assets | Release | Include every external image and the Ch4 helper `.tex` figure source. |
| A synthetic example and expected output | Release | This is the user's smoke test after cloning. |

## 3. Release Ch4--Ch7 with their figures

The first content release includes the student-facing Ch4--Ch7 lecture notes and all assets needed to compile them. The current workspace manifest is in [CHAPTER_RELEASE_MANIFEST.md](CHAPTER_RELEASE_MANIFEST.md).

Keep the existing relative directory structure. Do not flatten `figures/` unless all chapter paths are updated together.

For every chapter, record:

1. Which paragraphs, theorem statements, solutions, figures, and translations are your own.
2. Which parts were transcribed, translated, adapted, or redrawn from an external source.
3. The source / attribution note for the resulting text, figures, and PDF.
4. Whether every included image, font, icon, and hyperlink has a compatible license.
5. Whether the final PDF and the editable `.tex` source have the same release boundary.

Do **not** publish `sources/pdfs/egmo/`, copied textbook PDFs, extracted source text, or private reference scans merely because Ch4--Ch7 are being published. The chapter source and its figure assets are the public content set; the external source archive is not.

Recommended chapter packaging:

```text
chapters/ch4/
├── UCCGEO_ch4.tex
├── figures/                 # only figures whose rights are cleared
├── README.md                # source and license statement
└── PROVENANCE.md            # page / paragraph / figure audit
```

The full solution files (`*_sol.tex`) remain a separate decision. The default first release is the student-facing Ch4--Ch7 notes plus their figures.

## 4. Keep private or omit

- `sources/pdfs/` and extracted copies of external books.
- `tmp/`, `build/`, caches, previews, compare artifacts, and session state.
- `.venv*`, editor state, shell history, logs, and API credentials.
- Internal campaign files for Ch1--Ch10, figure registries, approval state, and private review notes.
- Absolute paths containing a home directory or a private project name.
- Personal watermark text, private hyperlinks, personal images, and unpublished decorations unless intentionally replaced.
- Font binaries unless their redistribution license is explicit and compatible.
- Any file whose license is unknown. Mark it `NEEDS_RIGHTS_REVIEW` instead of guessing.

## 5. License split

Do not force code, documentation, and lecture content into one license by habit. A practical arrangement is:

- template, scripts, and Harness: an OSI-approved software license such as MIT;
- documentation and prompts: a documentation license such as CC BY 4.0;
- lecture content: a separate license only after the external-source audit.

This is a packaging recommendation, not a legal determination. The repository should contain `NOTICE.md` and a short per-folder license note before the first public push.

## 6. Public acceptance gate

Before publishing, a clean clone must be able to:

1. install or locate XeLaTeX;
2. open the example in VS Code or Cursor;
3. save a UTF-8 Chinese `.tex` file;
4. compile automatically on save;
5. run `bash harness/check_lecture.sh files/example_minimal_note.tex`;
6. produce a readable PDF without a private absolute path;
7. explain which files are examples, which are reusable tools, and which are content.

The first public tag should contain the example, Harness, and the Ch4--Ch7 content set. That gives users both a reliable installation test and real lecture material to inspect.
