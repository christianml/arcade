#!/bin/bash
# Stops the Pi from booting into the arcade (run setup.sh again to turn it back on).
rm -f "$HOME/.config/autostart/arcade.desktop" && echo "Arcade will no longer start at boot."
