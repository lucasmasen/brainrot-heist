# Night log

Newest entries at the bottom. The loop adds a "Good morning" summary at the top when it finishes.

## 2026-10-19: setup
- Git repo created (`1608a93`, initial playable version).
- Solo Studio playtest before the loop: buying, income, collecting, locking and selling work. Stealing hadn't been tested yet, because it needs a second player (the "Bot bases" roadmap item fixes that).

## 23:30 — Bot bases (573c9c8)
- 3 bot bases (Bot Bruno, Gigi, Pippo…) fill empty plots with 4–6 brainrots, scaled to the best player's income. They restock every 40s, lock themselves about 15% of the time, and give up their base when a real player joins.
- **Tested in Studio:** stole Toastino Toastarino from Bot Pippo. It rode on my head at walk speed 10, landed on my pad when I got home, and my income went to +$1/s. That means **stealing now works end to end**. No script errors.
- Not tested: a real player bumping a bot off its base (needs 2 players). The code path is simple (`Plots.claim`).
