### Opening a PR

Invoked at the end of every other playbook. On scpbackend, opening a PR means pushing. The PRs to `verified/leo` and `verified/leo_sea` open themselves, so never create one.

Work from a git worktree off trunk (`leo` on scpbackend), and keep unrelated work out of it. Rebase into small, landable commits. Run `/simplify`, then `/pre-push-review`, over the diff before commit.

A message from Leo that asks a question gets an answer and nothing else, even when it also says go: answer, then ask again. Before committing, run `scripts/bbpr list <branch>` for each line it ships on. An OPEN PR means the push joins it: say which PR number in the push question.

Before every push on scpbackend: `scripts/pushcheck origin/<branch>` passes the size limits, every `high` from `/pre-push-review` is fixed, and Leo says go. Ask once, with the git note and the PR description below in the same message.

**Branches on scpbackend.** Fetch first. Push the feature commit to its line, then the other line if it ships there too.

| The task ships on | Do |
|---|---|
| TW only | Rebase `feature/<slug>` onto `origin/leo`, rerun the checks if it moved, `git push origin HEAD:leo` |
| SEA only | The worktree came from `leo_sea`. Rebase onto `origin/leo_sea`, `git push origin HEAD:leo_sea` |
| TW and SEA | Push TW as above. Then in `.claude/worktrees/<slug>-sea` on `feature/<slug>-sea` from `origin/leo_sea`, `git merge origin/leo`, resolve conflicts on SEA's side, verify on the `sea` line (Feature step 5), and `git push origin HEAD:leo_sea` |

Never cherry-pick between lines and never force-push `leo` or `leo_sea`. A rejected push means the branch moved: fetch, rebase or merge again, recheck, push.

**Git note.** Release notes come from git notes on `refs/notes/commits` (`django/scripts/cronjobs/release_scpbackend.sh`). Non-technical staff read them, so write for a CS agent who must tell a seller where to look and what they will see.

- Format: `<功能位置，用畫面上的名稱和 → 連接>：<改了什麼>，<對誰有什麼用或怎麼用>`. One or two sentences, 繁體中文, spoken wording.
- Never a variable, pc key, function, file, or English abbreviation. Name a setting by its on-screen label and where to switch it.
- Draft it from 驗收.md § 改了什麼. Test it: someone who reads only this note knows where to click and what changed.

| | |
|---|---|
| ❌ | 出貨通知新增 serial、quantity 參數 |
| ✅ | 商家設定 → 訊息內容設定 → 出貨通知：多了「付款單號」「商品數量」兩個按鈕，商家可以在出貨通知裡帶出這次出貨的付款單號和商品總件數。收款通知、訂單處理通知的「訂單編號」按鈕改名為「付款單號」，帶出的內容不變。 |

The merge into `leo_sea` keeps the same sha, so one note covers both lines.

A feature on both lines often needs extra SEA-only commits on `leo_sea` (conflict fixes, SEA's own variant of a flow). The release script lists every note in each line's range, so a second note shows up as a second release line on SEA. Add one only when SEA users see something the TW note does not already say, such as a SEA-only option or a different place to find it. Write it as the difference from the TW note. Adaptations, conflict fixes and SEA wiring get no note. When unsure, show Leo the draft in the push question and let him decide.

```bash
git fetch origin refs/notes/commits:refs/notes/commits
git notes add -m "<note>" <feature commit>
git push origin refs/notes/commits
```

A rejected notes push means someone else added notes: fetch again, re-add, push. Never force it. Check with `git notes show <feature commit>` after a fresh fetch.

**PR description.** Write it in 繁體中文 to `~/.claude/leo-runs/<slug>/pr-description.md`, run it through **technical-writing** and **unslop**, and show it to Leo for the Bitbucket PR or the Trello card. Pick the sections that fit the task, in this order, dropping ones with nothing to say:

| Task | Sections |
|---|---|
| Feature | `## 需求`, `## 現況`, `## 做法`, `## 結果`, `## 驗證`, `## 影響範圍` |
| Bug fix | `## 問題`, `## 重現`, `## 原因`, `## 修正`, `## 驗證`, `## 影響範圍` |
| Refactor, performance | `## 目的`, `## 做法`, `## 驗證` (behavior unchanged, or the numbers before and after) |

`## 需求` quotes the ticket or design.md. `## 結果` says what a seller or buyer now sees, not which functions changed. `## 驗證` names the tests, the Playwright spec and the site it ran on. Keep it under 40 lines, and put long tables in a linked file. End with 建議附圖: for each section, the screenshot or file that shows it best, with its path from the walkthrough or evidence folder.

Commit subjects and bodies stay English, `type(scope): subject`, naming a real symbol when one carries the change, with UI wording quoted in Chinese.

After the push, confirm each branch and its note on the remote, and each PR with `scripts/bbpr list <branch>`. Then run **Babysit** in `drive` mode on each PR.
