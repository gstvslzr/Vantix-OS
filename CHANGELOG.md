# Changelog

## ISO 1.2 — 2026-12-08 (shell v1.5, vantix-shell host v1.5)

- Taskbar and dock stay visible when a window is maximized (XFCE panel autohide off; xfwm4 margins keep native windows clear of the top bar and dock).
- Single click on an app launches it natively; right-click opens its info card.
- Opening a card or wizard shows the desktop first.
- Eight setup wizards: first-boot setup (runs automatically), apps, AI, look, privacy, network, devices, account.
- App installs run through an allowlisted install script in a visible terminal.
- SHA-256: `10f34f72810b415c4b69bafdb338557b904f7692b88fd2cc584485e5648d69f4`

## ISO 1.1 — 2026-12-08 (shell v1.4)

- First bootable ISO: Ubuntu 24.04 base, casper live system, XFCE + LightDM with the Vantix shell as the desktop.
- Calamares 3.3.5 installer, Plymouth and GRUB themes.
- Full edition: all apps included, no license gate.
- SHA-256: `d813b2ea2fc36b4c82cf0536a23f37f62ce4e7a52126de7d1bc421c9a0c50084`

## Shell history

| Shell | Change |
|---|---|
| v1.5 | Click to launch, right-click info card, setup wizards, taskbar kept visible on maximize |
| v1.4 | Full edition: "Premium" category renamed "Studio", license key card removed |
| v1.3 | Native bridge for the ISO: launches whitelisted apps through the `vantix-shell` host |
| v1.2 | Bundled app suite integrated; theme palette updated |
| v1.1 | Animated logo, electric-blue palette |
| v1.0 | First single-file HTML5 desktop shell |
