# SciMetaX — System Requirements

**SciMetaX — Scientific Metadata Extraction & Mapping · version 1.0.0**

This page lists what you need to run SciMetaX on your own computer. SciMetaX runs entirely locally
inside Docker containers; it does not use any cloud service and your documents never leave your
machine.

---

## 1. Summary

| | Demo Mode only | Live Extraction (your own documents) |
|---|---|---|
| Docker | Required | Required |
| Ollama + Qwen2.5:3b model | Not needed | Required |
| Internet | Only once, to download SciMetaX and Docker | Only once, to download the model (~1.9 GB) |
| RAM | 8 GB is enough | 16 GB recommended |
| Free disk | ~2 GB (application images) | ~4 GB (images + model) |

Demo Mode works without a language model. Live Extraction Mode needs a local Ollama running the
`qwen2.5:3b` model.

---

## 2. Operating systems and testing status

SciMetaX is shipped as two ready-to-run packages. Download the single package that matches your
computer — the **Apple Silicon** package for Apple Silicon Macs, or the **Windows/Intel** package for
Windows, Linux and Intel Macs. Each package already contains the right application images; you do not
choose image files yourself.

The table below is honest about what has actually been tested. "Verified on a physical machine"
means the release archives were installed and run on real hardware. "Emulated only" means the images
were built and architecture-checked, and the application was smoke-tested on an Apple Silicon Mac
running the x86-64 images under CPU emulation (Rosetta/QEMU) — **not** on a real Windows, Linux or
Intel machine.

| Operating system | Package to use | Testing status |
|---|---|---|
| macOS Apple Silicon (M1–M4) | Apple Silicon | **Verified on a physical machine.** Full clean install from the package, Demo Mode, Live Extraction, rendering, highlighting, search and all four exports. |
| Windows 10 / 11 (x86-64) | Windows/Intel | **Built and architecture-verified; tested under emulation only.** Not yet verified on a real Windows machine. |
| Ubuntu / Linux (x86-64) | Windows/Intel | **Built and architecture-verified; tested under emulation only.** Not yet verified on real Linux hardware. On plain Docker Engine (not Docker Desktop) use the in-container Ollama option. |
| macOS Intel (x86-64) | Windows/Intel | **Not verified.** No Intel Mac was available for testing. |

If you run SciMetaX on Windows, Linux or an Intel Mac, please treat it as unverified and report
anything that does not work.

---

## 3. Docker

SciMetaX needs Docker with the Docker Compose plugin (Compose v2, the `docker compose` command).

| System | What to install |
|---|---|
| Windows 10/11 | **Docker Desktop.** It enables the required WSL 2 backend automatically. |
| macOS (Apple Silicon or Intel) | **Docker Desktop** for your chip. |
| Ubuntu / Linux | **Docker Engine + Docker Compose plugin.** Add yourself to the `docker` group to avoid `sudo`. |

Docker must be running before you start SciMetaX. On Linux without Docker Desktop, the
`host.docker.internal` name used to reach an Ollama installed on the host is not available — use the
in-container Ollama option instead (see the User Manual).

---

## 4. Hardware

- **Processor:** any 64-bit CPU (Apple Silicon arm64, or x86-64). No GPU is required or used.
- **Memory:** 8 GB RAM is enough for Demo Mode. For Live Extraction, 16 GB is recommended — the
  application was designed to run on a 16 GB Apple Silicon Mac.
- **Disk space:**
  - Application images: roughly 2 GB once loaded.
  - The `qwen2.5:3b` model (only for Live Extraction): about 1.9 GB more.
- **Display:** any screen; the interface is responsive and also works at narrow widths.

Live Extraction runs the model on the CPU. It is usable but slow — expect seconds to minutes per
document, and longer with the in-container Ollama. Demo Mode is instant because it replays a
recorded model output.

---

## 5. Web browser

SciMetaX opens in your web browser at `http://127.0.0.1:3000` (or the port you choose). Any current
version of Chrome, Edge, Firefox or Safari works. The interface stores only small per-browser
preferences (theme and reduced-motion) locally; all results come from the local backend.

---

## 6. Network and privacy

- No internet connection is needed to **use** SciMetaX once it is installed.
- Internet is used only to download Docker, the SciMetaX image archives, and — for Live Extraction —
  the Ollama model, each once.
- Documents are processed entirely on your computer and are stored in a local Docker volume
  (`scimetax_sms-data`). Nothing is uploaded to any external service.

---

*SciMetaX is an independently developed research prototype (interview demonstrator in the
NFDI-MatWerk context). It is not an official KIT or NFDI-MatWerk product and makes no claim of
production readiness or benchmarked accuracy.*
