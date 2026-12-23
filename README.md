# Jellyfin Media Player 1.10.2 (patched)

Patched for **Jellyfin 12.4** support and **login persistence** (no more logout on restart).

## Changes vs upstream 1.10.1

- `download_webclient.sh` — fixed version detection for Jellyfin 12.x (`x.y` versions)
- `src/ui/webview.qml` — persistent WebEngine profile (cookies + localStorage)
- Version bumped to 1.10.2
- GitHub Actions workflow for Windows x64 builds

## Build (Windows)

Use **Actions** → **Build Windows** → **Run workflow**, or push to `main`.

Artifact: `JellyfinMediaPlayer-windows-x64`
