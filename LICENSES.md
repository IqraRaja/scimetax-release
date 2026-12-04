# Third-party components and licences

This package bundles open-source components. They keep their own licences, listed below. The
Scientific Metadata Studio application code itself is not open-source and is not included as source.

## Important: PyMuPDF (AGPL-3.0)

The backend uses **PyMuPDF**, which is licensed under the **GNU AGPL v3.0** (or a paid Artifex
commercial licence). The AGPL is a strong copyleft licence. Distributing an application that
includes PyMuPDF to other people has obligations — in particular, recipients may be entitled to the
corresponding source code of the application, even though the rest of this package is closed-source.

**This affects your plan to distribute a closed-source package.** Before sharing this package
outside your own use, resolve this with one of:

- obtain a **commercial PyMuPDF licence** from Artifex (removes the AGPL obligation); or
- replace PyMuPDF with a permissively licensed PDF library (a code change); or
- accept the AGPL terms and make the corresponding source available to recipients (which conflicts
  with keeping the code closed).

This file is a plain-language summary, not legal advice. Confirm the obligations for your situation,
ideally with KIT's legal or technology-transfer office.

## Main bundled components

| Component | Licence |
|---|---|
| PyMuPDF | AGPL-3.0 or Artifex commercial (see above) |
| FastAPI | MIT |
| Starlette | BSD-3-Clause |
| Pydantic / pydantic-core | MIT |
| Uvicorn | BSD-3-Clause |
| requests | Apache-2.0 |
| python-multipart | Apache-2.0 |
| Next.js | MIT |
| React / React-DOM | MIT |
| Other npm packages (see the frontend image) | MIT / BSD / Apache-2.0 |
| Ollama (only if you run the optional Ollama container) | MIT |
| Qwen2.5 model weights (downloaded separately by you) | Qwen research/community licence — review before any non-personal use |

The exact pinned versions are recorded in the build. If you need a full generated licence inventory
for distribution, it can be produced from the pinned dependency lists.
