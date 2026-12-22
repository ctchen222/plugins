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

**PR description.** Draft it right after the commit, before the push question, so Leo only edits. The scpbackend PRs are the automatic `leo → verified/leo` ones and collect several tasks, so write one task section. Check the open PR with `scripts/bbpr list <branch>` and number the section after the tasks already there. Save it as `PR.md` in the task's Issue folder, so the images preview in Obsidian. Build it from `需求.md` and `驗收.md`, in 繁體中文, through **technical-writing** and **unslop**, keeping Leo's own words (`=>`, PA 單, 修改前/修改後). Show it in the push question.

````markdown
## Task <N>：<Issue 名稱>（commit `<sha>`）

[Trello Card](<link>)        ← only when there is one

### Requirement
<What the seller or buyer runs into, one or two sentences. For a bug, one more on the cause.>

### Context
<The core decisions and why. Each FAE or teammate confirmation: who, when, what they decided, and the option it ruled out.>
<The expected result in a sentence or two, or as a 現況 / 改完 table when it is a rule over combinations.>

### Result
* 修改前後
| **修改前** | **修改後** |
| --- | --- |
| 📎 驗收/改前-<畫面>.png「<caption>」 | 📎 驗收/改後-<畫面>.png「<caption>」 |

* End-to-end 測試流程與結果
1. <設定>：<template or setting>
2. 資料：<data table>  📎 驗收/對照1-<畫面>.png「<caption>」
3. <action>
   => <what shows, tied to the numbers above>  📎 驗收/對照N-<畫面>.png「<caption>」
````

- Context carries the most weight: a reviewer reads it to learn why the code looks this way. Take the decisions from 需求.md 我的理解 and the answered 待確認 blocks. Name the person and date for each confirmation (`FAE benice 12-16 確認…`). Leave out who waited on whom.
- No section on how it was built: reviewers read the code for that. Result shows what a seller or buyer sees, never which functions changed.
- Every Result item names the exact image that proves it: a 📎 with the file's path in the Issue folder (`驗收/改後-出貨通知.png`) and its caption, placed where Leo drags it in, in order. An item with no image says so and why. End with a checklist of the images in upload order. Leo uploads them; you cannot.
- Keep a section under about 40 lines. A refactor with nothing to show writes Result as the tests and the numbers before and after.

Commit subjects and bodies stay English, `type(scope): subject`, naming a real symbol when one carries the change, with UI wording quoted in Chinese.

After the push, confirm each branch and its note on the remote, and each PR with `scripts/bbpr list <branch>`. Then run **Babysit** in `drive` mode on each PR.
