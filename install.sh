#!/bin/sh
# Kitap Kurdu'yu kurar: Arch Linux (omalauncher içindeki dahil) için.
set -e
cd "$(dirname "$0")"
pacman -S --needed --noconfirm python-gobject gtk4 poppler-glib python-cairo python-pillow
install -Dm755 kitap-kurdu /usr/local/bin/kitap-kurdu
install -Dm644 kitap-kurdu.desktop /usr/share/applications/kitap-kurdu.desktop
install -Dm644 kitap-kurdu.svg /usr/share/icons/hicolor/scalable/apps/kitap-kurdu.svg
install -Dm644 kitap-kurdu.png /usr/share/icons/hicolor/256x256/apps/kitap-kurdu.png
gtk-update-icon-cache -q /usr/share/icons/hicolor 2>/dev/null || true
echo "Kitap Kurdu kuruldu: uygulama çekmecesinden ya da 'kitap-kurdu kitap.pdf' ile açın."
