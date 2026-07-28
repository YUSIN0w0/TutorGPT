# UCCGEO Lecture Kit

UCCGEO is a XeLaTeX lecture-note template and a small AI authoring Harness for teachers who want to create bilingual mathematics notes.

This first GitHub draft contains:

- a portable lecture style and macOS editor configuration;
- a one-file personalization workflow for fonts and local preferences;
- PDF-to-TeX and PDF-cache skills;
- guidance for teachers to draw and verify geometry in GeoGebra, then give exported assets to the AI agent for integration;
- a guided workflow prompt that leads a teacher through the whole lecture-building process one step at a time;
- student-facing Chapters 4--7, their final PDFs, and the figure assets they reference.

## Start here

New users should read [docs/GETTING_STARTED.md](docs/GETTING_STARTED.md) and
follow its first ten steps in order: install the ChatGPT desktop app, create a
folder, download this repository, install MacTeX and an editor, run the example,
then duplicate the example file for a first lecture note.

## Quick smoke test

Install MacTeX, then run from this repository root:

```bash
bash harness/check_lecture.sh files/example_minimal_note.tex
```

The example should produce a one-page PDF with English and Traditional Chinese text. To compile the released chapters:

```bash
for n in 4 5 6 7; do
  bash harness/check_lecture.sh "files/UCCGEO_ch${n}.tex"
done
```

Read [docs/GETTING_STARTED.md](docs/GETTING_STARTED.md) before changing the workflow. Use [docs/CUSTOMIZATION_PROMPT.md](docs/CUSTOMIZATION_PROMPT.md) to let an AI assistant create `config/ucc-user-config.tex` instead of editing every chapter.

For a more guided experience, paste [docs/GUIDED_WORKFLOW_PROMPT.md](docs/GUIDED_WORKFLOW_PROMPT.md) into an AI agent and let it lead the process one confirmed step at a time.

The chapter sources use relative paths to `figures/` and `template/`; keep the repository layout intact.
