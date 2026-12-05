# SciMetaX — Quick Start

**SciMetaX — Scientific Metadata Extraction & Mapping · version 1.0.0**

Get SciMetaX running and try it in a few minutes. For full details see **USER_MANUAL.md**; for
prerequisites see **SYSTEM_REQUIREMENTS.md**.

---

## Step 1 — Install Docker

Install and start Docker, then wait until it reports that it is running.

- **Windows 10/11:** Docker Desktop (it sets up WSL 2 automatically).
- **macOS (Apple Silicon or Intel):** Docker Desktop for your chip.
- **Ubuntu / Linux:** Docker Engine + the Docker Compose plugin.

## Step 2 — Get the application images

The package folder contains the scripts and `docker-compose.yml`, but not the large image archives.
Obtain the two `.tar` files for your computer and `SHA256SUMS.txt` (see **GET_IMAGES.md**), and place
them in an `images/` folder next to `docker-compose.yml`:

- **Apple Silicon Mac:** `backend-1.0.0-arm64.tar`, `frontend-1.0.0-arm64.tar`
- **Windows / Linux / Intel Mac:** `backend-1.0.0-amd64.tar`, `frontend-1.0.0-amd64.tar`

Optional but recommended — verify them:

```
cd images
shasum -a 256 -c SHA256SUMS.txt
```

## Step 3 — Start SciMetaX

Open a terminal in the package folder and run:

- **Windows (PowerShell):** `.\start.ps1`
  If scripts are blocked, run once in the same window:
  `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`, then start again.
- **macOS / Linux:** `./start.sh`

On the first run the script creates `.env` from `.env.example` and loads the images from
`images/*.tar` (about a minute). When it finishes it prints the address.

## Step 4 — Open it in your browser

Open **http://127.0.0.1:3000**.

To use a different port, edit `SMS_PORT` in `.env` and start again.

## Step 5 — Try Demo Mode (no model needed)

In the sidebar open **Demo Mode**, click **Load the demo**, then **Start the tour**. This loads two
synthetic documents and their recorded, verified results. No Ollama is required — it is the fastest
way to see the whole workflow.

## Step 6 (optional) — Live Extraction on your own documents

This needs a local model.

1. Install **Ollama** ([ollama.com/download](https://ollama.com/download)).
2. Download the model once: `ollama pull qwen2.5:3b` (~1.9 GB).
3. Make sure Ollama is running, then start SciMetaX normally (the default `.env` already points at
   the Ollama on your computer).
4. Open **New Extraction**, upload a **text-based PDF or TXT** file, choose a profile, and run it.

No Ollama installed? Start with the in-container model instead:
`./start.sh --with-ollama` (macOS/Linux) or `.\start.ps1 -WithOllama` (Windows). It downloads the
model on first run and runs it on the CPU (slower).

## Step 7 — Stop it

- **Windows:** `.\stop.ps1` — **macOS / Linux:** `./stop.sh`
  Your uploaded documents and results are kept.
- Add `--clean` (or `-Clean` on Windows) to also delete all stored data and any downloaded model.

---

### Good to know

- SciMetaX reads the **text layer** of PDFs — it has **no OCR**, so scanned PDFs without selectable
  text cannot be processed. Use a text-based PDF or a TXT file.
- Only the **first 18,000 characters** of a document are sent to the model.
- Everything runs locally; your documents never leave your computer.

*Independently developed research prototype — not an official KIT or NFDI-MatWerk product.*
