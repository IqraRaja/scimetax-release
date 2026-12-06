# Installation and startup

SciMetaX runs on your computer inside Docker containers. You need **Docker** (required), and —
only for extracting your own documents — **Ollama**. SciMetaX does not run without Docker.

## 1. Install Docker

| System | What to install |
|---|---|
| Windows 10/11 | [Docker Desktop](https://docs.docker.com/desktop/install/windows-install/). It enables the required WSL 2 automatically. |
| macOS (Apple Silicon or Intel) | [Docker Desktop](https://docs.docker.com/desktop/install/mac-install/) for your chip. |
| Ubuntu / Linux | [Docker Engine + Docker Compose plugin](https://docs.docker.com/engine/install/ubuntu/). Then add yourself to the `docker` group so you do not need `sudo`. |

Start Docker and wait until it reports that it is running.

## 2. Download and unpack the package

Download the single package for your computer (from the Releases page) and unpack the ZIP to any
folder you can write to (avoid a path with unusual characters):

| Your computer | Package |
|---|---|
| Apple Silicon Mac (M1–M4) | `SciMetaX-1.0.0-AppleSilicon.zip` |
| Windows / Linux / Intel Mac | `SciMetaX-1.0.0-Windows-Intel.zip` |

The package already contains the application images in its `images/` folder — you do not download or
load any image files separately. To verify the download, compare its SHA-256 against the value listed
on the Releases page.

## 3. Start the application

Open the unpacked folder.

- **Windows:** double-click **`start.bat`**.
  Advanced: in PowerShell you can run `.\start.ps1`. If scripts are blocked, run once:
  `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` and start again.
- **macOS / Linux:** open a terminal in the folder and run `./start.sh`.

The start script checks that Docker is installed and running, then on the first start copies
`.env.example` to `.env` and loads the application images from `images/*.tar` (this takes a minute).
When it finishes it prints the address and opens your browser.

Open **http://127.0.0.1:3000**. To use a different port, edit `SMS_PORT` in `.env` and start again.

## 4. Demo Mode (no model needed)

In the application open **Demo Mode → Load the demo → Start the tour**. This explores two synthetic
documents and their checked results. No Ollama is required.

## 5. Live Extraction Mode (your own documents)

This needs a local model. Choose one:

### Option A — Ollama on your computer (recommended, faster)

1. Install [Ollama](https://ollama.com/download).
2. Download the model (about 1.9 GB), once:
   ```
   ollama pull qwen2.5:3b
   ```
3. Make sure Ollama is running, then start SciMetaX normally. The default `.env`
   is already set to reach the Ollama on your computer.
4. In the application use **New Extraction**, upload a PDF or TXT file and run it.

### Option B — Ollama in a container (no separate install)

Runs the model on the CPU inside Docker; slower, and it uses several GB of disk for the model.

1. In `.env` switch the Ollama line to the container one (the file explains both).
2. Start with the model service:
   - **Windows:** `start.bat --with-ollama` (or `.\start.ps1 -WithOllama`)
   - **macOS / Linux:** `./start.sh --with-ollama`
   The first start downloads the model into the container.

## 6. Stopping

- **Windows:** double-click `stop.bat` (or `.\stop.ps1`)  — **macOS / Linux:** `./stop.sh`
  Stops the application; your uploaded documents and results are kept.
- Add `--clean` (or `-Clean` in PowerShell) to also delete all stored data and any downloaded model.

## 7. Updating

Replace this folder with the newer package and run the start script again. Your stored data lives in
a Docker volume and is kept across updates (unless you stopped with `--clean`).

## Where your data is kept

Uploaded documents, results, review and mapping decisions are stored in a Docker **volume** named
`scimetax_sms-data`, on your computer only. Nothing is sent anywhere.

## Supported systems

See **RELEASE_NOTES.md** for the list of systems and which have been tested.
