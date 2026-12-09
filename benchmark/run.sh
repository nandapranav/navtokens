#!/usr/bin/env bash
# Compare token usage with and without navtokens using the Claude Code CLI.
# Requires: `claude` logged in (run `claude` then /login) and jq.
# Usage: ./benchmark/run.sh
set -euo pipefail
SKILL="$(cd "$(dirname "$0")/.." && pwd)/SKILL.md"
PROMPTS=(
  "Explain the difference between a mutex and a semaphore."
  "Write a Python function that dedupes a list while preserving order, with a short explanation."
  "What are the main causes of a 'connection reset by peer' error and how do I debug it?"
  "Give me a regex to validate an email address and explain its limits."
  "How should I structure a small REST API in Node.js?"
)
total() { jq -r '[.usage.input_tokens,.usage.output_tokens,.usage.cache_creation_input_tokens,.usage.cache_read_input_tokens]|map(.//0)|add'; }
base=0; skill=0
for p in "${PROMPTS[@]}"; do
  a=$(claude -p "$p" --output-format json --max-turns 1 | total)
  b=$(claude -p "$p" --append-system-prompt "$(cat "$SKILL")" --output-format json --max-turns 1 | total)
  printf '%-70.70s base=%s navtokens=%s\n' "$p" "$a" "$b"
  base=$((base+a)); skill=$((skill+b))
done
echo "TOTAL base=$base navtokens=$skill saved=$((base-skill))"
