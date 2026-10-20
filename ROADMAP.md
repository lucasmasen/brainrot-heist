# Roadmap

The overnight loop takes the **first unchecked item** each round. Lucas can reorder, add or delete items at any time.
Mark items `[x]` when done (with the commit hash), or `[!]` with a reason if blocked.

- [x] **Bot bases.** (573c9c8) Fill empty bases with computer-owned "rival" bases (fun names like "Bot Bruno"). They hold a few brainrots that match the player's progress, and you can steal from them. Bots lock their base now and then, and their brainrots come back over time. Keep a real player's claim working: a joining player takes a bot's base. This also makes stealing testable solo. Done when a solo playtest steals a brainrot from a bot base and it lands on your pad.
- [ ] **Sound effects.** Buy, sell, collect cash, steal start, steal success, caught, lock on, rare spawn alert. Use only sounds built into Roblox (`rbxasset://sounds/...`, check each one loads with no errors). Play sounds on the client through the Notify event or a new server→client event. Keep volumes gentle.
- [ ] **Rebirth.** A rebirth pad in each base. It costs a growing amount of cash (start $1M) and resets cash and brainrots, giving a permanent ×1.5 income multiplier per rebirth (shown in the HUD and leaderstats). Save it. Old saves without the field must still load.
- [ ] **Brainrot Index.** A HUD button that opens a collection book: every brainrot as a card (name, rarity color, income), with "???" for ones you've never owned. Save which ones you've discovered. Finishing a rarity gives a one-time cash bonus.
- [ ] **More brainrots.** At least 10 new original ones (no real meme names, nothing copyrighted), spread across rarities, plus at least two new body shapes or toppers in BrainrotModel (for example wedge ears, a tail, a cape, a party hat).
- [ ] **Juice.** Brainrots bob and wiggle on pads (client-side only), confetti and a camera pop when you buy something Legendary or better, scrolling arrows on the conveyor, and a glow on the collect pad when the vault is over $1K.
- [ ] **Leaderboard board.** A big in-world board next to the spawn showing the top players in the server by income per second. Update it every 5 seconds.
- [ ] **Base upgrades.** A button in the base that buys more pads (10 → 15 → 20) by adding a second floor reached by a ramp or stairs. The price scales. Save it.
- [ ] **Brainrot Rain event.** Every 10 minutes a 30-second event where the conveyor runs twice as fast with better odds. A server-wide banner counts down to it.
- [ ] **New-player tutorial.** For players with no brainrots and under $100: a floating arrow and short tips (go to the conveyor, buy one, collect your cash). It goes away once they've collected cash.
- [ ] **Phone and tablet polish.** Make the HUD readable on a phone-size screen (use scale and UIScale), add a big tap button for collecting cash when you're near the pad, and check that prompts are easy to tap.
- [ ] **Offline earnings.** When you come back, you get 50% of your income for the time you were away (max 8 hours), shown in a welcome-back popup. Save the logout timestamp.
- [ ] **Bug hunt.** Re-read every file for edge cases: a player leaving mid-steal, a full base, plots running out, someone touching a laser while dead, and spamming prompts. Fix what you find and add notes to CLAUDE.md.
