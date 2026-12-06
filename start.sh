#!/usr/bin/env bash
# Start SciMetaX (macOS and Linux).
#
#   ./start.sh                 start the application
#   ./start.sh --with-ollama   also start Ollama in a container (slower; CPU only)
#
# This script checks Docker, loads the application images that ship in this package,
# starts SciMetaX and prints the address to open in your browser. You do not need to
# choose or load any image files yourself.
set -euo pipefail
cd "$(dirname "$0")"

# 1. Is Docker installed?
if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed." >&2
  echo "Install Docker Desktop (macOS) or Docker Engine (Linux) first, then run ./start.sh again." >&2
  echo "See QUICK_START.md or https://docs.docker.com/get-docker/" >&2
  exit 1
fi

# 2. Is Docker running?
if ! docker info >/dev/null 2>&1; then
  echo "Docker is installed but not running." >&2
  echo "Start Docker Desktop (macOS) or the Docker service (Linux: sudo systemctl start docker)," >&2
  echo "wait until it reports that it is running, then run ./start.sh again." >&2
  exit 1
fi

# 3. Is the Docker Compose v2 plugin available?
if ! docker compose version >/dev/null 2>&1; then
  echo "The Docker Compose plugin (the 'docker compose' command) was not found." >&2
  echo "Update Docker Desktop, or install the docker-compose-plugin package on Linux." >&2
  exit 1
fi

# 4. First-run settings file.
[ -f .env ] || { cp .env.example .env; echo "Created .env from .env.example."; }

# Which image version this package uses (matches the images in images/).
VERSION="$(grep -E '^SMS_VERSION=' .env | cut -d= -f2 | tr -d '[:space:]')"
VERSION="${VERSION:-1.0.0}"

# 5. Load the bundled images on the first run (only if not already loaded).
if ! docker image inspect "scimetax-backend:${VERSION}" >/dev/null 2>&1; then
  shopt -s nullglob
  tars=(images/*.tar)
  if [ ${#tars[@]} -eq 0 ]; then
    echo "No application images found in the images/ folder." >&2
    echo "Make sure you unpacked the complete package for your computer." >&2
    exit 1
  fi
  for t in "${tars[@]}"; do
    echo "Loading $t ..."
    docker load -i "$t"
  done
fi

# 6. Start.
echo "Starting SciMetaX ..."
if [ "${1:-}" = "--with-ollama" ]; then
  docker compose --profile ollama up -d
else
  docker compose up -d
fi

# SMS_PORT in the environment overrides the value in .env (Compose uses it the same way).
PORT="${SMS_PORT:-$(grep -E '^SMS_PORT=' .env | cut -d= -f2 | tr -d '[:space:]')}"
PORT="${PORT:-3000}"

if [ "${1:-}" = "--with-ollama" ]; then
  echo "Pulling the model into the Ollama container (first run only; this can take a while) ..."
  docker compose exec -T ollama ollama pull qwen2.5:3b || true
fi

URL="http://127.0.0.1:${PORT}"
echo
echo "SciMetaX is starting at:  ${URL}"
echo "It may take a few seconds to become ready. Open that address in your browser."
echo "Stop it with:  ./stop.sh"

# 7. Best-effort: open the browser (ignored if it is not possible).
if command -v open >/dev/null 2>&1; then
  open "${URL}" >/dev/null 2>&1 || true        # macOS
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "${URL}" >/dev/null 2>&1 || true     # Linux desktop
fi
