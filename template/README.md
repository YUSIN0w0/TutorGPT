# Public Template

`ucc.sty` is the public portable lecture style. It includes the environments
used by the released Chapters 4--7 and a smaller starter example.

The smoke test uses the bundled `fonts/NotoSansTC-Regular.ttf`, which is distributed with `fonts/OFL.txt`. Use `config/ucc-user-config.tex` to change fonts without editing the style or every chapter. Keep any replacement font's license beside the binary.

Use it from a document in `files/` with:

```tex
\usepackage{../template/ucc}
```

The style intentionally has no personal watermark and no absolute home-directory path. Add your own metadata in the document preamble.
