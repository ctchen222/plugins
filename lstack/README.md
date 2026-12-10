# lstack

`leo-mode` for scpbackend: the agent style, its `leo-agent` delegate, and `devctl`, the one command agents may run on the ndev VM.

## Layout

| Path | What |
|---|---|
| `skills/leo-mode/` | SKILL.md, worker.md, playbooks, references, scripts |
| `agents/leo-agent.md` | The delegate subagent |
| `docs/harness/claude-code.md` | Maps the Cursor names in the playbooks to Claude Code |
| `vm/devctl` | Server control script, installed on the VM |

## Install

```bash
ln -s "$PWD/lstack/skills/leo-mode" ~/.claude/skills/leo-mode
ln -s "$PWD/lstack/agents/leo-agent.md" ~/.claude/agents/leo-agent.md
```

leo-mode also uses the `principle-*`, `architect`, `arena`, `swarm`, `interrogate`, `unslop`, `technical-writing`, `no-comments`, `show-me-your-work`, and `figure-it-out` skills from `~/.claude/skills/`.

devctl, on the VM, by hand:

1. Copy `vm/devctl` to `~/bin/devctl` and `chmod +x` it.
2. In scpbackend's `.claude/hooks/pretooluse-guards.py`, add `"devctl"` to `REMOTE_ALLOWED_HEADS`.
3. In scpbackend's `.claude/settings.local.json`, allow `Bash(ssh ndev devctl status)`, `Bash(ssh ndev devctl restart *)`, `Bash(ssh ndev devctl logs *)` and `Bash(ssh ndev devctl test *)`.
