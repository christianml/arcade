#!/bin/bash
# Starts the arcade: grabs the newest games, then launches.
# Runs when the Pi boots, and when you double-click the ARCADE icon.
DIR="$(cd "$(dirname "$0")/.." && pwd)"

# Already running? Don't open a second copy.
if pgrep -f "arcade-browser" >/dev/null; then exit 0; fi

# Get the newest games (waits up to ~30s for Wi-Fi; skips if offline)
for i in $(seq 1 15); do
  if timeout 20 git -C "$DIR" pull --ff-only -q; then break; fi
  sleep 2
done

# Hand off to the (freshly updated) launcher
exec bash "$DIR/pi/launch.sh"
