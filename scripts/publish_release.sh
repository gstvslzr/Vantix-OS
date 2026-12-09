#!/usr/bin/env bash
# Vantix OS - publish a GitHub Release with the ISO as an asset.
# Runs on YOUR machine with the GitHub CLI (gh) already signed in (gh auth login).
# No tokens are stored here.
# Usage: scripts/publish_release.sh 1.2 /path/to/folder/with/iso_parts
set -euo pipefail
VER="${1:?version, e.g. 1.2}"; SRC="${2:?folder holding the .partNNN files, SHA256SUMS.txt and join script}"
REPO="gstvslzr/Vantix-OS"; HERE="$(cd "$(dirname "$0")/.." && pwd)"
ISO="VantixOS_${VER}_amd64.iso"
command -v gh >/dev/null || { echo "gh (GitHub CLI) not installed: sudo apt install gh"; exit 1; }
if [ ! -f "$SRC/$ISO" ]; then bash "$SRC/join_VantixOS_${VER}.sh"; fi      # joins and verifies
( cd "$SRC" && grep " ${ISO}\$" SHA256SUMS.txt | sha256sum -c )                 # verify again before upload
cp "$SRC/SHA256SUMS.txt" "/tmp/SHA256SUMS-${VER}.txt"
gh release create "v${VER}" --repo "$REPO" --target main --title "Vantix OS ${VER}" \
  --notes-file "$HERE/docs/releases/v${VER}.md" \
  "$SRC/$ISO" "/tmp/SHA256SUMS-${VER}.txt" "$SRC/join_VantixOS_${VER}.sh"
echo "Published: https://github.com/${REPO}/releases/tag/v${VER}"
