# SciMetaX — Quick Start

**SciMetaX — Scientific Metadata Extraction & Mapping · version 1.0.0**

Three steps to run SciMetaX and try it. For full detail see **USER_MANUAL.md**; for prerequisites see
**SYSTEM_REQUIREMENTS.md**.

> SciMetaX runs inside **Docker**. Docker Desktop is required — SciMetaX does **not** run without it.

---

## Step 1 — Install Docker and download your package

**Install Docker, start it, and wait until it says it is running.**

- **Windows 10/11:** [Docker Desktop](https://docs.docker.com/get-docker/) (it sets up WSL 2 automatically).
- **macOS (Apple Silicon or Intel):** [Docker Desktop](https://docs.docker.com/get-docker/) for your chip.
- **Ubuntu / Linux:** Docker Engine + the Docker Compose plugin.

**Download the one package for your computer** (from the Releases page):

| Your computer | Package |
|---|---|
| Apple Silicon Mac (M1–M4) | `SciMetaX-1.0.0-AppleSilicon.zip` |
| Windows / Linux / Intel Mac | `SciMetaX-1.0.0-Windows-Intel.zip` |

Not sure? On a Mac: Apple menu → **About This Mac**. "Apple M…" is Apple Silicon; "Intel" uses the
Windows/Intel package. The package already contains the application — you do **not** download any
image files separately.

## Step 2 — Unzip and start

Unzip the package to any folder you can write to, then:

- **Windows:** double-click **`start.bat`**.
  (If Windows SmartScreen warns about the script, choose *More info → Run anyway*.)
- **macOS / Linux:** open a terminal in the folder and run **`./start.sh`**.

The first start loads the application (about a minute). When it finishes it prints the address and
opens your browser.

> Advanced (Windows): instead of `start.bat` you can run `.\start.ps1` in PowerShell. If scripts are
> blocked, run once in the same window: `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`.

## Step 3 — Open it and try Demo Mode

Your browser opens at **http://127.0.0.1:3000** (open it yourself if it does not).

In the sidebar open **Demo Mode**, click **Load the demo**, then **Start the tour**. This loads two
synthetic documents with recorded, verified results. No Ollama is required — it is the fastest way to
see the whole workflow.

To use a different port, edit `SMS_PORT` in `.env` and start again.

---

## Optional — Live Extraction on your own documents

This needs a local model.

1. Install **Ollama** ([ollama.com/download](https://ollama.com/download)).
2. Download the model once: `ollama pull qwen2.5:3b` (~1.9 GB).
3. Make sure Ollama is running, then start SciMetaX normally (the default `.env` already points at
   the Ollama on your computer).
4. Open **New Extraction**, upload a **text-based PDF or TXT** file, choose a profile, and run it.

No Ollama installed? Start with the in-container model instead:
`./start.sh --with-ollama` (macOS/Linux) or `start.bat --with-ollama` (Windows). It downloads the
model on first run and runs it on the CPU (slower).

## Stopping

- **Windows:** double-click **`stop.bat`** — **macOS / Linux:** run **`./stop.sh`**.
  Your uploaded documents and results are kept.
- Add `--clean` to also delete all stored data and any downloaded model.

---

### Good to know

- SciMetaX reads the **text layer** of PDFs — it has **no OCR**, so scanned PDFs without selectable
  text cannot be processed. Use a text-based PDF or a TXT file.
- Only the **first 18,000 characters** of a document are sent to the model.
- Everything runs locally; your documents never leave your computer.

*Independently developed research prototype — not an official KIT or NFDI-MatWerk product.*
