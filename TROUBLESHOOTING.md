# Troubleshooting

## "Docker is not installed"
SciMetaX needs Docker. Install **Docker Desktop** (Windows, macOS) or **Docker Engine** (Linux) from
https://docs.docker.com/get-docker/, start it, wait until it reports running, then start SciMetaX
again. SciMetaX does not run without Docker.

## "Docker is not running"
Start Docker Desktop (Windows, macOS) or the Docker service (Linux: `sudo systemctl start docker`)
and wait until it reports running. On Linux, if you get a permission error, add yourself to the
`docker` group (`sudo usermod -aG docker $USER`) and log out and back in.

## Windows warns about the start script, or it is blocked
Use **`start.bat`** (double-click). If Windows SmartScreen warns, choose *More info → Run anyway*.
If you prefer PowerShell (`.\start.ps1`) and it is blocked, run once in the same window:
`Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`, then run `.\start.ps1` again.

## The page does not open / "connection refused"
- Give it a few seconds after the start script finishes; the first start is the slowest.
- Check the containers: `docker compose ps`. Both `backend` and `frontend` should be "Up"
  (the backend "healthy").
- Make sure you opened the port shown by the start script (default `http://127.0.0.1:3000`).
- If the port is already in use, set a different `SMS_PORT` in `.env` and start again.

## The port is already in use
Another program uses the port. Edit `SMS_PORT` in `.env` (e.g. `3001`) and start again.

## Demo Mode works, but my own extraction fails or says Ollama is unreachable
Live Extraction needs Ollama with `qwen2.5:3b`:
- **Ollama on your computer:** confirm it is running (`ollama list` shows `qwen2.5:3b`) and that
  `.env` has the `host.docker.internal` Ollama line. On Linux, Docker Desktop supports
  `host.docker.internal`; with plain Docker Engine, use **Option B** (Ollama in a container).
- **Ollama in a container:** start with `--with-ollama` (or `-WithOllama`) and wait for the model to
  download on the first run. CPU extraction is slow (minutes per document).
- Check the backend's view of Ollama: open `http://127.0.0.1:<port>/api/health` and look at
  `ollama_reachable` and `default_model_installed`.

## Extraction is very slow
A 3B model on the CPU is slow, especially the in-container Ollama. Ollama installed directly on the
computer (Option A) is faster. Only the first 18,000 characters of a document are sent to the model.

## A PDF produces little or nothing
The engine reads the PDF text layer; it has no OCR. Scanned PDFs without text cannot be processed.
Use a text-based PDF or a TXT file.

## I want to start over
Stop with `--clean` (or `-Clean`): `./stop.sh --clean`. This deletes all stored documents, results
and any model downloaded into the container. This cannot be undone.

## Viewing logs
`docker compose logs backend` or `docker compose logs frontend` (add `-f` to follow). Include these
if you report a problem.

## Nothing works and I want a clean slate
```
docker compose --profile ollama down -v
```
then start again. This removes the containers and the stored data (not the application images).
