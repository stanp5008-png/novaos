#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
chmod +x config/includes.chroot/usr/local/bin/novainfo
lb config --mode debian --distribution trixie --architectures amd64 --binary-images iso-hybrid --archive-areas 'main contrib non-free-firmware' --debian-installer live --bootappend-live 'boot=live components username=nova hostname=nova-os locales=fr_FR.UTF-8 keyboard-layouts=fr' --iso-application 'NOVA OS' --iso-volume 'NOVA_OS_1_0'
lb build
