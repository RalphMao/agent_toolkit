#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$ROOT_DIR/tools/codex_exec"
BIN_DIR="${HOME}/.local/bin"
DST="${BIN_DIR}/codex_exec"

if [ ! -f "$SRC" ]; then
  echo "install.sh: source script not found at $SRC" >&2
  exit 1
fi

mkdir -p "$BIN_DIR"
install -m 0755 "$SRC" "$DST"

echo "Installed: $DST"
case ":${PATH:-}:" in
  *":$BIN_DIR:"*) ;;
  *)
    echo "Warning: $BIN_DIR is not in your PATH."
    echo "Add this line to your shell config:"
    echo "  export PATH=\"$BIN_DIR:\$PATH\""
    ;;
esac
