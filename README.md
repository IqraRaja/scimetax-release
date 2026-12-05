# SciMetaX — local application

_Scientific Metadata Extraction & Mapping — an LLM-powered platform for scientific metadata extraction, mapping, verification and validation._

Evidence-aware extraction, validation and schema mapping of materials-science metadata from
scientific papers, using a **local** language model. This package runs the application on your own
computer with Docker. It contains the compiled application and synthetic demonstration data; it
does not contain the source code.

> Independently developed research prototype in the NFDI-MatWerk context. Not an official KIT or
> NFDI-MatWerk product. No production readiness or formal accuracy evaluation is claimed. The two
> included documents are **synthetic** and report no real research.

## Two ways to use it

1. **Demo Mode — no model needed.** Explore the whole workflow on two synthetic documents with a
   recorded model output. Works immediately after starting.
2. **Live Extraction Mode — needs Ollama.** Extract metadata from your own PDF or TXT files with a
   local Qwen2.5 model. Requires [Ollama](https://ollama.com) with `qwen2.5:3b` (see INSTALLATION.md).

Your documents never leave your computer. No cloud service and no API key are used.

## Quick start

1. Install **Docker Desktop** (Windows, macOS) or **Docker Engine** (Linux). See INSTALLATION.md.
2. Unpack this package.
3. Start it:
   - **Windows (PowerShell):** `.\start.ps1`
   - **macOS / Linux:** `./start.sh`
4. Open **http://127.0.0.1:3000** and choose *Demo Mode → Load the demo*.
5. Stop it:
   - **Windows:** `.\stop.ps1`
   - **macOS / Linux:** `./stop.sh`

## Documentation

- **[QUICK_START.md](QUICK_START.md)** — concise installation and first-use guide.
- **[USER_MANUAL.md](USER_MANUAL.md)** — the complete user manual (also as **[USER_MANUAL.pdf](USER_MANUAL.pdf)**).
- **[SYSTEM_REQUIREMENTS.md](SYSTEM_REQUIREMENTS.md)** — hardware, software and operating-system prerequisites.
- **[INSTALLATION.md](INSTALLATION.md)** — detailed installation and startup.
- **[GET_IMAGES.md](GET_IMAGES.md)** — how to obtain and verify the application image archives.
- **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)** — common problems and fixes.
- **[RELEASE_NOTES.md](RELEASE_NOTES.md)** — what is in this release and its testing status.
- **[LICENSES.md](LICENSES.md)** — third-party licences.

## What is in the package

```
docker-compose.yml     how the two services run
.env.example           settings (copied to .env on first start)
start.sh / start.ps1   start (add --with-ollama / -WithOllama to run Ollama in a container)
stop.sh  / stop.ps1    stop (add --clean / -Clean to also delete stored data)
images/                the application images as .tar files, with SHA256SUMS.txt
QUICK_START.md         concise install and first-use guide
USER_MANUAL.md         complete user manual  (USER_MANUAL.pdf = PDF version)
SYSTEM_REQUIREMENTS.md hardware, software and OS prerequisites
docs/img/              screenshots used by the manual
INSTALLATION.md, GET_IMAGES.md, TROUBLESHOOTING.md, RELEASE_NOTES.md, LICENSES.md
```

The application runs as two containers: a **frontend** (the web interface) and a **backend** (the
extraction engine and API). Only the frontend is reachable, and only from your own computer
(`127.0.0.1`). The backend is not exposed.
