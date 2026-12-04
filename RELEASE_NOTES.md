# Release notes — Scientific Metadata Studio 1.0.0

Local, closed-source application package (Docker). Contains the compiled application and synthetic
demonstration data. No source code is included.

## Contents

- Backend image: extraction engine + API, compiled to native modules with Nuitka (no `.py` source).
- Frontend image: Next.js production standalone server (no TypeScript source, no source maps).
- Two synthetic demonstration documents and their recorded model output.
- `docker-compose.yml`, `.env.example`, start/stop scripts (macOS, Linux, Windows), documentation.

## Features

- **Demo Mode** — explore the full workflow on synthetic data without Ollama.
- **Live Extraction Mode** — extract from your own PDF/TXT files with a local `qwen2.5:3b` via
  Ollama (installed on the computer, or run as the optional container).
- Evidence verification, validation, schema mapping, and JSON/CSV/PDF/Markdown exports.

## Supported systems and test status

The spec is to not claim a platform as supported until verified. Status for this build:

| Platform | Image arch | Status |
|---|---|---|
| macOS Apple Silicon (ARM64) | arm64 | **Verified.** Built natively and fully tested: Demo Mode, a live extraction against a local Ollama, all four exports, and a clean-package install (load from tar, checksums, start/stop). |
| Windows 10/11 (x86-64) | amd64 | **Not verified on real hardware.** The amd64 images build and were smoke-tested, including a live extraction, only under emulation (Rosetta) on Apple Silicon. Needs a test on an actual Windows 11 + Docker Desktop machine. |
| Ubuntu / Linux (x86-64) | amd64 | **Not verified on real hardware.** Same as above. On plain Docker Engine (not Docker Desktop), use the in-container Ollama option; `host.docker.internal` is a Docker Desktop feature. |
| macOS Intel (x86-64) | amd64 | **Not verified.** No Intel Mac was available to test. |

Both architectures are provided so one package can serve Apple Silicon and x86-64 once the x86-64
platforms are verified.

## Known limitations

- Text-based PDFs and TXT only; no OCR. Only the first 18,000 characters of a document are sent to
  the model. A 3B model makes mistakes and flags many values as uncertain; no formal accuracy
  evaluation. In-container Ollama runs on the CPU and is slow.
- Single local user; no accounts.

## Licensing

No AGPL or GPL components are shipped. The former AGPL dependency (PyMuPDF) has been replaced with
permissively licensed libraries (pdfplumber, pypdfium2, Pillow, ReportLab). All backend and shipped
frontend dependencies were reviewed and are permissive (MIT/BSD/Apache/MPL-2.0/PSF/HPND). See
**LICENSES.md** for the inventory. The Qwen2.5 model weights (downloaded separately for Live
Extraction) carry their own community licence — review it before any non-personal use.

## Not included

No source code (`.py`, `.ts`, `.tsx`), no prompts or verification logic as source, no development
history, no credentials, no real research documents, no local databases or personal data.
