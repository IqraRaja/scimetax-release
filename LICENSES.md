# Third-party components and licences

This package bundles open-source components. They keep their own licences, summarised below. The
Scientific Metadata Studio application code itself is not open-source and is not included as source.

## Licensing status: resolved — no copyleft in the shipped product

Version 1.0.0 contains **no AGPL or GPL components**. The earlier AGPL dependency (PyMuPDF) has been
removed from the application and replaced with permissively licensed libraries:

- **pdfplumber** (MIT) — PDF text, word geometry and phrase search
- **pypdfium2** (BSD-3-Clause / Apache-2.0; bundles Google's PDFium, BSD-3-Clause) — page rendering
- **Pillow** (MIT-CMU / HPND) — PNG encoding of rendered pages
- **ReportLab** (BSD-3-Clause) — the PDF evidence report

PyMuPDF is no longer used by the application. It remains a **maintainer-only** development dependency
used solely to regenerate the synthetic demo PDFs (`demo/build_demo_documents.py`), which is not part
of this distribution.

## Backend runtime dependencies (all permissive)

Reviewed from the pinned build (`requirements.lock`):

| Licence | Packages |
|---|---|
| MIT / MIT-0 / MIT-CMU | pdfplumber, pdfminer.six, pydantic, pydantic-core, fastapi, anyio, h11, charset-normalizer, cffi, urllib3, typing-inspection, annotated-doc, annotated-types, click, Pillow |
| BSD-3-Clause | starlette, uvicorn, reportlab, idna, pycparser |
| Apache-2.0 | requests, python-multipart, opentelemetry-api |
| BSD-3-Clause / Apache-2.0 | pypdfium2 (and PDFium) |
| Apache-2.0 OR BSD-3-Clause | cryptography |
| MPL-2.0 | certifi |
| PSF-2.0 | typing_extensions |

MPL-2.0 (certifi) is a weak, file-level copyleft that applies only if you modify certifi's own
files; it imposes nothing on this application.

## Frontend dependencies

The shipped frontend is the Next.js standalone build. A scan of the installed npm packages found
only permissive licences (MIT, ISC, Apache-2.0, BSD, BlueOak-1.0.0, MPL-2.0, 0BSD, CC0/CC-BY). The
one LGPL-3.0 component (`sharp`/libvips) is a build-time image optimiser that is **excluded** from
the build and is not shipped.

## Other components

| Component | Licence |
|---|---|
| Ollama (only if you run the optional Ollama container) | MIT |
| Qwen2.5 model weights (downloaded separately by you) | Qwen research/community licence — review before any non-personal use |

This file is a plain-language summary, not legal advice. The pinned versions are recorded in the
build; a full generated licence inventory can be produced from the pinned dependency lists on request.
