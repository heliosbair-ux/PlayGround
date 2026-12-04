#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd -P)"
export PROJECT_DIR
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
export PORT

run_timed() {
  /usr/bin/time -p "$@"
}

run_timed npm install --ignore-scripts --no-audit --no-fund
run_timed npm run build
run_timed node -e '
const fs = require("node:fs");
const path = require("node:path");
const project = process.env.PROJECT_DIR;
const output = "/home/runner/work/_temp/omgithub-web/deployment-output.json";
fs.mkdirSync(path.dirname(output), { recursive: true });
fs.writeFileSync(output, JSON.stringify({ project, directory: path.join(project, "dist") }));
'

# Keep the server process in the foreground for the controller-owned tmux session.
run_timed node server.js
