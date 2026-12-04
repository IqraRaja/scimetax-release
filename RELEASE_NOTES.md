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

## Image archives

Built and verified 2026-12-04. Sizes and SHA-256 of the distributable archives:

| File | Size | SHA-256 |
|---|---|---|
| `backend-1.0.0-arm64.tar` | 78 MB (81,372,160 B) | `19f4507b9d96d56aa3e038fb5cf97a26ba6719fa75701e8f268b0dc506e8f4e0` |
| `backend-1.0.0-amd64.tar` | 78 MB (82,159,104 B) | `c101e5fa2aab503ba2cf6502d10b3f21c2cfeb3e7a8ab063791de17ef33a22fc` |
| `frontend-1.0.0-arm64.tar` | 86 MB (89,977,856 B) | `faff9356b3e43adbc4b3aa8e9762ad57f94f4dfef7d858f4aebd3f8f65f36ec6` |
| `frontend-1.0.0-amd64.tar` | 85 MB (89,268,224 B) | `30bdacc5fe3af72f2dc1c72eb57085496e686de6a6738efc6479d140d0afbf69` |

## Supported systems and test status

Not claimed as supported until verified. This distinguishes tests on a **physical machine** from
tests under **CPU emulation** (amd64 images run on Apple Silicon via Rosetta/QEMU).

| Platform | Image arch | Status |
|---|---|---|
| macOS Apple Silicon (ARM64) | arm64 | **Verified on a physical machine.** Image architecture confirmed (`linux/arm64`, compiled modules ELF aarch64). Clean install from the archives: checksums, startup, both container health checks, shutdown, Demo Mode, Live Extraction against a local Ollama (8 items), PDF rendering, evidence highlighting, phrase search, and all four exports (valid PDF). |
| Windows 10/11 (x86-64) | amd64 | **Not verified on physical hardware.** The amd64 images are built and architecture-verified (`linux/amd64`, ELF x86-64), and the stack was smoke-tested (startup, health, Demo Mode, rendering, highlighting, all four exports, live extraction) **only under emulation** on Apple Silicon. Needs a run on a real Windows 11 + Docker Desktop machine. |
| Ubuntu / Linux (x86-64) | amd64 | **Not verified on physical hardware.** Same emulated smoke test as above. On plain Docker Engine (not Docker Desktop), use the in-container Ollama option; `host.docker.internal` is a Docker Desktop feature. |
| macOS Intel (x86-64) | amd64 | **Not verified.** No Intel Mac was available. |

Both architectures are provided so one package can serve Apple Silicon and x86-64 once the x86-64
platforms are verified on real hardware.

## Verification performed for 1.0.0 (2026-12-04)

- **Python tests:** 140 passed (including `test_pdf_io` for text, page references, evidence verdicts,
  highlighting, rendering, and a guard that no runtime module imports PyMuPDF).
- **Architecture:** all four images confirmed `linux/arm64` or `linux/amd64`; compiled backend
  modules are ELF aarch64 / x86-64 respectively.
- **Clean install (arm64, physical):** images removed, reloaded from the archives, checksums
  verified, full functional test passed, clean shutdown.
- **amd64 (emulated):** functional smoke test passed under Rosetta.
- **Package inspection:** backend image has no project `.py` source, no TypeScript, no PyMuPDF, and
  no dev dependencies (streamlit/httpx/nuitka/pytest absent); `/data` empty; only the base image's
  standard CA certificates present. Frontend image has no `.ts/.tsx`, zero source maps, no `.env`,
  and no `sharp`/libvips native library (only Next.js's own MIT loader file).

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
