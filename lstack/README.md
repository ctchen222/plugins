# lstack

`leo-mode` for scpbackend: the agent style, its `leo-agent` delegate, and the scripts it drives.

## Layout

| Path | Runs on | What |
|---|---|---|
| `skills/leo-mode/` | | SKILL.md, worker.md, playbooks, references |
| `skills/leo-mode/scripts/ndev` | Mac | Worktree per feature, one mutagen session live on the VM |
| `skills/leo-mode/scripts/ndev.ignore` | Mac | Extra mutagen ignores for sessions ndev creates |
| `skills/leo-mode/scripts/pushcheck` | Mac | CI size limits before a push |
| `skills/leo-mode/scripts/bbpr` | Mac | Read-only Bitbucket PR status, token from Keychain |
| `skills/leo-mode/scripts/worktree-audit.sh`, `watch-pr/` | Mac | From the original playbooks; watch-pr is GitHub only |
| `agents/leo-agent.md` | | The delegate subagent |
| `docs/harness/claude-code.md` | | Maps the Cursor names in the playbooks to Claude Code |
| `vm/devctl` | VM | The one remote command agents may run. Lives at `~/bin/devctl`, outside the synced checkout |
| `vm/install-devctl` | Mac | Copies devctl to the VM. Leo runs it |
| `install.sh` | Mac | Links leo-mode and leo-agent into `~/.claude`, lists the manual steps |

## Install

```bash
lstack/install.sh
```

leo-mode also uses the `principle-*`, `architect`, `arena`, `swarm`, `interrogate`, `unslop`, `technical-writing`, `no-comments`, `show-me-your-work`, and `figure-it-out` skills from `~/.claude/skills/`.
