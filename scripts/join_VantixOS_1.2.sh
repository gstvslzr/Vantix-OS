#!/usr/bin/env bash
# Vantix OS 1.2 - rebuild the ISO from its parts and verify it. Run from this folder.
set -euo pipefail
cd "$(dirname "$0")"
ISO=VantixOS_1.2_amd64.iso
echo "Checking parts..."
grep '\.part' SHA256SUMS.txt | sha256sum -c --quiet
echo "Joining..."
cat ${ISO}.part??? > "$ISO"
grep " ${ISO}\$" SHA256SUMS.txt | sha256sum -c
echo "OK: $ISO is ready. Write it to a USB stick with MyBootDeck, or:"
echo "  lsblk   # find the USB device, e.g. /dev/sdX (whole disk, not a partition)"
echo "  sudo dd if=$ISO of=/dev/sdX bs=4M status=progress conv=fsync"
