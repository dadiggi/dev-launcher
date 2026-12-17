#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
BASHRC="${HOME}/.bashrc"

mkdir -p "${BIN_DIR}"
ln -sf "${REPO_DIR}/dev-launcher" "${BIN_DIR}/dev-launcher"
chmod +x "${REPO_DIR}/dev-launcher"

python3 - "${BASHRC}" <<'PY'
import re
import sys
from pathlib import Path

bashrc = Path(sys.argv[1])
bashrc.touch(exist_ok=True)
content = bashrc.read_text(encoding="utf-8")

snippet = r"""# >>> dev-launcher >>>
dev() {
  local out action target cmd
  out="$(command dev-launcher "$@")" || return
  [ -z "$out" ] && return
  IFS=$'\t' read -r action target cmd <<< "$out"
  case "$action" in
    cd)
      builtin cd "$target" || return
      ;;
    run)
      builtin cd "$target" || return
      case "$cmd" in
        code)
          code .
          ;;
        "")
          ;;
        *)
          "$cmd"
          ;;
      esac
      ;;
  esac
}
alias d=dev

# Auto-launch on fresh interactive top-level WSL shells (skipped in IDEs/tmux/subshells)
if [[ $- == *i* ]] \
   && [ -t 0 ] && [ -t 1 ] \
   && [ -z "${DEV_LAUNCHER_DONE:-}" ] \
   && [ -z "${NO_DEV_LAUNCHER:-}" ] \
   && [ -z "${TMUX:-}" ] \
   && [ -z "${STY:-}" ] \
   && [ -z "${VSCODE_INJECTION:-}" ] \
   && [ "${TERM_PROGRAM:-}" != "vscode" ] \
   && [ -z "${INSIDE_EMACS:-}" ] \
   && [ -z "${ANTIGRAVITY_CLI:-}" ] \
   && [ -z "${ANTIGRAVITY_AGENT:-}" ] \
   && command -v dev-launcher >/dev/null 2>&1; then
  case "$PWD" in
    "$HOME"|"$HOME/dev"|/mnt/*)
      export DEV_LAUNCHER_DONE=1
      dev --startup
      ;;
  esac
fi
# <<< dev-launcher <<<"""

pattern = re.compile(r"# >>> dev-launcher >>>.*?# <<< dev-launcher <<<", re.DOTALL)
if pattern.search(content):
    updated = pattern.sub(lambda _: snippet, content, count=1)
else:
    updated = content.rstrip() + "\n\n" + snippet + "\n"

bashrc.write_text(updated, encoding="utf-8")
PY

bash -n "${BASHRC}"
echo "Installed dev-launcher -> ${BIN_DIR}/dev-launcher"
echo "Updated ${BASHRC}. Run 'source ~/.bashrc' or open a new WSL shell."
