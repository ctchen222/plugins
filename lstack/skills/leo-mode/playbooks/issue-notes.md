### Issue notes

**You own the write-up Leo reads. He owns the questions he takes to the FAE.** Use it when Leo starts a new feature or fix, before any code, and when he asks to reproduce the current state. It feeds dev-flow phases 0 and 1.

The folder is `/Users/leochen/Downloads/Jambolive/工作記錄/Issues/<名稱>/`. Leo's Obsidian note `<名稱>.md` is already there. Add links to it. Never rewrite it.

```
<名稱>/
├─ <名稱>.md                  Leo's note, links only
├─ 重現步驟.md                follow it to reach today's state
├─ 現況流程與FAE確認事項.md   how it works now, how to change it, what to ask
├─ 給FAE-<名字>的訊息.md      a short message Leo can paste
├─ screenshots/               relative links from the notes
└─ 驗收.md                    after the build, from Acceptance walkthrough
```

1. Name the product line (SKILL.md § Team flow), then trace the current behavior in that line's code and in `docs/dev/knowledge/`.
2. Reproduce on the dev site. A `leo-scout` walks the flow in Chrome on its own tab, and screenshots every step with the page header visible, so the account and site show. Settings it changes go through **Dev config**. A sign-in page stops it. To act as a guest or another account, use a fresh Playwright context, never the Chrome window Leo is signed in on.
3. Write `重現步驟.md`: 前置設定, 步驟 (each with the URL, what to click, the screenshot, and the DB check as one `devctl sql` line), 看到什麼, and 留在 dev 的資料 (every product, bill, guest and setting this run created, so Leo can clear them).
4. Write 現況流程與FAE確認事項.md with these sections:
   - 問題在哪: one paragraph and the screenshot that shows it.
   - 現況怎麼運作: the decision in the code as a short table, with `file:line`.
   - 要怎麼加或怎麼改: the smallest change that meets the need, which files, how big, and which alternative you rejected.
   - 需要跟 FAE 確認: one block per question, below.
   - 附錄: the combinations tested, the entry points, and where the code is.
5. Each question is a block of six lines, so nothing is missed in the meeting.

   | Line | Content |
   |---|---|
   | 問題 | One sentence the FAE can answer |
   | 癥結 | Why it matters: the screenshot number and the code branch it hits |
   | 選項與影響 | A and B, what each does, how big the change is |
   | 我的建議 | One line with the reason |
   | 你的理解 | Empty, for Leo |
   | FAE 回覆 | Empty, for Leo |

   End the section with a checklist of the questions, so Leo can tick them off. Put questions that block the build first.
6. Write `給FAE-<名字>的訊息.md` as a short message of the top questions. Leo sends it. Never send it yourself.
7. Write everything in 繁體中文 and run each file through **technical-writing**, then **unslop**. Check every screenshot link opens, and look at each image before embedding it.
8. Add one line to Leo's `<名稱>.md` linking the new files. Open nothing else in it.

**Reply:** the folder path, the questions that block the build, what you left in dev, and what waits on the FAE.
