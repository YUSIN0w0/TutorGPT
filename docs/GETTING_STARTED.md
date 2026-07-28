# UCCGEO Lecture Kit: Getting Started

This guide is bilingual because the kit is intended for teachers who may write in English, Traditional Chinese, or both. The public workflow is deliberately small: write a `.tex` file, ask an AI assistant for a draft, draw and verify geometry yourself in GeoGebra when possible, give the exported asset to the AI for integration, and compile with XeLaTeX.

這份教學中英文並列。公開版刻意只保留最簡單的工作流：寫一個 `.tex` 檔、請 AI 產生草稿、由使用者自己用 GeoGebra 畫圖並驗證，再把匯出的檔案交給 AI 整合，最後用 XeLaTeX 編譯。

## 0. Start here: the simple setup

### English: do these steps first

1. Download and install the [ChatGPT desktop app for macOS](https://chatgpt.com/download/), then sign in. Use ChatGPT for drafting and discussion.
2. Open Finder and create a new folder, for example `Documents/UCCGEO-lecture`.
3. On the GitHub page, click the green **Code** button, choose **Download ZIP**, unzip it, and put the unzipped repository inside `UCCGEO-lecture`.
4. Install **MacTeX** by opening the downloaded installer and following the installation steps. It provides XeLaTeX and `latexmk`.
5. Install **VS Code** or **Cursor**, then install the **LaTeX Workshop** extension.
6. Open the unzipped repository folder in VS Code or Cursor. Open the folder itself, not only the `files/` subfolder.
7. Open Terminal, move into the repository folder, and run the example:

   ```bash
   bash harness/check_lecture.sh files/example_minimal_note.tex
   ```

8. Confirm that `files/example_minimal_note.pdf` was created. If it opens and shows English, Traditional Chinese, a theorem, and a problem, the basic setup is working.
9. Duplicate `files/example_minimal_note.tex`, rename the copy, and start writing your own note. For example: `files/my_first_note.tex`.
10. Ask ChatGPT for one section at a time, paste the returned LaTeX body into your `.tex` file, and save. LaTeX Workshop should compile automatically.

If you use Codex inside the ChatGPT desktop app, select the repository folder as its workspace. If your ChatGPT setup cannot open a local folder, attach only the relevant `.tex` file and the small context it needs; keep the actual source files in VS Code or Cursor.

### 繁體中文：先照這十步做

1. 先下載並安裝 [macOS 版 ChatGPT 桌面 App](https://chatgpt.com/download/)，登入帳號。ChatGPT 用來討論與產生講義草稿。
2. 打開 Finder，建立一個新資料夾，例如 `Documents/UCCGEO-lecture`。
3. 在 GitHub 頁面按綠色的 **Code**，選 **Download ZIP**，解壓縮後，把解壓縮出來的 repo 資料夾放進 `UCCGEO-lecture`。
4. 打開下載好的安裝檔安裝 **MacTeX**，依照畫面按步驟完成。它會提供 XeLaTeX 和 `latexmk`。
5. 安裝 **VS Code** 或 **Cursor**，再安裝 **LaTeX Workshop** extension。
6. 用 VS Code 或 Cursor 開啟解壓縮後的 repo 資料夾。要開啟最外層資料夾，不是只開 `files/`。
7. 打開 Terminal，進入 repo 資料夾，執行最小範例：

   ```bash
   bash harness/check_lecture.sh files/example_minimal_note.tex
   ```

8. 確認 `files/example_minimal_note.pdf` 已經產生。打開它，如果看得到英文、繁體中文、定理框和題目框，代表基本設定完成。
9. 複製 `files/example_minimal_note.tex`，重新命名後開始寫自己的講義，例如 `files/my_first_note.tex`。
10. 請 ChatGPT 一次產生一個小節，把回傳的 LaTeX body 貼進 `.tex` 檔，存檔。LaTeX Workshop 應該會自動編譯。

如果你在 ChatGPT 桌面 App 裡使用 Codex，請把 repo 資料夾選成 workspace。如果你的 ChatGPT 設定不能直接開啟本機資料夾，就只上傳相關的 `.tex` 檔和必要的小段上下文；真正的原始檔仍然放在 VS Code 或 Cursor 裡管理。

### The shortest version / 最短版本

```text
下載 ChatGPT 桌面 App
→ 建立 UCCGEO-lecture 資料夾
→ 下載並解壓縮 GitHub repo
→ 安裝 MacTeX、VS Code/Cursor、LaTeX Workshop
→ 開啟 repo 資料夾
→ 執行 example smoke test
→ 複製 example_minimal_note.tex
→ 請 AI 產生一個小節
→ 存檔並查看 PDF
```

### First message to the AI / 第一次貼給 AI 的訊息

After opening the repository folder in your AI coding workspace, paste this
message. It tells the AI to start with the smallest safe task:

```text
You are working inside the opened UCCGEO lecture repository.
First read README.md, docs/GETTING_STARTED.md, and files/example_minimal_note.tex.
Do not edit the template or released chapters yet.
Run:
  bash harness/check_lecture.sh files/example_minimal_note.tex
Then tell me whether the setup is complete and what the next smallest step is.
```

開啟 repo 資料夾後，把下面這段貼給 AI。它會先做最小檢查，不會一開始就修改大量檔案：

```text
你現在在已開啟的 UCCGEO 講義 repo 裡工作。
請先閱讀 README.md、docs/GETTING_STARTED.md、files/example_minimal_note.tex。
先不要修改 template 或已發布的章節。
請執行：
  bash harness/check_lecture.sh files/example_minimal_note.tex
然後告訴我設定是否完成，以及下一個最小步驟是什麼。
```

如果你希望 AI 不只是回答問題，而是完整帶你從環境設定、範例講義、內容規劃、逐節撰寫、GeoGebra 圖形、PDF cache 到發布前檢查，請改用 [GUIDED_WORKFLOW_PROMPT.md](GUIDED_WORKFLOW_PROMPT.md)。它會要求 AI 每次只帶一個步驟，等待你回覆後才繼續。

## 1. What is included

### English

The public kit should contain these layers:

- `template/`: a portable `ucc.sty` and one starter lecture file;
- `files/example_minimal_note.tex`: a synthetic smoke-test document and its expected PDF;
- `files/UCCGEO_ch4.tex` through `files/UCCGEO_ch7.tex`: student-facing `.tex`, final `.pdf`, and every referenced figure asset;
- `harness/`: compile checks and small AI workflow skills;
- `docs/`: this guide, release boundaries, and source-provenance notes;
- `.vscode/`: editor settings that work in both VS Code and Cursor;
- `config/ucc-user-config.tex`: one optional file for personal fonts and preferences;
- `latexmkrc`: the output-directory policy.

The public repository should not include private reference PDFs, temporary renders, virtual environments, API keys, or files containing your home-directory path. The Ch4--Ch7 figure assets are part of the public content set; unrelated private campaign artifacts are not.

### 繁體中文

公開版應分成以下幾層：

- `template/`：可攜式的 `ucc.sty` 與一份起始講義；
- `files/example_minimal_note.tex`：不依賴外部教材的最小測試講義，以及預期輸出說明；
- `files/UCCGEO_ch4.tex` 到 `files/UCCGEO_ch7.tex`：講義 `.tex`、最終 `.pdf`，以及所有被引用的圖檔一起放入；
- `harness/`：編譯檢查與幾個小型 AI 工作流 skill；
- `docs/`：本教學、發布邊界與來源 provenance 說明；
- `.vscode/`：同時適用於 VS Code 和 Cursor 的設定；
- `config/ucc-user-config.tex`：可選的單一個人化設定檔；
- `latexmkrc`：統一輸出目錄的設定。

不要把私人參考 PDF、暫存 render、虛擬環境、API key，或含有你家目錄絕對路徑的檔案放進公開 repo。Ch4–Ch7 使用到的圖檔是公開內容的一部分；不相關的私人 campaign 中介檔仍然不要放入。

## 2. macOS installation

### English

Install:

1. **MacTeX**: this supplies XeLaTeX, `latexmk`, and common LaTeX packages.
2. **VS Code** or **Cursor**.
3. The **LaTeX Workshop** extension.
4. **Poppler** (`pdftotext`, `pdfinfo`, and `pdftoppm`) if you want to use the PDF-to-TeX skills.
5. Optional fonts listed in the next section.

Check the installation in Terminal:

```bash
xelatex --version
latexmk --version
pdftotext -v
```

If `pdftotext` is missing, install Poppler with Homebrew or use another local PDF text extractor. The Harness must report the missing dependency instead of silently pretending that extraction succeeded.

### 繁體中文

建議安裝：

1. **MacTeX**：提供 XeLaTeX、`latexmk` 與常用 LaTeX 套件。
2. **VS Code** 或 **Cursor**。
3. **LaTeX Workshop** extension。
4. 如果要使用 PDF-to-TeX skill，另外安裝 **Poppler**，取得 `pdftotext`、`pdfinfo`、`pdftoppm`。
5. 下一節提到的可選字體。

在 Terminal 檢查：

```bash
xelatex --version
latexmk --version
pdftotext -v
```

如果缺少 `pdftotext`，可以用 Homebrew 安裝 Poppler，或改用其他本機 PDF 文字抽取工具。Harness 應明確報告缺少依賴，不要把抽取失敗假裝成成功。

## 3. Fonts and Chinese text

### English

My macOS setup uses:

- main text: **Quicksand**;
- sans-serif headings: **Comic Neue**;
- Traditional Chinese: **Noto Sans TC**.

The public version should not depend on a contributor's absolute home-directory path. The smoke test bundles one OFL-licensed `NotoSansTC-Regular.ttf` with its license file. You may replace it with another CJK font, but do not commit a font binary unless redistribution is allowed by its license.

For a public template, make the personal watermark configurable or disabled by default. A user can then define their own name in the document preamble rather than editing the style file.

Use **XeLaTeX**, not pdfLaTeX, for Chinese text. Keep source files as UTF-8.

### 繁體中文

我在 macOS 上使用的字體是：

- 正文字體：**Quicksand**；
- 無襯線標題：**Comic Neue**；
- 繁體中文：**Noto Sans TC**。

公開版不應依賴某位貢獻者家目錄的絕對路徑。這份 smoke test 內含一個採用 OFL 授權的 `NotoSansTC-Regular.ttf`，旁邊附有授權檔。使用者可以換成自己喜歡的 CJK 字體，但除非確認授權允許，不要把字體 binary 放進 repo。

公開模板的個人浮水印應該可以設定，或預設關閉。使用者應在自己的文件前言定義姓名，而不是修改 style 本身。

中文請使用 **XeLaTeX**，不要使用 pdfLaTeX。所有 `.tex` 原始檔請保持 UTF-8。

## 4. VS Code and Cursor configuration

### English

Both editors understand the same `.vscode/settings.json`. The important parts are UTF-8, XeLaTeX, and build-on-save. A public configuration should use workspace-relative paths:

```json
{
  "files.encoding": "utf8",
  "files.autoGuessEncoding": false,
  "files.eol": "\n",
  "latex-workshop.latex.autoBuild.run": "onSave",
  "latex-workshop.latex.outDir": "%DIR%",
  "latex-workshop.latex.tools": [
    {
      "name": "latexmk-xelatex",
      "command": "latexmk",
      "args": [
        "-r", "${workspaceFolder}/latexmkrc",
        "-xelatex", "-synctex=1",
        "-interaction=nonstopmode", "-file-line-error", "%DOC%"
      ]
    }
  ],
  "latex-workshop.latex.recipes": [
    {"name": "latexmk (XeLaTeX)", "tools": ["latexmk-xelatex"]}
  ],
  "latex-workshop.latex.recipe.default": "first"
}
```

Do not copy an absolute path from one computer into the public settings file. If Chinese appears corrupted, check the file encoding indicator, reopen the file as UTF-8, and verify that the source was not saved as a legacy encoding. If saving does not trigger a build, confirm that the LaTeX Workshop extension is active and that the file is recognized as LaTeX.

### 繁體中文

VS Code 和 Cursor 都能讀取同一份 `.vscode/settings.json`。最重要的是 UTF-8、XeLaTeX，以及存檔自動編譯。公開設定必須使用 workspace-relative path：

上面的設定可以直接作為起點。不要把某一台電腦的絕對路徑寫入公開設定。如果中文變成亂碼，先檢查右下角的 encoding，重新以 UTF-8 開啟，再確認檔案沒有被存成舊式編碼。如果存檔沒有自動編譯，確認 LaTeX Workshop 已啟用，而且該檔案被辨識為 LaTeX。

## 5. The smallest lecture workflow

### English

Start from `files/example_minimal_note.tex`, then copy it for your own note.

1. Copy the starter file and change the title, chapter number, and author metadata.
2. Write the mathematical content in ordinary sections, theorem environments, problems, and solutions.
3. Ask the AI for one bounded section at a time. Give it the notation and allowed source material.
4. Paste the draft into the `.tex` file.
5. Save. LaTeX Workshop should run `latexmk -xelatex`.
6. Run the Harness before sharing the PDF.

The AI is a drafting assistant, not a proof authority. Check every theorem, definition, diagram relation, and citation yourself.

### 繁體中文

從 `files/example_minimal_note.tex` 開始，再複製成自己的講義檔：

1. 複製起始檔，修改標題、章節編號與作者資訊。
2. 用 section、theorem、problem、solution 等環境撰寫數學內容。
3. 每次只請 AI 產生一個範圍明確的小節，並提供符號表與允許使用的來源。
4. 將草稿貼進 `.tex`。
5. 存檔，LaTeX Workshop 應該會執行 `latexmk -xelatex`。
6. 分享 PDF 前先跑 Harness。

AI 是草稿助手，不是證明的權威。每一個定理、定義、圖形關係與引用都要自己檢查。

## 6. Personal configuration through one prompt

### English

Do not edit every chapter just to change fonts or a personal style choice. Give the prompt in [CUSTOMIZATION_PROMPT.md](CUSTOMIZATION_PROMPT.md) to an AI assistant that can read the repository. It should create only `config/ucc-user-config.tex`, inspect the fonts available on your machine, and run the smoke test.

The style automatically reads this file when it exists. If it does not exist, the public defaults remain active.

### 繁體中文

不要為了換字體或個人排版偏好，就逐一修改每個章節。把 [CUSTOMIZATION_PROMPT.md](CUSTOMIZATION_PROMPT.md) 的 prompt 交給能讀取 repo 的 AI，讓它只建立 `config/ucc-user-config.tex`、檢查本機字體，再執行 smoke test。

模板會在這個檔案存在時自動讀取；如果檔案不存在，就使用公開版預設值。

## 7. Example prompt and expected output

### Example prompt / 範例 prompt

```text
You are helping me draft one self-contained section of a bilingual geometry lecture note.

Topic: affine combinations of three points.
Audience: olympiad students who know vectors but have not used barycentric coordinates.
Notation: use \RR for the real plane, \triangle ABC, and ordinary LaTeX math.
Style: concise English exposition followed by Traditional Chinese clarification.
Output contract:
1. Return only compilable LaTeX body code, not a preamble and not Markdown fences.
2. Use one definition, one short theorem, one proof, and one practice problem.
3. Do not invent citations, historical claims, or a diagram.
4. State every hypothesis explicitly.
5. Keep the theorem elementary enough that I can verify it by substitution.
Before writing, list the symbols you will use in a comment.
```

### Expected output / 預期輸出

The output is not judged by exact wording. It should compile after being placed inside the starter document and should contain:

- a section heading;
- a definition of an affine combination;
- a theorem with explicit hypotheses;
- a proof using only the stated definitions;
- one problem and a short solution;
- readable English and Traditional Chinese characters;
- no missing package errors, no private absolute paths, and no unexplained external citation.

The repository's smoke-test file is intentionally synthetic. A clean clone should produce a PDF with the title `UCCGEO Public Example`, visible Chinese text, a theorem box, a proof, and a problem box. The exact line breaks and page count may vary with font availability.

## 8. Geometry figures: use GeoGebra first

### English

AI systems are often unreliable at producing geometry diagrams directly in TikZ. For a classroom figure, prefer this workflow:

1. Construct and verify the figure yourself in GeoGebra.
2. Export the `.tex` or `.asy` code with a plugin that you trust. Keep the `.ggb` file and a preview PDF/SVG when useful.
3. Give the exported file to the AI and ask it to integrate the asset into the lecture source. Do not ask it to reconstruct the geometry.
4. Compile and inspect the PDF at normal reading size.
5. Ask the AI to help with labels or cleanup only after the mathematical construction is correct.

The generated code is not proof. Check incidences, tangencies, perpendicularities, point order, and label readability.

### 繁體中文

AI 直接產生 TikZ 幾何圖的可靠度通常不高。課堂講義的圖建議採用：

1. 先由你自己在 GeoGebra 中建立並確認圖形。
2. 用自己信任的 plugin 匯出 `.tex` 或 `.asy`；需要時保留 `.ggb` 和預覽 PDF/SVG。
3. 將匯出的檔案交給 AI，請它把圖整合進講義；不要請 AI 重建幾何。
4. 編譯後用正常閱讀大小檢查 PDF。
5. 只有在數學構造已正確後，才請 AI 協助標籤或排版清理。

匯出的程式碼不是證明。仍然要檢查共線、相切、垂直、點的順序，以及標籤是否清楚。

## 9. PDF to TeX without repeated reading

### English

Use `harness/skills/pdf-to-tex/SKILL.md` for the conversion workflow and `harness/skills/pdf-cache/SKILL.md` for the token-saving workflow. The key idea is to process a source PDF once:

```bash
mkdir -p work/source-cache/book-a
pdfinfo input.pdf > work/source-cache/book-a/pdfinfo.txt
pdftotext -layout input.pdf work/source-cache/book-a/full.txt
pdftoppm -png -r 160 -f 12 -l 12 input.pdf work/source-cache/book-a/page
shasum -a 256 input.pdf > work/source-cache/book-a/SHA256SUMS
```

Then ask the AI to read the cached text and only the page image needed for the current section. Keep a page manifest, a short notation summary, and a list of unresolved visual items. Do not attach the whole PDF for every revision.

### 繁體中文

PDF 轉 TeX 請看 `harness/skills/pdf-to-tex/SKILL.md`；避免重複讀 PDF、降低 token 消耗請看 `harness/skills/pdf-cache/SKILL.md`。核心原則是：外部 PDF 只做一次本機整理：

```bash
mkdir -p work/source-cache/book-a
pdfinfo input.pdf > work/source-cache/book-a/pdfinfo.txt
pdftotext -layout input.pdf work/source-cache/book-a/full.txt
pdftoppm -png -r 160 -f 12 -l 12 input.pdf work/source-cache/book-a/page
shasum -a 256 input.pdf > work/source-cache/book-a/SHA256SUMS
```

之後讓 AI 讀取已快取的文字，以及目前小節真正需要的頁面圖片。保留 page manifest、符號摘要與尚未解決的圖形問題。不要每次修改都重新附上整本 PDF。

Before processing an external PDF, check whether you are allowed to copy, transform, or redistribute its contents. The cache is not a license.

## 10. Local compilation and Harness

Compile one file from the project root:

```bash
latexmk -r latexmkrc -xelatex files/example_minimal_note.tex
```

Or use:

```bash
bash harness/check_lecture.sh files/example_minimal_note.tex
```

The Harness checks the cheapest failure first: the source exists, XeLaTeX can compile it, and the expected PDF appears in the documented output directory. It does not certify the mathematics. Human review remains a required stage.

## 11. Troubleshooting

| Symptom | First check |
|---|---|
| Chinese is garbled | UTF-8 encoding and XeLaTeX; then check a CJK font. |
| Save does not compile | LaTeX Workshop is enabled; the file is recognized as LaTeX; `autoBuild.run` is `onSave`. |
| `ucc.sty` is not found | Put the style beside the document or add the public template directory to the TeX search path. |
| Font warning | Install the optional fonts or use the portable font mode. |
| PDF-to-TeX output is wrong | Reduce the page range, provide the cached text and one page image, and verify the source manually. |
| A geometry diagram looks plausible but is false | Reconstruct it in GeoGebra and verify the defining relations before asking AI for TikZ cleanup. |

## 12. What this kit does not promise

This is a teaching and authoring workflow, not an automatic theorem prover, textbook reproducer, copyright-clearing service, or geometry truth oracle. A successful compile means that TeX accepted the source; it does not mean that the proof or figure is correct.
