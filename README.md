# Vantix OS

An AI-first Linux desktop distribution. Vantix OS boots into the **Vantix shell**, a sleek, animated desktop with a built-in assistant, model manager, app launcher and guided setup, running on a standard Ubuntu 24.04 LTS base.

> **Status:** early release (1.2). Live USB and installer work; expect rough edges. See [Known issues](#known-issues).

## Download

ISOs are published on the [Releases](https://github.com/gstvslzr/Vantix-OS/releases) page, not in the git tree (each is ~1.6 GB, over GitHub's 100 MB file limit).

| Version | File | SHA-256 |
|---|---|---|
| **1.2** (latest) | `VantixOS_1.2_amd64.iso` | `10f34f72810b415c4b69bafdb338557b904f7692b88fd2cc584485e5648d69f4` |
| 1.1 | `VantixOS_1.1_amd64.iso` | `d813b2ea2fc36b4c82cf0536a23f37f62ce4e7a52126de7d1bc421c9a0c50084` |

Always verify the checksum before writing the ISO. Full steps: [docs/INSTALL.md](docs/INSTALL.md).

## Highlights

- **Vantix shell** – single-file HTML5 desktop hosted natively by a GTK3/WebKit2 host (`vantix-shell`), with animated transitions and a dark electric-blue theme.
- **Local AI** – Assistant and Model Manager talk to a local [Ollama](https://ollama.com) server on `localhost:11434`. Ollama is an opt-in install.
- **Full edition** – every app and Studio tool is included. No license keys, no paywalled features.
- **Setup wizards** (1.2) – first-boot setup plus wizards for apps, AI, look, privacy, network, devices and account.
- **Native app launch** (1.2) – click an app to launch it; right-click for its info card. Installs go through an allowlisted script in a visible terminal.
- **Taskbar stays visible** (1.2) – maximized windows no longer cover the top bar and dock.
- **Privacy by default** – the shell makes no external requests and sends no telemetry. Anything that uses the network is labelled `NETWORK` in Privacy Center and is off until you enable it.
- **Installer** – Calamares 3.3.5, with Plymouth boot splash and themed GRUB.

## Under the hood

| Layer | Component |
|---|---|
| Base | Ubuntu 24.04 LTS (noble), amd64 |
| Live system | casper |
| Session | XFCE + LightDM, with the Vantix shell as the desktop |
| Shell host | `vantix-shell` (GTK3 + WebKit2GTK), JS bridge `window.webkit.messageHandlers.vantix` with a command whitelist |
| Installer | Calamares 3.3.5 |
| Boot | GRUB (unsigned) + Plymouth theme |

## Repository layout

```
shell/VantixOS_Shell_v1.5.html   current desktop shell (ships in ISO 1.2)
shell/archive/                   earlier shell versions 1.0 – 1.4
scripts/join_VantixOS_<ver>.sh   rebuild an ISO from split parts and verify it
checksums/SHA256SUMS-<ver>.txt   SHA-256 for each ISO and each split part
docs/INSTALL.md                  download, verify, write to USB, boot, install
docs/releases/                   release notes per version
scripts/publish_release.sh       maintainer: publish an ISO release with gh
CHANGELOG.md                     release history
```

To preview the shell without installing, open `shell/VantixOS_Shell_v1.5.html` in a Chromium-based browser or Firefox. Native launching only works inside the ISO's `vantix-shell` host.

## Known issues

- **Secure Boot must be disabled.** The bootloader is not signed.
- The installer screens still show version **1.0**.
- Firefox and Ollama are installed on demand and need a network connection.

## License

All rights reserved. No license is granted to copy, modify or redistribute this software. Third-party components in the ISO (Ubuntu packages, Calamares, XFCE and others) remain under their own licenses.
