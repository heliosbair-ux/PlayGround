#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd -P)"
cd "$PROJECT_DIR"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR for evidence output}"
export CAPTURE_STRICT=1
export CAPTURE_AUTO_START=true
export CAPTURE_START_SELECTOR='#begin'

/usr/bin/time -p bash -n "$PROJECT_DIR/capture.sh"
/usr/bin/time -p node -e 'require("node:fs").mkdirSync(process.env.CAPTURE_DIR, { recursive: true })'
/usr/bin/time -p node "${RUNTIME_DIR:?}/scripts/default-capture.mjs"
