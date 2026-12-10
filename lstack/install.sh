#!/usr/bin/env bash
# Link leo-mode and leo-agent into ~/.claude, then list the steps only Leo can do.
# Safe to rerun.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src=$1 dst=$2
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "ok      $dst"
  elif [[ -e "$dst" || -L "$dst" ]]; then
    echo "skip    $dst exists and points elsewhere; move it and rerun" >&2
  else
    ln -s "$src" "$dst"
    echo "linked  $dst -> $src"
  fi
}

mkdir -p ~/.claude/skills ~/.claude/agents
link "$here/skills/leo-mode" ~/.claude/skills/leo-mode
link "$here/agents/leo-agent.md" ~/.claude/agents/leo-agent.md

cat <<EOF

Steps only you can do:
  1. devctl on the VM:            $here/vm/install-devctl
  2. Allow it in scpbackend:      add "devctl" to REMOTE_ALLOWED_HEADS in .claude/hooks/pretooluse-guards.py,
                                  and allow Bash(ssh ndev devctl ...) in .claude/settings.local.json
  3. Bitbucket token (read only): security add-generic-password -s bbpr -a <atlassian email> -w
EOF
