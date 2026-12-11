#!/bin/bash
# Puts an ARCADE icon on the desktop and in the app menu (Games).
DIR="$(cd "$(dirname "$0")/.." && pwd)"
ENTRY="[Desktop Entry]
Type=Application
Name=ARCADE
Comment=Start the arcade
Exec=bash $DIR/pi/start.sh
Icon=$DIR/pi/icon.png
Terminal=false
Categories=Game;"

mkdir -p "$HOME/Desktop" "$HOME/.local/share/applications"
printf '%s\n' "$ENTRY" > "$HOME/Desktop/arcade.desktop"
printf '%s\n' "$ENTRY" > "$HOME/.local/share/applications/arcade.desktop"
chmod +x "$HOME/Desktop/arcade.desktop"

# Let a double-click run the icon without a "Execute?" pop-up
CONF="$HOME/.config/libfm/libfm.conf"
mkdir -p "$(dirname "$CONF")"
if [ ! -f "$CONF" ]; then printf '[config]\nquick_exec=1\n' > "$CONF"
elif grep -q '^quick_exec=' "$CONF"; then sed -i 's/^quick_exec=.*/quick_exec=1/' "$CONF"
else sed -i '/^\[config\]/a quick_exec=1' "$CONF" || printf '[config]\nquick_exec=1\n' >> "$CONF"
fi
