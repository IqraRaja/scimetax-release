# SciMetaX — User Manual

**SciMetaX — Scientific Metadata Extraction & Mapping**
*An LLM-powered platform for scientific metadata extraction, mapping, verification and validation.*
Version 1.0.0

---

> **About this software.** SciMetaX is an independently developed research prototype (interview
> demonstrator in the NFDI-MatWerk context). It is **not** an official KIT or NFDI-MatWerk product
> and makes no claim of production readiness or benchmarked accuracy. It runs entirely on your own
> computer; your documents never leave your machine.

---

## Contents

1. What SciMetaX is
2. How it works
3. Supported operating systems and testing status
4. System requirements
5. Installing Docker
6. Downloading and verifying your package
7. Installing and starting SciMetaX
8. Opening SciMetaX in your browser
9. The interface at a glance
10. Demo Mode
11. Live Extraction Mode and Ollama / Qwen2.5:3b
12. Uploading PDF and TXT documents
13. Metadata extraction and understanding results
14. Evidence verification and status indicators
15. Validation and missing values
16. Schema Mapping and target schemas
17. Reviewing and editing extracted metadata
18. Exporting results (JSON, CSV, PDF, Markdown)
19. Stopping, restarting, updating and uninstalling
20. Troubleshooting
21. Privacy and data handling
22. Limitations
23. Licensing notices

---

## 1. What SciMetaX is

SciMetaX extracts structured **metadata** from materials-science papers using a **local** language
model, and — crucially — checks every extracted value against a verbatim quotation from the source
document. It then maps the values onto a prototype target schema and lets you export everything with
its evidence.

It is built to address three problems that make automatic metadata extraction hard to trust:

- **Hallucination.** Language models can invent plausible-looking values. SciMetaX searches for each
  value's supporting quotation verbatim in the document and marks values that cannot be confirmed.
- **Traceability.** Every value keeps its source quotation and the page it was found on, so a human
  can check it.
- **Separation of facts, uncertainty and corrections.** Extracted values, the automated verification
  status, and any human review decision are kept distinct and never silently overwritten.

![SciMetaX Overview page](docs/img/01-overview.jpg)

SciMetaX has two ways to run:

- **Demo Mode** — explore the whole workflow on two synthetic documents with a recorded model
  output. No model installation is needed.
- **Live Extraction Mode** — extract from your own PDF/TXT documents using a local Ollama running the
  `qwen2.5:3b` model.

These two modes are explained in detail in sections 10 and 11.

---

## 2. How it works

Each extraction runs through the same pipeline, implemented once in the backend engine:

1. **Ingest.** The document's text is read page by page (PDFs via their text layer). Scanned PDFs
   with no selectable text are refused — there is **no OCR**.
2. **Extract.** A profile-specific prompt and a JSON schema are sent to the local model
   (`qwen2.5:3b` via Ollama). Only the **first 18,000 characters** of the document are sent.
3. **Validate structure.** The model's output is validated and normalised with Pydantic (types,
   units split from values, null placeholders for missing data).
4. **Verify evidence.** Each quotation is searched verbatim in the source; the page number is taken
   from where the quotation is actually found.
5. **Quality checks.** Value–parameter association (symbols, units, inequalities), duplicate
   detection and technique-vs-instrument rules.
6. **Map and export.** Deterministic mapping to a prototype target schema (exact synonyms + unit
   rules), with optional manual decisions, then export to JSON, CSV, PDF or Markdown.

The browser interface is a thin layer over this engine; Demo Mode and Live Extraction use exactly
the same verification, mapping and export logic.

---

## 3. Supported operating systems and testing status

SciMetaX ships as two ready-to-run packages. Download the **Apple Silicon** package on Apple Silicon
Macs and the **Windows/Intel** package on Windows, Linux and Intel Macs. Each package already
contains the correct images (arm64 or amd64) — you never choose an image file.

| Operating system | Package | Testing status |
|---|---|---|
| macOS Apple Silicon (M1–M4) | Apple Silicon | **Verified on a physical machine** (full clean install and workflow). |
| Windows 10 / 11 (x86-64) | Windows/Intel | **Built and architecture-verified; tested under emulation only.** Not verified on real Windows hardware. |
| Ubuntu / Linux (x86-64) | Windows/Intel | **Built and architecture-verified; tested under emulation only.** Not verified on real Linux hardware. |
| macOS Intel (x86-64) | Windows/Intel | **Not verified** (no Intel Mac was available). |

**Honest note on amd64.** The x86-64 (amd64) images were built and their architecture confirmed, and
the application was smoke-tested on an Apple Silicon Mac running those images under CPU emulation
(Rosetta/QEMU). They have **not** been run on a physical Windows, Linux or Intel machine. Please
treat those platforms as unverified.

---

## 4. System requirements

In short: Docker on a 64-bit computer; 8 GB RAM is enough for Demo Mode, 16 GB is recommended for
Live Extraction; about 2 GB of free disk for the images and ~1.9 GB more for the model. No GPU is
needed. Full details are in **SYSTEM_REQUIREMENTS.md**.

---

## 5. Installing Docker

SciMetaX needs Docker with the Docker Compose plugin. Install it, start it, and wait until it
reports that it is running.

| System | What to install |
|---|---|
| Windows 10/11 | [Docker Desktop](https://docs.docker.com/desktop/install/windows-install/) (enables WSL 2 automatically). |
| macOS (Apple Silicon or Intel) | [Docker Desktop](https://docs.docker.com/desktop/install/mac-install/) for your chip. |
| Ubuntu / Linux | [Docker Engine + Docker Compose plugin](https://docs.docker.com/engine/install/ubuntu/); then add yourself to the `docker` group. |

On Linux without Docker Desktop, the `host.docker.internal` name used to reach an Ollama on the host
is unavailable — use the in-container Ollama option (section 11, Option B).

---

## 6. Downloading and verifying your package

Download the single package for your computer (from the Releases page):

- **Apple Silicon Mac:** `SciMetaX-1.0.0-AppleSilicon.zip`
- **Windows / Linux / Intel Mac:** `SciMetaX-1.0.0-Windows-Intel.zip`

Each package already contains the two application images in its `images/` folder, so you do **not**
download or load any image files separately.

**Verify the download (recommended).** The Releases page lists a SHA-256 for each ZIP. Compare it:

```
# macOS / Linux
shasum -a 256 SciMetaX-1.0.0-AppleSilicon.zip
```
```powershell
# Windows (PowerShell)
Get-FileHash .\SciMetaX-1.0.0-Windows-Intel.zip -Algorithm SHA256
```

The printed value should match the one on the Releases page. The package also contains
`images/SHA256SUMS.txt`; after unpacking you can additionally run `cd images && shasum -a 256 -c
SHA256SUMS.txt`, and each image should report `OK`. The start script loads these images into Docker
automatically on the first run; you do not load them by hand.

---

## 7. Installing and starting SciMetaX

1. Make sure Docker is running.
2. Unpack the package to a folder you can write to (avoid unusual characters in the path).
3. Start the application:

   - **Windows:** double-click **`start.bat`**.
     If Windows SmartScreen warns about it, choose *More info → Run anyway*.
     Advanced alternative in PowerShell:
     ```powershell
     .\start.ps1
     ```
     If PowerShell blocks the script, run this once in the same window, then start again:
     ```powershell
     Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
     ```
   - **macOS / Linux:** open a terminal in the folder and run:
     ```bash
     ./start.sh
     ```

The start script first checks that Docker is installed and running (and stops with a clear message if
not). On the first start it then copies `.env.example` to `.env`, loads the images from `images/*.tar`
(about a minute), starts the containers, prints the address when the backend is healthy, and opens
your browser.

To start the optional in-container model at the same time, add `--with-ollama`
(macOS/Linux) or `-WithOllama`/`--with-ollama` (Windows) — see section 11.

---

## 8. Opening SciMetaX in your browser

Open **http://127.0.0.1:3000**.

To use a different port, edit `SMS_PORT` in `.env` and start again (the start script prints the
address it is using). SciMetaX is bound to your computer only (`127.0.0.1`) and is not reachable from
the network.

---

## 9. The interface at a glance

The sidebar groups the pages into **Workflow**, **Review** and **System**:

| Page | What it is for |
|---|---|
| **Overview** | Dashboard of your real extraction results. |
| **New Extraction** | Upload a document, choose a profile and model, and run the local model. |
| **Documents** | Your uploaded documents and their extractions. |
| **Demo Mode** | Explore two synthetic documents; no Ollama needed. |
| **Metadata Workspace** | The source document beside the extracted values, with evidence. |
| **Schema Mapping** | Automatic and manual mapping to the target schema. |
| **Validation Centre** | Evidence-status review and human decisions. |
| **Reports & Exports** | Download JSON, CSV, PDF and Markdown. |
| **About & Architecture** | How the system works and its limitations. |
| **Settings** | Theme, reduced motion, and read-only system information. |

**Settings** offers a Dark / Light / System theme and a *Reduce motion* switch. These preferences
are stored in your browser only; the system values shown there are read live from the backend.

---

## 10. Demo Mode

Demo Mode is the fastest way to see everything SciMetaX does, and it needs **no model**.

![Demo Mode page](docs/img/02-demo-mode.jpg)

1. In the sidebar open **Demo Mode**.
2. Click **Load the demo**. This loads two synthetic documents — an experimental steel study and a
   theoretical spin-chain model — and replays the model output that was recorded once for each.
3. Click **Start the tour**, or just open **Metadata Workspace**, **Validation Centre**,
   **Schema Mapping** and **Reports & Exports** to explore.
4. To clear any review or mapping decisions you made on the demo, click **Reset demo decisions**.

Everything in the demo documents is invented for demonstration and is labelled **Synthetic demo**
wherever it appears. The recorded model output is replayed, but verification, mapping and exports are
computed **live** by the engine — exactly as they are for your own documents.

---

## 11. Live Extraction Mode and Ollama / Qwen2.5:3b

Live Extraction runs the real model on your own documents. It needs a local **Ollama** serving the
`qwen2.5:3b` model. Choose one of two options.

### Option A — Ollama installed on your computer (recommended, faster)

1. Install Ollama from [ollama.com/download](https://ollama.com/download).
2. Download the model once (about 1.9 GB):
   ```
   ollama pull qwen2.5:3b
   ```
3. Make sure Ollama is running, then start SciMetaX normally. The default `.env` already points the
   backend at the Ollama on your computer (via `host.docker.internal`).
4. Use **New Extraction** to upload and run a document (section 12).

### Option B — Ollama in a container (no separate install)

This runs the model on the CPU inside Docker. It is simpler but slower and uses several GB of disk.

1. In `.env`, switch the Ollama line to the container one (the file explains both lines).
2. Start with the model service:
   - **Windows:** `start.bat --with-ollama` (or `.\start.ps1 -WithOllama`)
   - **macOS / Linux:** `./start.sh --with-ollama`
   The first start downloads the model into the container.

### Checking that the model is reachable

Open `http://127.0.0.1:<port>/api/health` in your browser. Look at `ollama_reachable` and
`default_model_installed` — both should be `true` before Live Extraction will work.

---

## 12. Uploading PDF and TXT documents

![New Extraction page](docs/img/03-new-extraction.jpg)

1. Open **New Extraction**.
2. Under **1 · Document**, drag a file onto the drop zone or click **Browse files**. You can also
   pick one of your already-stored documents.
3. Supported files: **text-based PDF** or **TXT**, up to **25 MB** each.
4. Under **2 · Configuration**, choose the **metadata profile** and the **model**, then run the
   extraction.

**Important limits:**

- SciMetaX reads the PDF **text layer** only. It has **no OCR**, so a scanned PDF with no selectable
  text is refused with a clear message. Use a text-based PDF or a TXT file.
- Only the **first 18,000 characters** of a document are sent to the model. Longer documents are
  accepted, but the document card tells you that only the first characters are used.

### Metadata profiles

| Profile | Use it for |
|---|---|
| **Experimental materials science** (default) | Material, composition, instrument, characterisation technique, method, measurement parameters and experimental conditions. |
| **Theoretical / computational materials science** | Models, methods and parameters of theoretical or computational studies. |

---

## 13. Metadata extraction and understanding results

When you run an extraction, the run panel shows staged progress (queued → the local model generates
schema-constrained JSON → Pydantic validation and evidence checks follow → done). There is **no
percentage** — the local model does not report one.

When it finishes, open the **Metadata Workspace**. It first lists your completed extractions with a
count of values, verified and uncertain — pick one to open it.

![Metadata Workspace — choose an extraction](docs/img/04-workspace-picker.jpg)

Inside, the source document sits beside the extracted values. Selecting a value highlights its
quotation on the page image.

![Metadata Workspace — document beside values](docs/img/05-workspace-document.jpg)

The workspace toolbar lets you switch between the rendered **Page** and the extracted **Model text**,
zoom, and search the document. Buttons give you quick access to **Validation**, **Mapping**, the
**Raw model output** and the **JSON** export for that extraction.

Each extracted value keeps:

- the **value** and its **unit** (exactly as extracted — units are separated from values but never
  converted),
- the **source quotation** the model gave,
- the **page** the quotation was found on,
- an automated **evidence status** (section 14),
- and any **human review decision** you add (section 17).

---

## 14. Evidence verification and status indicators

Every value is checked automatically by searching its quotation verbatim in the document text. The
result is one of six statuses. Only **Verified** and **Paraphrase review** are treated as acceptable;
the others flag a problem to look at.

| Status | Meaning |
|---|---|
| **Verified** | Quotation found verbatim in the source, contains the value and (for parameters) links it to the parameter. |
| **Paraphrase review** | Quotation found in the source; the value is the model's summary of it (method descriptions only). Review the wording. |
| **Association unclear** | The quotation contains the value but does not clearly link it to this parameter (e.g. bound to another symbol, wrong unit, or an inequality). |
| **Value not in quote** | The quotation exists in the source but does not contain the value — the value may be invented or misattributed. |
| **Quote not found** | The quotation does not occur verbatim in the extracted document text. |
| **No evidence** | The model returned a value with no supporting quotation. |

The **Validation Centre** summarises these into four groups, computed by the engine and not editable:

![Validation Centre](docs/img/06-validation-centre.jpg)

- **Verified** — the status above.
- **Uncertain** — *Paraphrase review* + *Association unclear*.
- **Unsupported** — *Value not in quote* + *Quote not found*.
- **Missing evidence** — *No evidence*.

Colour is always paired with an icon and text, so the status is never conveyed by colour alone.

---

## 15. Validation and missing values

The **Validation Centre** shows, for each value, the engine's automated status on one side and the
reviewer's decision on the other. A human decision **never changes** the automated status — the two
are kept separate.

- **Missing values** are not invented. When the model has no value for a field, SciMetaX stores a
  null/empty placeholder, and the field appears as **Missing** in the mapping and exports.
- Use the filters (for example *uncertain*, *accepted*, *edited*, *rejected*) to focus your review.

---

## 16. Schema Mapping and target schemas

![Schema Mapping](docs/img/07-schema-mapping.jpg)

The **Schema Mapping** page maps extracted values onto a prototype target schema.

- The engine proposes a mapping automatically, using **exact synonyms and unit rules**.
- A reviewer can **assign** a value to a target field manually, **exclude** it, or **reset** to the
  automatic proposal.
- Values are **copied unchanged and never converted**; **no mapping confidence is computed**.
- Unmapped values are kept visible, each with a reason (for example *excluded by reviewer* or
  *unit-incompatible*). Missing target fields are listed too.

The target schemas are prototypes, named `prototype-materials-metadata` (experimental profile) and
`prototype-theory-materials-metadata` (theoretical profile). As the page states, these are
**prototype schemas defined for this demonstrator — not an official NFDI-MatWerk or other community
schema**, and no compatibility with any official schema is claimed.

Tabs on the page let you see the **Mapping board**, **Unmapped & missing** values, a **Target JSON
preview**, and the **Schema rules**.

---

## 17. Reviewing and editing extracted metadata

You review values in the **Metadata Workspace** (open a value's evidence drawer) or the **Validation
Centre**. For each value you can:

- **Accept** it (keyboard: `A`),
- **Reject** it (keyboard: `R`),
- **Edit** it (keyboard: `E`) and then **Save correction** — an edited value must not be empty.

Your decision is written **beside** the extracted value, never over it: the original model value and
its automated status are always preserved. Reviewer decisions are included in the exports as separate
information.

In Demo Mode, use **Reset demo decisions** to clear everything you changed.

---

## 18. Exporting results (JSON, CSV, PDF, Markdown)

![Reports & Exports](docs/img/08-reports-exports.jpg)

Open **Reports & Exports** and choose a completed extraction. Every file is generated by the backend
at the moment you download it, directly from the stored extraction. Values and units are exported
exactly as extracted; only values with evidence status **Verified** are marked as verified; reviewer
decisions are written beside, never over, the extracted values.

| Format | Contents |
|---|---|
| **Complete JSON** | Everything, machine-readable. |
| **CSV** | One row per value, plus missing fields. |
| **PDF evidence report** | Human-readable report with quotations verbatim. |
| **Markdown report** | The same report as text. |

What each format includes:

| Content | JSON | CSV | PDF | MD |
|---|---|---|---|---|
| Extracted values and units (exactly as extracted) | yes | yes | yes | yes |
| Source quotation and page | yes | yes | yes | yes |
| Automated verification status and page check | yes | yes | yes | yes |
| Human review decisions (beside the extracted value) | yes | yes | yes | yes |
| Schema mapping in effect (automatic or manual) | yes | yes | yes | yes |
| Unmapped values with reasons; missing fields | yes | yes | yes | yes |
| Automatic mapping proposal kept separately | yes | — | — | — |
| Target-schema document | yes | — | — | — |
| Original model output, unchanged | yes | — | — | — |

You can also **Preview** the JSON and Markdown before downloading.

---

## 19. Stopping, restarting, updating and uninstalling

### Stopping

- **Windows:** double-click `stop.bat` (or `.\stop.ps1`) — **macOS / Linux:** `./stop.sh`
  Stops the application; your uploaded documents and results are **kept**.

### Restarting

Run the start script again (section 7). Your data is preserved between restarts.

### Updating

Replace the package folder with the newer one and run the start script again. Your stored data lives
in a Docker volume and is kept across updates (unless you stopped with `--clean`).

### Uninstalling / starting over

- Stop and **delete all stored data and any downloaded model**:
  - **Windows:** `stop.bat --clean` (or `.\stop.ps1 -Clean`)
  - **macOS / Linux:** `./stop.sh --clean`

  This cannot be undone.
- To remove the application images as well, delete them in Docker. The Apple Silicon package uses the
  tag `1.0.0`; the Windows/Intel package uses `1.0.0-amd64`. For example:
  `docker image rm scimetax-backend:1.0.0 scimetax-frontend:1.0.0` (Apple Silicon) or
  `docker image rm scimetax-backend:1.0.0-amd64 scimetax-frontend:1.0.0-amd64` (Windows/Intel).

---

## 20. Troubleshooting

| Problem | What to do |
|---|---|
| **"Docker is not installed"** | Install Docker Desktop (Windows/macOS) or Docker Engine (Linux) from https://docs.docker.com/get-docker/, start it, then run the start script again. SciMetaX does not run without Docker. |
| **"Docker is not running"** | Start Docker Desktop (Windows/macOS) or the Docker service (Linux: `sudo systemctl start docker`) and wait until it reports running. On Linux, a permission error means you should add yourself to the `docker` group (`sudo usermod -aG docker $USER`) and log out and back in. |
| **Windows warns about the start script, or it is blocked** | Use `start.bat` and, if SmartScreen warns, choose *More info → Run anyway*. If you use PowerShell (`.\start.ps1`) and it is blocked, run once in the same window: `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`, then start again. |
| **The page does not open / "connection refused"** | Wait a few seconds after the start script finishes (the first start is slowest). Check `docker compose ps` — both `backend` and `frontend` should be "Up" (backend "healthy"). Confirm you opened the port the script printed. |
| **The port is already in use** | Edit `SMS_PORT` in `.env` (for example `3001`) and start again. |
| **Checksums do not match** | Re-download the package; a mismatch means a corrupted or incomplete download. Compare the ZIP's SHA-256 against the Releases page, or run `shasum -a 256 -c SHA256SUMS.txt` inside `images/`. |
| **Demo works, but my extraction fails / "Ollama unreachable"** | Live Extraction needs Ollama with `qwen2.5:3b`. Confirm `ollama list` shows the model and `.env` uses the `host.docker.internal` line; or start with `--with-ollama` for the in-container model. Check `http://127.0.0.1:<port>/api/health` for `ollama_reachable` and `default_model_installed`. |
| **Extraction is very slow** | A 3B model on the CPU is slow, especially the in-container Ollama. Ollama installed directly (Option A) is faster. Only the first 18,000 characters are sent. |
| **A PDF produces little or nothing** | The engine reads the PDF text layer and has no OCR. Scanned PDFs without text cannot be processed — use a text-based PDF or TXT. |
| **Viewing logs** | `docker compose logs backend` or `docker compose logs frontend` (add `-f` to follow). |
| **Completely clean slate** | `docker compose --profile ollama down -v`, then start again. This removes the containers and stored data (not the application images). |

---

## 21. Privacy and data handling

- SciMetaX runs **entirely on your computer**. Documents are **not** sent to any external service.
- The backend API is reachable only by the frontend container; the frontend is bound to `127.0.0.1`
  and is not exposed to the network.
- Your uploaded documents, extraction results, and review and mapping decisions are stored in a local
  Docker volume named `scimetax_sms-data`.
- Stopping with `--clean` / `-Clean` deletes that stored data and any model downloaded into the
  container.
- The browser stores only small preferences (theme, reduced motion) locally.

---

## 22. Limitations

- **Research prototype.** Not production software; no benchmarked accuracy; not an official KIT or
  NFDI-MatWerk product or integration.
- **Text-based PDFs and TXT only; no OCR.** Scanned documents without a text layer cannot be read.
- **18,000-character limit.** Only the start of a long document is sent to the model.
- **Small local model.** `qwen2.5:3b` makes mistakes and flags many values as uncertain — always
  check the evidence status. CPU extraction is slow.
- **Prototype target schema.** The mapping targets illustrative schemas, not an official one; values
  are copied unchanged and never unit-converted, and no mapping confidence is computed.
- **Single local user.** No accounts or multi-user features.
- **amd64 unverified on physical hardware** (see section 3).

---

## 23. Licensing notices

- SciMetaX 1.0.0 ships **no AGPL or GPL components**. The bundled third-party libraries are
  permissively licensed (MIT / BSD / Apache-2.0 / MPL-2.0 / PSF / HPND). See **LICENSES.md** for the
  full inventory.
- The application itself is distributed as **compiled, closed-source** Docker images; no application
  source code is included in this package.
- The **Qwen2.5** model weights (downloaded separately by you for Live Extraction) carry their own
  community licence — review it before any non-personal use.

---

*SciMetaX — Scientific Metadata Extraction & Mapping · version 1.0.0. Independently developed
research prototype. Not an official KIT or NFDI-MatWerk product.*
