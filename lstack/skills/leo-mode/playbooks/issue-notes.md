### Issue notes

**You own three files Leo can follow and compare. He owns the questions he takes to the FAE.** Use it when Leo starts a new feature or fix, before any code, and when he asks to reproduce the current state. It feeds dev-flow phases 0 and 1.

Every task has a folder: `/Users/leochen/Downloads/Jambolive/工作記錄/Issues/<分類>/<名稱>/`. The 分類 folders are the ones already there: `VVIP` (a VVIP request), `OPIssue` (an OP ticket), `Uncatogorized` (anything else), and `Archive` (finished, moved by Worktree cleanup). Use the names exactly as they are on disk, typos included. `<名稱>` is a short name you write that says what changes and where, like `VVIP 商家設定-出貨通知新增付款單號與商品數量參數`. Leo may paste a Trello card or just describe the task; the name never has to match a card title.

- Folder exists: Leo's Obsidian note `<名稱>.md` is in it. Add links to it. Never rewrite it.
- No folder yet: create it in its 分類 with `<名稱>.md` holding the Trello card link when there is one, and links to the files below, then the files.
- Write the folder's absolute path to `~/.claude/leo-runs/<slug>/issue` once the slug exists, so Worktree cleanup can archive it.

Every folder gets the same files, whatever the 分類. A good example of 重現.md and 驗收.md is `VVIP 商家設定-出貨通知新增付款單號與商品數量參數/`, under `Issues/VVIP/` or, once merged, `Issues/Archive/VVIP/`. Match its shape and length.

```
<名稱>/
├─ <名稱>.md    Leo's note, links only
├─ 需求.md      the Trello card, your reading of it, what to confirm
├─ 重現.md      today's state, one screenshot per symptom
├─ 重現/        its images, named 01-<看到什麼>.png
├─ 驗收.md      before vs after, from Acceptance walkthrough
└─ 驗收/        改前-<畫面>.png, 改後-<畫面>.png, 對照N-<畫面>.png
```

The product line comes from the URL: `leo.jambolive.tv` is TW, `leo2.jambolive.tv` is SEA. Never ask which account a Chrome profile holds.

#### 需求.md

1. `## 需求原文`: what Leo pasted or said, verbatim, with the Trello link when there is one. Never edit it.
2. `## 我的理解`: what changes for whom, as a short table (誰 / 在哪裡 / 現在 / 改完). Name the line or lines it ships on.
3. **Grill Leo first, when needed.** When the logic is hard for you to settle, or Leo's wording leaves room for two readings that would only surface as a bug after the build, interview him with the **grill-me** skill before writing 待確認. One question at a time, walking the decision tree from the root, each question built on the last answer. Each question says what the code does now (`file:line`) and your recommended answer. Answer from the code yourself whatever the code can answer. Leo marks each answer 確定 or 問 FAE; 問 FAE goes into 待確認. Stop when every branch is settled, and add the decisions to 我的理解, one line each. A simple task (one new parameter, a text change) skips this.
4. `## 待確認`: one block per FAE question, blocking questions first, then a checklist of them so Leo can tick them off.

   | Line | Content |
   |---|---|
   | 問題 | One sentence the FAE can answer |
   | 癥結 | Why it matters: the 重現 symptom number and the code branch it hits |
   | 選項與影響 | A and B, what each does, how big the change is |
   | 我的建議 | One line with the reason |
   | FAE 回覆 | Empty, for Leo |

   No questions → write 無. Never send anything to the FAE yourself.

#### 重現.md

1. Trace the current behavior in the line's code and `docs/dev/knowledge/`.
2. A `leo-scout` walks the flow on the line's site in its own tab and screenshots each symptom, cropped to what shows it. Settings it changes go through **Dev config**. A sign-in page stops it. Guest or second-account flows use a fresh Playwright context.
3. Write it in this order:
   - One line: line, site, user, date, and the entry path as clicks (`商家設定 → 其他設定 → …`).
   - `## 現象`: a table of `# / 看到的 / 截圖`, one row per symptom, the image inline.
   - `## 根因`: the `file` and the decision, in two or three sentences. When the cause is a value, prove it with a small table of input and actual output, run on the VM through `devctl`.
   - Data left in dev, if any: each seed, product, bill or setting, so Leo can clear it.

#### 驗收.md

Each comparison is an experiment: state the controls, change one variable, and show only the difference.

1. One line: commit sha, branch, the site it ran on, the lines it ships on.
2. `## 改了什麼`: one bullet per change, in the words a seller sees.
3. `## 畫面：改前 vs 改後`: first the controls in one sentence (same script, same account, same viewport, same crop; how the before state was made). Then a table with rows per screen and columns 改前 / 改後. Then a table of only what differs.
4. `## 端到端`: input → data → output, numbered. Put a control in the same output where you can, such as an old variable next to the new one, so one screenshot proves both. Mark the expected value next to each result line (`← 3 + 2 + 1`). Record Leo's confirmation with the date.
5. `## 測試`: a table of test, what it covers, result (red before green, counts).
6. `## 還沒驗`: what this run could not show, and why.

#### All three

Write in 繁體中文, run each file through **technical-writing**, then **unslop**. Look at every image before linking it, and check each link opens. Then add one line to `<名稱>.md` linking the files. Open nothing else in it.

**Reply:** the folder path, the questions in 待確認 that block the build, what you left in dev, and what waits on the FAE.
