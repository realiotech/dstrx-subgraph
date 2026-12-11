#!/usr/bin/env bash
set -euo pipefail
npm run codegen
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
npx graph build --output-dir "$out"
