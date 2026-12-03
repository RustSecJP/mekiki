#!/bin/bash
# Runs a built unforge binary against committed fixtures, so a broken build or a
# signature that the hardened runtime rejects fails the release job.
#
#   ./scripts/smoke-cli.sh path/to/unforge
set -euo pipefail
bin="${1:?usage: smoke-cli.sh <unforge binary>}"
fixtures="$(dirname "$0")/../testdata/anomalous/files"

"$bin" --version
"$bin" elf "$fixtures/x86_64/s00-baseline.elf" > /dev/null
"$bin" elf "$fixtures/aarch64/s00-baseline.elf" > /dev/null
"$bin" disasm --count 64 "$fixtures/x86_64/s00-baseline.elf" > /dev/null
echo "smoke test passed: $bin"
