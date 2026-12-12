#!/bin/sh
# Kitap Kurdu'yu kaldırır; kitaplığa ve ayarlara dokunmaz.
rm -f /usr/local/bin/kitap-kurdu /usr/share/applications/kitap-kurdu.desktop \
      /usr/share/icons/hicolor/scalable/apps/kitap-kurdu.svg /usr/share/icons/hicolor/256x256/apps/kitap-kurdu.png
gtk-update-icon-cache -q /usr/share/icons/hicolor 2>/dev/null || true
echo "Kitap Kurdu kaldırıldı. Kitaplar ~/Kitap Kurdu Kitaplığı, ayarlar ~/.local/share/kitap-kurdu içinde duruyor."
