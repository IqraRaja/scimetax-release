#!/usr/bin/env bash
# Start Scientific Metadata Studio (macOS and Linux).
#   ./start.sh                 start the application
#   ./start.sh --with-ollama   also start Ollama in a container (slower; CPU only)
set -euo pipefail
cd "$(dirname "$0")"

if ! docker info >/dev/null 2>&1; then
  echo "Docker is not running. Start Docker Desktop (macOS) or the Docker service (Linux) and try again." >&2
  exit 1
fi

[ -f .env ] || { cp .env.example .env; echo "Created .env from .env.example."; }

# Load the images from the bundled tar files on first run.
if ! docker image inspect scientific-metadata-studio-backend:1.0.0 >/dev/null 2>&1; then
  for t in images/*.tar; do [ -e "$t" ] && { echo "Loading $t ..."; docker load -i "$t"; }; done
fi

echo "Starting ..."
if [ "${1:-}" = "--with-ollama" ]; then
  docker compose --profile ollama up -d
else
  docker compose up -d
fi

# SMS_PORT in the environment overrides the value in .env (Compose uses it the same way).
PORT="${SMS_PORT:-$(grep -E '^SMS_PORT=' .env | cut -d= -f2 | tr -d '[:space:]')}"
PORT="${PORT:-3000}"
if [ "${1:-}" = "--with-ollama" ]; then
  echo "Pulling the model into the Ollama container (first run only) ..."
  docker compose exec -T ollama ollama pull qwen2.5:3b || true
fi
echo
echo "Scientific Metadata Studio is starting at:  http://127.0.0.1:${PORT}"
echo "Stop it with:  ./stop.sh"
