# SciMetaX — local application

_Scientific Metadata Extraction & Mapping — an LLM-powered platform for scientific metadata extraction, mapping, verification and validation._

Evidence-aware extraction, validation and schema mapping of materials-science metadata from
scientific papers, using a **local** language model. SciMetaX runs on your own computer with Docker.
It ships as a compiled application with synthetic demonstration data; it does not contain the source
code.

> Independently developed research prototype in the NFDI-MatWerk context. Not an official KIT or
> NFDI-MatWerk product. No production readiness or formal accuracy evaluation is claimed. The two
> included demonstration documents are **synthetic** and report no real research.

---

## Download — choose one

Pick the single package for your computer. Each package already contains everything you need: the
application, a start script, and the documentation. **You do not download or load any image files
separately.**

| Your computer | Download this package |
|---|---|
| 🍎 **Apple Silicon Mac** (M1, M2, M3, M4) | **`SciMetaX-1.0.0-AppleSilicon.zip`** |
| 🪟 **Windows**, 🐧 **Linux**, or **Intel Mac** | **`SciMetaX-1.0.0-Windows-Intel.zip`** |

Download from this repository's **Releases** page. Not sure which chip your Mac has? Click the Apple
menu → **About This Mac**: "Apple M1/M2/M3/M4" is Apple Silicon; "Intel" is the Windows/Intel package.

**Prerequisite: Docker Desktop.** SciMetaX runs inside Docker and does **not** run without it. Install
**Docker Desktop** (Windows, macOS) or **Docker Engine** (Linux) first — see
[QUICK_START.md](QUICK_START.md). It is free for personal and academic use.

Each download is listed with its **SHA-256 checksum** on the Releases page so you can verify it.

---

## Run it in three steps

1. **Install Docker Desktop** and start it (wait until it says it is running).
2. **Unzip** the package you downloaded.
3. **Start it:**
   - **Windows:** double-click **`start.bat`**
   - **macOS / Linux:** open a terminal in the folder and run **`./start.sh`**

The start script checks Docker, loads the application, prints the address and opens your browser at
**http://127.0.0.1:3000**. In the sidebar choose **Demo Mode → Load the demo** to try it immediately —
no language model needed.

**Stop it:** double-click **`stop.bat`** (Windows) or run **`./stop.sh`** (macOS / Linux).

See **[QUICK_START.md](QUICK_START.md)** for the simple walkthrough and **[USER_MANUAL.md](USER_MANUAL.md)**
for everything.

---

## Two ways to use it

1. **Demo Mode — no model needed.** Explore the whole workflow on two synthetic documents with a
   recorded model output. Works immediately after starting.
2. **Live Extraction Mode — needs Ollama.** Extract metadata from your own PDF or TXT files with a
   local Qwen2.5 model. Requires [Ollama](https://ollama.com) with `qwen2.5:3b`, or the optional
   in-container model (see the User Manual).

Your documents never leave your computer. No cloud service and no API key are used.

## Documentation

- **[QUICK_START.md](QUICK_START.md)** — the simple three-step guide.
- **[USER_MANUAL.md](USER_MANUAL.md)** — the complete user manual (also as **[USER_MANUAL.pdf](USER_MANUAL.pdf)**).
- **[SYSTEM_REQUIREMENTS.md](SYSTEM_REQUIREMENTS.md)** — hardware, software and operating-system prerequisites.
- **[INSTALLATION.md](INSTALLATION.md)** — detailed installation, startup options and where your data lives.
- **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)** — common problems and fixes.
- **[RELEASE_NOTES.md](RELEASE_NOTES.md)** — what is in this release and its testing status.
- **[LICENSES.md](LICENSES.md)** — third-party licences.

## What is inside each package

```
start.bat / start.sh / start.ps1   start (add --with-ollama / -WithOllama for the in-container model)
stop.bat  / stop.sh  / stop.ps1    stop (add --clean / -Clean to also delete stored data)
docker-compose.yml                 how the two services run
.env.example                       settings (copied to .env on first start)
images/                            the application images (.tar) for this computer, with SHA256SUMS.txt
QUICK_START.md                     the simple three-step guide
USER_MANUAL.md / USER_MANUAL.pdf   complete user manual
SYSTEM_REQUIREMENTS.md             hardware, software and OS prerequisites
docs/img/                          screenshots used by the manual
INSTALLATION.md, TROUBLESHOOTING.md, RELEASE_NOTES.md, LICENSES.md
```

The application runs as two containers: a **frontend** (the web interface) and a **backend** (the
extraction engine and API). Only the frontend is reachable, and only from your own computer
(`127.0.0.1`). The backend is not exposed.

> Note for maintainers: this source-free repository tracks the scripts, compose file and
> documentation only — the large image `.tar` files are distributed inside the two download packages
> (and as release assets), never committed to git. See
> **[GET_IMAGES.md](GET_IMAGES.md)** for how the packages are assembled.
