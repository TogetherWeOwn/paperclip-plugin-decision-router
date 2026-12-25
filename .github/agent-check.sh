#!/usr/bin/env bash
# One offline named pre-PR check, the same locally (t3-route) and in .github/workflows/agent-check.yml.
# Runs offline verify and built worker mock-host contract test; omits Actions-only npm-policy.test.mjs.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
case "${#}:${1:-}" in
  1:verify)
    npm ci --ignore-scripts --no-audit --no-fund
    npm run verify
    node --test tests/worker-rpc.test.mjs
    ;;
  *)
    echo "usage: agent-check.sh verify" >&2
    exit 64
    ;;
esac
