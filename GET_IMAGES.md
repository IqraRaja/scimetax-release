# Images and packages (for maintainers)

End users do **not** need this file. They download one ready-to-run package and run the start script;
the application images are already inside it. See **README.md** and **QUICK_START.md**.

This source-free repository tracks only the scripts, `docker-compose.yml` and documentation. The
large application image `.tar` files are **not** committed to git (see `.gitignore`). They are
delivered to users in two ways, both produced from the same build:

## The two download packages (what users get)

Each package is a self-contained ZIP that includes its two images, the compose file, the start/stop
scripts and the documentation:

| Package | Contains images (in `images/`) | `SMS_VERSION` in `.env.example` |
|---|---|---|
| `SciMetaX-1.0.0-AppleSilicon.zip` | `backend-1.0.0-arm64.tar`, `frontend-1.0.0-arm64.tar` | `1.0.0` |
| `SciMetaX-1.0.0-Windows-Intel.zip` | `backend-1.0.0-amd64.tar`, `frontend-1.0.0-amd64.tar` | `1.0.0-amd64` |

The arm64 images are tagged `scimetax-*:1.0.0`; the amd64 images are tagged `scimetax-*:1.0.0-amd64`.
Each package's `.env.example` sets `SMS_VERSION` so the identical `docker-compose.yml` resolves to the
images that ship in that package. The start script loads whatever `.tar` files are in `images/`, so
users never select an architecture or an image file.

Every package ships an `images/SHA256SUMS.txt` for its two tars, and each ZIP has its own SHA-256
published alongside it on the Releases page.

## Rebuilding the packages

Run `build-packages.sh` (kept with the build tooling, not in this repo). It stages this repository's
tracked files, drops the two tars and a per-package `.env.example` into each staging folder, and
produces the two ZIPs plus a `SHA256SUMS.txt` for them.

## Alternative — private container registry (optional)

If the images are ever published to a private registry (e.g. GitHub Container Registry), edit the
`image:` lines in `docker-compose.yml` to the registry names and `docker login` before starting;
Docker then pulls the right architecture automatically. The packaged `.tar` workflow above needs no
registry and no login.
