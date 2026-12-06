# Release notes — SciMetaX 1.0.0

_Scientific Metadata Extraction & Mapping — an LLM-powered platform for scientific metadata extraction, mapping, verification and validation._

Local, closed-source application package (Docker). Contains the compiled application and synthetic
demonstration data. No source code is included.

## Contents

- Backend image: extraction engine + API, compiled to native modules with Nuitka (no `.py` source).
- Frontend image: Next.js production standalone server (no TypeScript source, no source maps).
- Two synthetic demonstration documents and their recorded model output.
- `docker-compose.yml`, `.env.example`, start/stop scripts (`start.sh`/`stop.sh` for macOS and Linux;
  `start.bat`/`stop.bat` and `start.ps1`/`stop.ps1` for Windows), documentation.

## Download packages

SciMetaX 1.0.0 ships as two self-contained packages. A user downloads the one for their computer,
unzips it and runs the start script — the images are already inside, so no image files are chosen or
loaded by hand.

| Package | For | Images included |
|---|---|---|
| `SciMetaX-1.0.0-AppleSilicon.zip` | Apple Silicon Macs (M1–M4) | arm64 backend + frontend |
| `SciMetaX-1.0.0-Windows-Intel.zip` | Windows, Linux, Intel Mac | amd64 backend + frontend |

SHA-256 of the two packages (built 2026-12-06):

| Package | Size | SHA-256 |
|---|---|---|
| `SciMetaX-1.0.0-AppleSilicon.zip` | 163 MB (171,119,862 B) | `8da67d8c4ec5b57e6a9298e00e6a24693a98eed0e2bc3c8c94496dbfb4c3571c` |
| `SciMetaX-1.0.0-Windows-Intel.zip` | 164 MB (171,483,156 B) | `3063187805131b45d2b74fa4b3cd3a65a436fef368c0024c2e4da840f908c6a0` |

## Features

- **Demo Mode** — explore the full workflow on synthetic data without Ollama.
- **Live Extraction Mode** — extract from your own PDF/TXT files with a local `qwen2.5:3b` via
  Ollama (installed on the computer, or run as the optional container).
- Evidence verification, validation, schema mapping, and JSON/CSV/PDF/Markdown exports.

## Image archives

Built and verified 2026-12-05. Sizes and SHA-256 of the distributable archives:

| File | Size | SHA-256 |
|---|---|---|
| `backend-1.0.0-arm64.tar` | 78 MB (81,371,136 B) | `db3bcf42f4d348e5292e4b80ac3c39f99862b042782384844bf29c69a5fb56f1` |
| `backend-1.0.0-amd64.tar` | 78 MB (82,158,592 B) | `25b28064f504874b9f52b035fd64681a8183de29109f000f7922ed879156e9d8` |
| `frontend-1.0.0-arm64.tar` | 86 MB (89,986,560 B) | `834829ec1b7e72f62dd0a3056ab0324bdb023ea9d843e126f8ca53df3f7e9aa0` |
| `frontend-1.0.0-amd64.tar` | 85 MB (89,276,416 B) | `4383585c8309dcdad4ba34c59cac978a4f611f1c7b63e6d632e38be92b2eeb7b` |

## Supported systems and test status

Not claimed as supported until verified. This distinguishes tests on a **physical machine** from
tests under **CPU emulation** (amd64 images run on Apple Silicon via Rosetta/QEMU).

| Platform | Image arch | Status |
|---|---|---|
| macOS Apple Silicon (ARM64) | arm64 | **Verified on a physical machine.** Image architecture confirmed (`linux/arm64`, compiled modules ELF aarch64). Clean install from the archives: checksums, startup, both container health checks, shutdown, Demo Mode, Live Extraction against a local Ollama (6 items), PDF rendering, evidence highlighting, phrase search, and all four exports (valid PDF). |
| Windows 10/11 (x86-64) | amd64 | **Not verified on physical hardware.** The amd64 images are built and architecture-verified (`linux/amd64`, ELF x86-64), and the stack was smoke-tested (startup, health, Demo Mode, rendering, highlighting, all four exports, live extraction) **only under emulation** on Apple Silicon. Needs a run on a real Windows 11 + Docker Desktop machine. |
| Ubuntu / Linux (x86-64) | amd64 | **Not verified on physical hardware.** Same emulated smoke test as above. On plain Docker Engine (not Docker Desktop), use the in-container Ollama option; `host.docker.internal` is a Docker Desktop feature. |
| macOS Intel (x86-64) | amd64 | **Not verified.** No Intel Mac was available. |

Both architectures are provided so one package can serve Apple Silicon and x86-64 once the x86-64
platforms are verified on real hardware.

## Verification performed for 1.0.0 (2026-12-05)

- **Python tests:** 140 passed (including `test_pdf_io` for text, page references, evidence verdicts,
  highlighting, rendering, and a guard that no runtime module imports PyMuPDF).
- **Architecture:** all four images confirmed `linux/arm64` or `linux/amd64`; compiled backend
  modules are ELF aarch64 / x86-64 respectively.
- **Clean install (arm64, physical):** images removed, reloaded from the archives, checksums
  verified, full functional test passed, clean shutdown.
- **amd64 (emulated):** functional smoke test passed under Rosetta.
- **Download packages (2026-12-06):** both self-contained ZIPs assembled and re-tested from a clean
  state (application images removed first).
  - **Apple Silicon package (physical):** ZIP SHA-256 verified, unpacked, `images/SHA256SUMS.txt`
    verified (both `OK`), `./start.sh` loaded the bundled images, both containers reported healthy,
    the frontend served (title "SciMetaX"), `/api/health` returned `ok` with the model reachable, the
    documents API and the two synthetic demo documents were present, and `./stop.sh` shut it down
    cleanly. Run on real Apple Silicon hardware.
  - **Windows/Intel package (emulated):** same sequence under CPU emulation on Apple Silicon — the
    bundled `:1.0.0-amd64` images loaded, both containers reported healthy, and the frontend and
    `/api/health` served correctly. **Not** run on physical Windows, Linux or Intel hardware.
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
