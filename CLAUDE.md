# Brainrot Heist — notes for Claude

Roblox game in Luau, synced into Studio with Rojo (`default.project.json`). It's a kids' "steal a brainrot" style tycoon. Everything (map, bases, characters) is built from code at runtime, so the place file has no hand-made content.

## Layout
- `src/shared` → `ReplicatedStorage.Shared` (Config, Catalog, Format)
- `src/server` → `ServerScriptService.Server` (`init.server.luau` wires the modules: Map → Plots → Steal → Conveyor → Bots)
- `src/client` → `StarterPlayer.StarterPlayerScripts.Client` (Hud, Prompts)

## Rules
- Every file is `--!strict`. Keep it that way.
- The server is authoritative. Clients only *display*. The only remote is server→client `Notify`. Player actions arrive as ProximityPrompt triggers or pad touches, and the server re-checks reach, ownership, cash and lock state.
- Tunable numbers go in `Config.luau`. New brainrots go in `Catalog.luau`.
- `Plots` must not require `Steal` (it would be circular). Steal registers itself through `Plots.setStealHandler`.
- Bases can be owned by a player (`plot.owner`) or a bot (`plot.bot`, a name). Bots never earn or catch thieves, and `Plots.claim` bumps a bot when a real player needs a base.
- Data never saves for a player whose load failed (`canSave`), so an outage can't wipe their progress.
- Keep content kid-appropriate. Use original names only: no real meme characters, no Skibidi, no copied game assets.

## Commands (tools from rokit.toml; `~/.rokit/bin` is on PATH via ~/.zshenv)
```bash
stylua src                      # format
selene src                      # lint
rojo sourcemap default.project.json -o sourcemap.json
curl -sSfLo globalTypes.d.luau https://raw.githubusercontent.com/JohnnyMorganz/luau-lsp/main/scripts/globalTypes.d.luau   # once
luau-lsp analyze --definitions=globalTypes.d.luau --sourcemap=sourcemap.json src   # type-check
rojo build default.project.json -o BrainrotHeist.rbxl
```
Run format, lint and type-check after every change. All three were clean at the time of writing.

## Testing in Studio
If the Roblox Studio MCP server is connected, use it to playtest: start play, read the console, and take screenshots. Otherwise ask the user to press Play with `rojo serve` running and paste the Output window. DataStores only work after the place is published and API access is enabled; until then a warning in Output is expected.
