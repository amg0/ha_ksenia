#!/usr/bin/env bash
# Antigravity Stop hook for backend quality checks (ksenia integration).
# Reads hook JSON from stdin and outputs:
#   - {} when continuationActive is true, no backend Python files changed, or all checks pass
#   - {"decision": "continue", "reason": "..."} (first 25 lines of output) on failure

set -uo pipefail

INPUT="$(cat || true)"

# Anti-loop guard: exit silently if a continuation is already active
if [ -n "$INPUT" ] && command -v jq >/dev/null 2>&1; then
    if jq -e '.continuationActive == true' >/dev/null 2>&1 <<<"$INPUT"; then
        printf '{}\n'
        exit 0
    fi
elif [ -n "$INPUT" ] && command -v python3 >/dev/null 2>&1; then
    if python3 -c 'import json, sys; sys.exit(0 if json.loads(sys.argv[1]).get("continuationActive") is True else 1)' "$INPUT" 2>/dev/null; then
        printf '{}\n'
        exit 0
    fi
fi

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$REPO_ROOT" || exit 0

# Only run when backend Python files have been modified or added
CHANGED="$(git status --porcelain -- 'custom_components/ksenia/**/*.py' 'custom_components/ksenia/*.py' 'tests/**/*.py' 'tests/*.py' 'script/.lib/*.py' 'script/tests/*.py' 2>/dev/null || true)"
if [ -z "$CHANGED" ]; then
    printf '{}\n'
    exit 0
fi

# Run lint, static type check, and tests via the repository scripts
OUTPUT=""
if ! OUTPUT="$(
    ./script/python-check &&
        ./script/type-check &&
        ./script/test
)" 2>&1; then
    TRUNCATED="$(printf '%s\n' "$OUTPUT" | head -n 25)"
    if command -v jq >/dev/null 2>&1; then
        jq -n --arg reason "$TRUNCATED" '{"decision": "continue", "reason": $reason}'
    elif command -v python3 >/dev/null 2>&1; then
        python3 -c 'import json, sys; print(json.dumps({"decision": "continue", "reason": sys.argv[1]}))' "$TRUNCATED"
    else
        printf '{"decision": "continue", "reason": "Backend quality checks failed (python-check / type-check / test)."}\n'
    fi
    exit 0
fi

printf '{}\n'
