#!/usr/bin/env bash
# One-time ndev setup for two product lines. Leo runs it from the Mac:
#   scp lstack/vm/devctl ndev:bin/devctl && ssh ndev 'bash -s' < lstack/vm/setup-lines.sh
# Safe to rerun: every step skips what already exists. Prints no secrets.
set -euo pipefail

TW=/home/leo/projects/scpbackend
SEA=/home/leo/projects/scpbackend_sea
VENV=/home/leo/venvs/scpbackend/bin
CNF_DIR=$HOME/.config/devctl

echo "== SEA checkout"
if [[ -d $SEA/.git ]]; then
  echo "exists: $SEA on $(git -C "$SEA" branch --show-current)"
else
  git clone -q -b leo_sea "$(git -C "$TW" remote get-url origin)" "$SEA"
  echo "cloned leo_sea into $SEA"
fi

echo "== VM-only files copied from TW when SEA lacks them"
for f in tests/config/test-config.json; do
  if [[ -f $TW/$f && ! -e $SEA/$f ]]; then mkdir -p "$(dirname "$SEA/$f")"; cp -p "$TW/$f" "$SEA/$f"; echo "copied $f"; fi
done

echo "== frontend dependencies"
if [[ -d $SEA/django/templates/node_modules ]]; then
  echo "node_modules exists"
else
  # npm is set up by the login shell that tmux panes start, which plain ssh skips.
  npm_bin=$(bash -lc 'command -v npm' 2>/dev/null </dev/null || true)
  if [[ -z "$npm_bin" ]]; then
    npm_bin=$(ls -d "$HOME"/.nvm/versions/node/*/bin/npm "$HOME"/.volta/bin/npm "$HOME"/n/bin/npm \
      "$HOME"/.local/bin/npm /usr/local/bin/npm 2>/dev/null | tail -1 || true)
  fi
  [[ -n "$npm_bin" ]] || { echo "npm not found; run npm ci in $SEA/django/templates from a tmux pane"; exit 1; }
  echo "npm: $npm_bin"
  export PATH="$(dirname "$npm_bin"):$PATH"
  if (cd "$SEA/django/templates" && if [[ -f package-lock.json ]]; then npm ci --no-audit --no-fund --loglevel=error; else npm install --legacy-peer-deps --no-audit --no-fund --loglevel=error; fi) 2>&1 | tail -25; then
    [[ -d $SEA/django/templates/node_modules ]] && echo "installed node_modules" || echo "npm FAILED (see above); continuing"
  fi
fi

echo "== read-only DB user for the SEA DB"
if [[ -f $CNF_DIR/mysql_sea.cnf ]]; then
  echo "mysql_sea.cnf exists"
else
  pw=$(awk -F= '$1 == "password" { print $2 }' "$CNF_DIR/mysql.cnf")
  (
    set -a; . "$VENV/postactivate_leo_sea" >/dev/null 2>&1; set +a
    umask 077; rootcnf=$(mktemp); trap 'rm -f "$rootcnf"' EXIT
    printf '[client]\nhost=%s\nuser=%s\npassword=%s\n' "$DATABASE_HOST" "$DATABASE_USER" "$DATABASE_PASSWORD" > "$rootcnf"
    mysql --defaults-extra-file="$rootcnf" -e "CREATE USER IF NOT EXISTS 'claude_ro'@'localhost' IDENTIFIED BY '$pw'; GRANT SELECT, SHOW VIEW ON \`$DATABASE_NAME\`.* TO 'claude_ro'@'localhost';"
    printf '[client]\nhost=%s\nuser=claude_ro\npassword=%s\ndatabase=%s\n' "$DATABASE_HOST" "$pw" "$DATABASE_NAME" > "$CNF_DIR/mysql_sea.cnf"
    chmod 600 "$CNF_DIR/mysql_sea.cnf"
    echo "SEA DB: $DATABASE_NAME"
    mysql --defaults-extra-file="$rootcnf" -N -e "SHOW GRANTS FOR 'claude_ro'@'localhost';"
  )
fi

echo "== old tmux session 0"
if tmux has-session -t '=0' 2>/dev/null; then
  tmux kill-session -t '=0'
  echo "stopped session 0; start the lines with: devctl start tw, devctl start sea"
else
  echo "no session 0"
fi
