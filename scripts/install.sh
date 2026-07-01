#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CODEX_ROOT="${CODEX_HOME:-$HOME/.codex}"
TARGET="$CODEX_ROOT/skills/autoresearch"

mkdir -p "$CODEX_ROOT/skills"
rm -rf "$TARGET"
cp -R "$REPO_ROOT/skills/autoresearch" "$TARGET"

printf 'Installed Autoresearch Codex skill to %s\n' "$TARGET"
printf 'Invoke it with: $autoresearch\n'
