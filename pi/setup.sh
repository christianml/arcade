#!/bin/bash
# ONE-TIME SETUP. Makes the Pi boot straight into the arcade.
set -e
DIR="$(cd "$(dirname "$0")/.." && pwd)"
chmod +x "$DIR"/pi/*.sh

echo "Checking the browser is installed..."
if ! command -v chromium >/dev/null && ! command -v chromium-browser >/dev/null; then
  sudo apt-get update && sudo apt-get install -y chromium
fi

echo "Setting the arcade to start when the Pi boots..."
mkdir -p "$HOME/.config/autostart"
cat > "$HOME/.config/autostart/arcade.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Arcade
Exec=$DIR/pi/start.sh
X-GNOME-Autostart-enabled=true
DESK

echo "Adding the ARCADE icon to the desktop..."
bash "$DIR/pi/shortcuts.sh"

echo "Keeping the screen from going to sleep..."
sudo raspi-config nonint do_blanking 1 || true

echo ""
echo "Done! Reboot to start the arcade:   sudo reboot"
echo "To leave the arcade, press Q in the menu."
