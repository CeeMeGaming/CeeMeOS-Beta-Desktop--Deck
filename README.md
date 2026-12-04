# CeeMeOS

A custom image based on [Bazzite](https://bazzite.gg) (GNOME). Two variants:

- `ceemeos`: desktop
- `ceemeos-deck`: Steam Deck

Unofficial. Not affiliated with Bazzite, Universal Blue, Fedora, or Valve.
Built on Bazzite and the [Universal Blue image template](https://github.com/ublue-os/image-template).
Provided as-is. If something breaks, run `rpm-ostree rollback` and reboot.

## Install (from an existing Bazzite system)

Desktop:

```bash
rpm-ostree rebase ostree-unverified-registry:ghcr.io/ceemegaming/ceemeos:latest
systemctl reboot
rpm-ostree rebase ostree-image-signed:docker://ghcr.io/ceemegaming/ceemeos:latest
systemctl reboot
```

Steam Deck: use the same commands with `ceemeos-deck` instead of `ceemeos`.

## Verify signatures

```bash
cosign verify --key cosign.pub ghcr.io/ceemegaming/ceemeos
cosign verify --key cosign.pub ghcr.io/ceemegaming/ceemeos-deck
```

## Status

CeeMeOS is in beta.

- Desktop: built for AMD graphics. Being tested on a Dell OptiPlex 5050 (Intel Core i7-7700). Everything else is untested.
- Steam Deck: LCD is the target. OLED is untested.

Feedback, and reports of hardware that works or doesn't, are welcome. Contact: add your Discord or open a GitHub issue.
