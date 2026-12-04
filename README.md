# CeeMeOS
A custom image based on Bazzite (GNOME). Two variants: `ceemeos` (desktop) and `ceemeos-deck` (Steam Deck).

Unofficial. Not affiliated with Bazzite, Universal Blue, Fedora, or Valve.
Built on [Bazzite](https://bazzite.gg) and the [Universal Blue image template](https://github.com/ublue-os/image-template).
Provided as-is. If something breaks, run `rpm-ostree rollback` and reboot.

## Install (from an existing Bazzite system)
rpm-ostree rebase ostree-unverified-registry:ghcr.io/CeeMeGaming/ceemeos:latest
systemctl reboot
rpm-ostree rebase ostree-image-signed:docker://ghcr.io/CeeMeGaming/ceemeos:latest
systemctl reboot
(Use `ceemeos-deck` on a Steam Deck.)

## Verify signatures
cosign verify --key cosign.pub ghcr.io/CeeMeGaming/CeeMeOS-Beta-Desktop--Deck
## Support
Fully supports all versions of the Steam Deck (LCD and OLED, OLED is in a very Beta state i don't own one)
Fully supports the Intel Core I7-7700 7th gen release of the Dell Optiplex 5050. Every thing else is in beta or unsupported currently.   
Pls DM me on Discord to give me your feedback or specs that are working on CeeMeOS.
