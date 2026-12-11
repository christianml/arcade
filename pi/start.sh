#!/bin/bash
# Starts the arcade: grabs the newest games, starts the local server,
# and opens the menu full screen. Runs automatically when the Pi boots.
DIR="$(cd "$(dirname "$0")/.." && pwd)"
PORT=8777

# 1. Get the newest games (waits up to ~30s for Wi-Fi; skips if offline)
for i in $(seq 1 15); do
  if timeout 20 git -C "$DIR" pull --ff-only -q; then break; fi
  sleep 2
done

# 2. Start the local web server
pkill -f "pi/server.py" 2>/dev/null
python3 "$DIR/pi/server.py" "$DIR" "$PORT" &
sleep 1

# 3. Open the menu full screen (kiosk mode)
BROWSER="$(command -v chromium || command -v chromium-browser)"
exec "$BROWSER" \
  --kiosk --noerrdialogs --disable-infobars --no-first-run \
  --disable-session-crashed-bubble --disable-features=Translate \
  --password-store=basic --check-for-update-interval=31536000 \
  --autoplay-policy=no-user-gesture-required \
  --user-data-dir="$HOME/.arcade-browser" \
  "http://127.0.0.1:$PORT/"
