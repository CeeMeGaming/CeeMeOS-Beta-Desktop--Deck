# CeeMeOS
A custom image based on Bazzite (GNOME). Two variants: `ceemeos` (desktop) and `ceemeos-deck` (Steam Deck).

Unofficial. Not affiliated with Bazzite, Universal Blue, Fedora, or Valve.
Built on [Bazzite](https://bazzite.gg) and the [Universal Blue image template](https://github.com/ublue-os/image-template).
Provided as-is. If something breaks, run `rpm-ostree rollback` and reboot.

## Install (from an existing Bazzite system)
rpm-ostree rebase ostree-unverified-registry:ghcr.io/YOUR-USERNAME/ceemeos:latest
systemctl reboot
rpm-ostree rebase ostree-image-signed:docker://ghcr.io/YOUR-USERNAME/ceemeos:latest
systemctl reboot
(Use `ceemeos-deck` on a Steam Deck.)

## Verify signatures
cosign verify --key cosign.pub ghcr.io/YOUR-USERNAME/ceemeos
