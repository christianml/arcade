# ARCADE

Christian's Raspberry Pi arcade cabinet. Games are made with Claude, saved
here, and show up on the Pi automatically.

## How it works

```
You describe a game  →  Claude builds it  →  Claude saves it here (GitHub)
                                                     ↓
                     Pi boots  →  downloads new games  →  arcade menu
```

## What's in here

| Folder / file | What it is |
|---|---|
| `index.html` | The arcade menu the Pi boots into |
| `games.json` | The list of games shown in the menu |
| `games/` | One folder per game |
| `shared/arcade.js` | The kit every game uses: controls, high scores, pixel font, sounds |
| `tools/input-test.html` | Button test: check and set up your stick and buttons |
| `pi/` | Scripts that run the arcade on the Raspberry Pi |

## One-time Pi setup

Open **Terminal** on the Pi and run these one at a time:

```bash
git clone https://github.com/christianml/arcade.git ~/arcade
bash ~/arcade/pi/setup.sh
sudo reboot
```

The Pi now boots straight into the arcade.

## Everyday use

- **New games:** just reboot the Pi. It downloads the newest games on startup.
  Or, in Terminal: `bash ~/arcade/pi/update.sh`
- **Back to the menu from a game:** hold START for about 1.5 seconds, or press Q on a keyboard.
- **Leave the arcade (to use the Pi normally):** press Q in the menu (Alt+F4 also works).
- **Start the arcade again without rebooting:** double-click the ARCADE icon on the desktop
  (or in Terminal: `bash ~/arcade/pi/start.sh`)
- **Stop booting into the arcade:** `bash ~/arcade/pi/disable-autostart.sh`

## Controls

Until the arcade stick arrives, use a keyboard:

| Arcade | Keyboard |
|---|---|
| Stick | Arrow keys (or WASD) |
| A / B / X / Y | Z / X / C / V |
| START | Enter (or 1) |
| COIN | 5 |

When the stick and buttons arrive, open **BUTTON TEST** in the menu, hold
COIN for 2 seconds (or press M on a keyboard), and press each button when
asked. That saves your layout for every game.
