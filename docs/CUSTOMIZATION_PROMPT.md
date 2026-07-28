# One-File Personalization Prompt

這份 prompt 的目的，是讓使用者只建立或修改一個 `config/ucc-user-config.tex`，不必手動搜尋並修改大量章節檔、style 檔或 editor 設定。它可以交給 ChatGPT、Cursor、Codex 或其他能讀取本機 repo 的 AI assistant。

## Prompt

```text
You are configuring a cloned UCCGEO lecture repository on my computer.

Goal:
Create or update only config/ucc-user-config.tex so the existing lecture sources
can use my local fonts without editing chapter .tex files, template/ucc.sty, or
the Harness.

First inspect, but do not modify:
- template/ucc.sty
- config/ucc-user-config.tex.example
- the operating system and available font names
- whether template/fonts/NotoSansTC-Regular.ttf exists

Then do the following:
1. Create config/ucc-user-config.tex if it does not exist.
2. Set UCCMainFont to a font that is actually available for XeLaTeX.
3. Set UCCSansFont to a font that is actually available for XeLaTeX.
4. Set UCCCJKFontPath and UCCCJKFontFile to a readable Traditional Chinese
   font. Prefer the bundled OFL font when no user choice was given.
5. Set UCCSimplifiedChineseFontPath and UCCSimplifiedChineseFontFile to an
   installed font that covers Simplified Chinese if the machine has one;
   otherwise keep the macOS fallback in the example config.
6. Use workspace-relative paths whenever a file path is necessary.
7. Do not copy font binaries, change licenses, edit chapter sources, rewrite
   template/ucc.sty, change .vscode settings, or touch build/ and tmp/.
8. Run the smallest smoke test:
   bash harness/check_lecture.sh files/example_minimal_note.tex
9. If the test fails because a font is unavailable, report the exact font
   problem and propose one replacement. Do not guess a font name and leave a
   broken configuration.

Return:
- the final config file content;
- the fonts you detected;
- the exact smoke-test command and result;
- any remaining manual action.
```

## 使用方式

1. Clone repo。
2. 把本 prompt 貼給能讀取 repo 的 AI。
3. 讓 AI 只產生 `config/ucc-user-config.tex`。
4. 由 AI 執行 smoke test。
5. 之後新增章節時，不要把個人字體路徑寫進章節檔。

如果使用者不需要客製字體，也可以完全不建立這個檔案，直接使用模板預設值。

## What belongs in this file

適合放入：

- 正文字體與標題字體；
- CJK 字體檔案位置；
- 未來可加入的個人浮水印開關或色彩偏好；
- 不涉及秘密的個人排版偏好。

不適合放入：

- API keys；
- 個人教材內容；
- 外部教材 PDF；
- 不應公開的絕對路徑；
- 需要每個章節不同處理的數學內容。
