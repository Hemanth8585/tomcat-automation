#!/usr/bin/env bash
set -o pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: bash smoke-test.sh <url> <expected-version>" >&2
  exit 2
fi

url="$1"
expected_version="$2"

curl -fsS --max-time 5 "$url" |
  grep -Fx "  <p>Version: ${expected_version}</p>"
