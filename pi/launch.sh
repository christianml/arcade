#!/bin/bash
# Opens the arcade full screen. (start.sh runs this after updating.)
DIR="$(cd "$(dirname "$0")/.." && pwd)"
PORT=8777

bash "$DIR/pi/shortcuts.sh" >/dev/null 2>&1

# Start the local web server
pkill -f "pi/server.py" 2>/dev/null
python3 "$DIR/pi/server.py" "$DIR" "$PORT" &
sleep 1

# Open the menu full screen (kiosk mode)
BROWSER="$(command -v chromium || command -v chromium-browser)"
exec "$BROWSER" \
  --kiosk --noerrdialogs --disable-infobars --no-first-run \
  --disable-session-crashed-bubble --disable-features=Translate \
  --password-store=basic --check-for-update-interval=31536000 \
  --autoplay-policy=no-user-gesture-required \
  --user-data-dir="$HOME/.arcade-browser" \
  "http://127.0.0.1:$PORT/"
