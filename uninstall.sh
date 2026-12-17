#!/usr/bin/env bash
set -euo pipefail

BIN_LINK="${HOME}/.local/bin/dev-launcher"
BASHRC="${HOME}/.bashrc"

if [ -L "${BIN_LINK}" ] || [ -f "${BIN_LINK}" ]; then
  rm -f "${BIN_LINK}"
  echo "Removed ${BIN_LINK}"
fi

if [ -f "${BASHRC}" ]; then
  python3 - "${BASHRC}" <<'PY'
import re
import sys
from pathlib import Path

bashrc = Path(sys.argv[1])
content = bashrc.read_text(encoding="utf-8")
updated = re.sub(r"\n?# >>> dev-launcher >>>.*?# <<< dev-launcher <<<\n?", "\n", content, flags=re.DOTALL)
bashrc.write_text(updated, encoding="utf-8")
PY
  echo "Removed dev-launcher block from ${BASHRC}"
fi
