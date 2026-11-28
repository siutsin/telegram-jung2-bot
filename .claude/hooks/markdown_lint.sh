#!/usr/bin/env bash

set -euo pipefail

# Ensure jq is available; if not, skip the hook gracefully
if ! command -v jq >/dev/null 2>&1; then
  exit 0
fi

input=$(cat)

# Check if the edited file is a Markdown file
if ! echo "$input" | jq -re '.tool_input.file_path | test("\\.md$")' > /dev/null 2>&1; then
  exit 0
fi

# Fix the edited Markdown file. Jung2bot has no `make lint-markdown-fix`; markdownlint-cli2 is what hack/lint.sh uses.
file_path=$(echo "$input" | jq -r '.tool_input.file_path')
markdownlint-cli2 --fix "$file_path"
