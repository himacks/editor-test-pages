#!/usr/bin/env bash
# Serve the editor test pages on localhost.
#
# Usage: ./serve.sh [port]
#   port defaults to 8080.

set -e
cd "$(dirname "$0")"
PORT="${1:-8080}"

echo "Serving editor-test-pages on http://localhost:${PORT}"
echo "  index:  http://localhost:${PORT}/"
echo "  ctrl-c to stop"
echo

exec python3 -m http.server "$PORT"
