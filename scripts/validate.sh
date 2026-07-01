#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILL="$REPO_ROOT/skills/autoresearch"

if [[ ! -f "$SKILL/SKILL.md" ]]; then
  echo "missing skill/SKILL.md" >&2
  exit 1
fi

if grep -qE '^version:' "$SKILL/SKILL.md"; then
  echo "Codex SKILL.md must not contain unsupported version frontmatter" >&2
  exit 1
fi

grep -q '^name: autoresearch$' "$SKILL/SKILL.md"
grep -q '^description:' "$SKILL/SKILL.md"
grep -qF '$autoresearch' "$SKILL/agents/openai.yaml"

if command -v python3 >/dev/null 2>&1; then
  validator="$HOME/.codex/skills/.system/skill-creator/scripts/quick_validate.py"
  if [[ -f "$validator" ]]; then
    python3 "$validator" "$SKILL"
  fi
fi

bash "$SKILL/scripts/orchestrate.sh" classify "make the model faster" | grep -qx "optimize-metric"
set +e
screen_out="$(bash "$SKILL/scripts/orchestrate.sh" screen-cmd "rm -rf /tmp/x")"
screen_code=$?
set -e
[[ "$screen_out" == "refuse" && "$screen_code" -eq 1 ]]
bash "$SKILL/scripts/score-regression.sh" rubric "$SKILL/regression.md" | grep -qE '^SCORE: [3-9][0-9]$'

if find "$REPO_ROOT" -maxdepth 2 -type d \( -name .claude -o -name .opencode -o -name claude-plugin -o -name plugins \) | grep -q .; then
  echo "found upstream multi-platform layout directory" >&2
  exit 1
fi

if rg -n "github.com/aalvsz/autoresearch\\.git" "$REPO_ROOT" >/tmp/autoresearch-codex-stale-refs.txt; then
  cat /tmp/autoresearch-codex-stale-refs.txt >&2
  exit 1
fi

echo "Autoresearch Codex validation passed"
