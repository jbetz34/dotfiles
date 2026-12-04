#!/usr/bin/env bash
# Claude Code PostToolUse hook: lint-fix and format the Python file just edited.
# Exit 2 sends whatever ruff couldn't fix back to Claude.
command -v ruff >/dev/null 2>&1 || exit 0
command -v jq >/dev/null 2>&1 || exit 0

file="$(jq -r '.tool_input.file_path // empty')"
case "$file" in *.py|*.pyi) ;; *) exit 0 ;; esac
[ -f "$file" ] || exit 0

# Use the project's ruff config and exclusions.
cd "$(dirname "$file")" || exit 0

# F401 is reported but not auto-fixed: otherwise an import added one edit
# before its first use would be deleted.
out="$(ruff check --fix --unfixable F401 --force-exclude --quiet --output-format concise "$file" 2>&1)"
rc=$?
fmt="$(ruff format --force-exclude --quiet "$file" 2>&1)" || rc=1

if [ "$rc" -ne 0 ]; then
  printf '%s\n' "$out" "$fmt" >&2
  exit 2
fi
