# Arcade — house rules for building games

This repo is Christian's Raspberry Pi 5 arcade cabinet. The Pi boots into
`index.html` (the menu), full screen in Chromium, served locally by
`pi/server.py`. It pulls this repo on every boot, so **whatever is pushed to
`main` shows up on the cabinet.** Christian is new to coding: explain things
plainly, and never leave the menu or a game broken on `main`.

## Making a new game

1. Copy `games/coin-dash/` to `games/<game-id>/` (lowercase, dashes).
2. One self-contained `index.html` per game. Extra assets (PNG sprites, sounds)
   go in the same folder. No CDNs or internet: the cabinet may be offline.
3. Load the kit with `<script src="../../shared/arcade.js"></script>`.
4. Add the game to `games.json` (`id`, `title`, `tagline`, `path`, `color`,
   optional `thumb` like `"thumb.png"`, a 16:9 image in the game folder).

## The kit (`shared/arcade.js`)

- `Arcade.screen(320, 180)` makes a crisp 16:9 pixel canvas (default size;
  other sizes are fine if the game needs it). Vertical 9:16 games (like
  FULLCHARGED at 180x320) are fine too: they show centered, arcade-style.
- `Arcade.loop(update, draw)`: update runs at a fixed 60/s, input is read for you.
- `Arcade.input.down/pressed/released(name)`, `axisX()`, `axisY()`.
  Names: `up down left right a b x y start coin`. **Use only these.**
- `Arcade.scores` (`list`, `best`, `isHigh`, `add`) and `Arcade.InitialsEntry`.
- `Arcade.text(ctx, str, x, y, {size, align, color, shadow})`: pixel font,
  sizes in multiples of 8.
- `Arcade.sound.tone/blip/coin/hit/jump` for chiptune sounds without files.
- Holding START for 1.5s returns to the menu. That is handled by the kit;
  don't use a long START hold for anything else.

## Rules every game follows

- **Controls:** 1 stick + A B X Y + START + COIN. No mouse, no touch, no
  typing. Every screen must be usable with only the stick and buttons.
- **Flow:** title/attract screen → play → game over → initials (if high
  score) → high score table → back to title. Title should cycle to the
  score table on its own after a few seconds (attract mode).
- **Performance:** must hold 60fps on a Pi 5. Prefer canvas 2D at low
  resolution; avoid huge per-frame allocations and heavy filters.
- **Content:** C4 Energy client games may use C4 branding as Christian
  directs. Don't add real people's likenesses unless he says the rights are
  cleared.

## Converting an existing game

Keep the original game's code and art; swap only the input, screen size,
score saving and the end-of-game flow. Example: `games/fullcharged/` was
converted from a phone game (touch → stick and buttons, initials + high
score table added, game loop driven by `Arcade.loop`).

## Working from several chats

Christian may build different games in different chats at the same time.
Each chat works only in its own `games/<game-id>/` folder, plus its own
entry in `games.json`. Don't change `shared/`, `index.html` or `pi/`
unless he asks for that specifically. Always `git pull --rebase` right
before pushing so you don't overwrite another chat's work.

## Before pushing

- Open the menu and the game in a headless browser: no console errors,
  menu tile appears, game starts with START, hold-START returns to menu.
- Keep `games.json` valid JSON.
- Commit with a plain-English message ("Add Double Colas game").
