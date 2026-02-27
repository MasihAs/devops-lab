#!/usr/bin/env bash
set -euo pipefail

echo "✅ Healthcheck started..."

# Check required files exist
test -f README.md

# Basic lint: no Windows CRLF in README
if file README.md | grep -qi "CRLF"; then
  echo "❌ README.md has CRLF line endings"
  exit 1
fi

echo "✅ Healthcheck passed."
