#!/bin/bash
# Grab the newest games right now (the arcade also does this every boot).
DIR="$(cd "$(dirname "$0")/.." && pwd)"
git -C "$DIR" pull --ff-only && echo "Up to date. Restart the arcade or reboot to see new games."
