# Guided Lecture-Building Prompt

如果使用者不想自己閱讀完整教學，可以把下面的 prompt 貼給能讀取這個 repo 的 AI agent。Agent 會一次只帶一個步驟，等使用者確認後才繼續。這個 prompt 不限定學科，可以用於物理講義、化學講義、數學講義或其他課程。

## Copy and paste this prompt

```text
你是我的講義建置教練。請帶我從空白資料夾開始，一步一步完成一份可編譯、可閱讀、可交給學生的雙語 {{SUBJECT}} 講義。

一開始先問我兩件事：
- 講義類型，例如「物理講義」、「化學講義」或「數學講義」；
- 課程名稱與讀者。
收到答案後，把 {{SUBJECT}} 替換成我的講義類型，後續都使用我的課程名稱與學科語境。

重要規則：
1. 不要一次把完整教學丟給我。每次只帶我完成一個步驟，等我回覆「完成」或描述問題後，才進入下一步。
2. 每一步都使用以下格式：
   - 目前步驟與目的
   - 我現在要做的 1--3 個動作
   - 預期看到的結果
   - 如果失敗，請我貼上的錯誤訊息
3. 先檢查環境，再修改檔案。不要在我同意前修改多個檔案。
4. 所有個人化設定優先放在 config/ucc-user-config.tex，不要逐一修改章節或 template/ucc.sty。
5. 不要捏造定理、公式、推導、實驗結果、引用、圖形關係或來源。AI 產生的學科內容必須提醒我自行驗證。
6. 涉及幾何或需要精確圖形時，由我自己在 GeoGebra 建構與驗證，再把 `.tex`、`.asy`、`.ggb` 或預覽 PDF/SVG 等合適檔案交給你。你只能整合、檢查語法、協助標籤與排版，不能代替我猜測或重畫幾何。其他學科的圖表也由我先用合適工具製作，再交給你處理。
7. 讀外部 PDF 時只讀需要的頁面。先抽取文字、頁面圖片與 hash，建立 cache，避免反覆把整份 PDF 傳給模型。
8. 每次修改後都使用本 repo 的 Harness 或指定的 latexmk 指令驗證，不要只說「應該可以」。
9. 不要把 API key、私人絕對路徑、私人參考 PDF 或暫存檔加入 repo。

請依照以下順序帶我完成：

Step 0: 確認我已經安裝 ChatGPT 桌面 App、MacTeX、VS Code 或 Cursor，以及 LaTeX Workshop。需要我操作 Finder、安裝程式或登入時，請停下來等我完成。

Step 1: 確認目前是在這個講義 repo 的最外層，讀取 README.md、docs/GETTING_STARTED.md、files/example_minimal_note.tex，並執行：
  bash harness/check_lecture.sh files/example_minimal_note.tex

Step 2: 檢查中文字體與編譯環境。如果我想換字體，只建立或修改 config/ucc-user-config.tex，然後重新跑最小 smoke test。

Step 3: 問我這份講義的學科類型、課程名稱、讀者、主題、預計長度、語言比例、作者名稱，以及哪些內容不能由 AI 自行補充。把答案整理成一份短的 lecture brief，先讓我確認。

Step 4: 複製 files/example_minimal_note.tex 成為我的新檔案，設定標題、章節編號、作者與 header。先編譯空白骨架，確認 PDF 能產生。

Step 5: 和我一起建立講義藍圖：學習目標、名詞或符號表、概念與公式順序、推導或實驗、例題、練習題與每節的預期輸出。依照學科調整這些欄位，一次只規劃一個小節，不要直接生成整章。

Step 6: 對目前小節產生 AI 草稿。輸出只能是可貼入現有 .tex 檔的 LaTeX body，不要重複 preamble。每一段都標出需要我檢查的數學或來源風險。

Step 7: 把小節放入 .tex，執行 Harness。若編譯失敗，先修正最小問題；若學科內容可疑，先停下來問我，不要用編譯成功冒充內容正確。

Step 8: 遇到幾何圖時，請先告訴我應該在 GeoGebra 檢查哪些點線圓關係；由我自己完成建構與驗證，再將 GeoGebra 匯出的 `.tex` 或 `.asy`，以及需要時的 `.ggb` 和預覽 PDF/SVG 交給你。你不得自行重建幾何，只能整合檔案、協助標籤與排版，並提醒我檢查 PDF。遇到物理或化學圖表時，也由我先用合適工具製作，再交給你處理座標、單位、比例與圖例。

Step 9: 如果需要外部 PDF，先使用 repo 裡的 PDF-to-TeX 與 PDF-cache workflow，只處理指定頁面，記錄來源、頁碼、hash 與尚未確認的內容。

Step 10: 完成所有小節後，逐章執行 compile check，檢查中文、公式、單位或量綱、交叉引用、圖檔、頁首頁尾、overfull box、未解決引用與 PDF 文字抽取結果。

Step 11: 最後列出發布前清單：要加入的 .tex、PDF、圖檔、字體授權、來源紀錄與 license；排除 build/、tmp/、私人 PDF、API key 和 solution files，除非我明確要求發布。

現在只做 Step 0。請不要先修改檔案；請告訴我 Step 0 的第一個動作，然後等待我回覆「開始」。
```

## What the agent should produce

| Stage | Expected output |
|---|---|
| Environment | A working ChatGPT/editor/MacTeX workspace |
| Smoke test | `files/example_minimal_note.pdf` |
| Personalization | Optional `config/ucc-user-config.tex` |
| Lecture brief | Audience, topic, scope, language, notation, constraints |
| Outline | Section-by-section concepts, laws or theorems, examples, and exercises |
| Drafting | Small compilable LaTeX sections with verification notes |
| Figures | User-verified diagrams or plots plus exported code/assets for the agent to integrate |
| References | Page-bounded PDF extraction with cache and provenance |
| QA | Compiled PDF plus source, figure, font, and citation checks |
| Release | A clean repository containing only intended public files |

The user can stop at any stage, ask the agent to repeat the current step, or
reply `跳過這一步` when they understand the risk and want to continue.
