# Getting the application images

This repository holds the files to run Scientific Metadata Studio, but not the application images
themselves (they are large). Obtain them in one of two ways; the start scripts then run them.

## Option 1 — download the image files from the Release (no registry login)

1. Open this repository's **Releases** page on GitHub and download, from the latest release:
   - `backend-1.0.0-<arch>.tar`
   - `frontend-1.0.0-<arch>.tar`
   - `SHA256SUMS.txt`
   where `<arch>` is `arm64` for Apple Silicon Macs, or `amd64` for Windows, Linux and Intel Macs.
2. Put both `.tar` files and `SHA256SUMS.txt` in an `images/` folder next to `docker-compose.yml`.
3. (Optional) verify them: `cd images && shasum -a 256 -c SHA256SUMS.txt`
4. Start the application (the start script loads the images on first run). See INSTALLATION.md.

## Option 2 — pull from the private container registry (GitHub Packages)

If the images are published to GitHub Container Registry for this repository:

```bash
# one-time: log in with a GitHub token that has read:packages
echo <YOUR_TOKEN> | docker login ghcr.io -u <your-github-username> --password-stdin

# edit docker-compose.yml image lines to the ghcr.io names, or use the provided compose override,
# then start normally; Docker pulls the right architecture automatically.
```

Your administrator will tell you which option applies.
