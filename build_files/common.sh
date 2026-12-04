#!/bin/bash
set -euo pipefail

sed -i \
  -e 's/^NAME=.*/NAME="CeeMeOS"/' \
  -e 's/^PRETTY_NAME=.*/PRETTY_NAME="CeeMeOS"/' \
  -e 's/^ID=.*/ID=ceemeos/' \
  -e 's|^HOME_URL=.*|HOME_URL="https://github.com/CeeMeGaming/CeeMeOS-Beta-Desktop--Deck"|' \
  /usr/lib/os-release

dnf5 install -y htop fastfetch
systemctl enable ceemeos-firstboot.service
dconf update
