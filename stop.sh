#!/usr/bin/env bash
# Stop Scientific Metadata Studio (macOS and Linux).
#   ./stop.sh            stop the application (your stored documents and results are kept)
#   ./stop.sh --clean    stop and delete all stored data and downloaded models
set -euo pipefail
cd "$(dirname "$0")"

if [ "${1:-}" = "--clean" ]; then
  echo "Stopping and deleting all stored data and models ..."
  docker compose --profile ollama down -v
else
  echo "Stopping (stored data is kept) ..."
  docker compose --profile ollama down
fi
echo "Stopped."
