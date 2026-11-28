#!/usr/bin/env bash

set -euo pipefail

# Ensure jq is available; if not, skip the hook gracefully
if ! command -v jq >/dev/null 2>&1; then
  exit 0
fi

input=$(cat)

# Check if the edited file is a Go file
if ! echo "$input" | jq -re '.tool_input.file_path | test("\\.go$")' > /dev/null 2>&1; then
  exit 0
fi

# Format the edited Go file. Jung2bot has no `make fmt`; gofmt is what hack/lint.sh uses.
file_path=$(echo "$input" | jq -r '.tool_input.file_path')
gofmt -w "$file_path"
