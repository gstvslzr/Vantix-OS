# Installing Vantix OS

## Requirements

- 64-bit x86 PC (amd64)
- USB stick of 4 GB or larger (it will be erased)
- Formal minimum RAM/disk figures have not been measured yet. Local AI models need extra RAM; the Local AI wizard detects your hardware and recommends a model.

## 1. Download

From the [Releases](https://github.com/gstvslzr/Vantix-OS/releases) page, download either:

- **Option A:** the single file `VantixOS_1.2_amd64.iso` plus `SHA256SUMS-1.2.txt`, or
- **Option B:** all `VantixOS_1.2_amd64.iso.partNNN` files plus `SHA256SUMS-1.2.txt` and `join_VantixOS_1.2.sh`, if a single 1.6 GB download is a problem.

## 2. Verify

**Option A (single ISO), Linux:**

```bash
grep ' VantixOS_1.2_amd64.iso$' SHA256SUMS-1.2.txt | sha256sum -c
# expected: VantixOS_1.2_amd64.iso: OK
```

**Windows (PowerShell):**

```powershell
Get-FileHash .\VantixOS_1.2_amd64.iso -Algorithm SHA256
# compare with 10f34f72810b415c4b69bafdb338557b904f7692b88fd2cc584485e5648d69f4
```

**macOS:** `shasum -a 256 VantixOS_1.2_amd64.iso`

**Option B (parts):** put the parts, `SHA256SUMS-1.2.txt` (renamed to `SHA256SUMS.txt`) and the join script in one folder, then:

```bash
mv SHA256SUMS-1.2.txt SHA256SUMS.txt
bash join_VantixOS_1.2.sh
```

The script checks every part, joins them, and verifies the final ISO. Do not use the ISO if any check fails.

## 3. Write to USB

**Linux:**

```bash
lsblk                       # identify the USB disk, e.g. /dev/sdX (whole disk, not a partition)
sudo dd if=VantixOS_1.2_amd64.iso of=/dev/sdX bs=4M status=progress conv=fsync
```

`dd` overwrites the target without asking. Double-check the device name.

**Windows / macOS:** use a raw image writer such as balenaEtcher or Rufus (choose **DD image mode** in Rufus if asked).

## 4. Disable Secure Boot

The Vantix OS bootloader is **not signed**, so it will not boot with Secure Boot on.

1. Enter firmware setup (usually F2, Del, F10 or Esc at power-on).
2. Find **Secure Boot** (often under Boot or Security) and set it to **Disabled**.
3. Save and exit.

## 5. Boot and install

1. Boot from the USB stick (one-time boot menu is usually F12, F11, F8 or Esc).
2. The live desktop starts. Try it without changing your disk.
3. To install, launch the installer from the desktop and follow the Calamares steps. The installer screens currently say "1.0"; that is a known cosmetic issue.
4. On first boot after install, the Vantix setup wizard runs automatically.

## Optional: local AI

Open **Setup Wizards → Local AI** to pick a model and install Ollama (downloads from ollama.com, needs network). Ollama is bound to 127.0.0.1. The Assistant and Model Manager then talk to `http://localhost:11434`. Nothing leaves the machine unless you enable a feature marked `NETWORK` in Privacy Center.
