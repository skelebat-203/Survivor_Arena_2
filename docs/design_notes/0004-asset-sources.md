# Asset sources

Decided in v0.0 step 3. Assets are handed over when a feature needs them, not up front. Additional assets are found online as needed.

## Sources

| Source | Where | License | Status |
|---|---|---|---|
| Stylized Nature MegaKit (Quaternius) | https://store.godotengine.org/asset/quaternius/stylized-nature-megakit/ | Not yet checked | Candidate |
| Free Fantasy Medieval Houses and Props Pack (Emace Art) | https://emaceart.itch.io/free-fantasy-medieval-houses-and-props-pack/devlog/1750545/slavic-world-free-the-pack-keeps-to-one-folder-in-your-project | Not yet checked | Candidate |
| Existing game 1 assets | This repo (`mob/`, `player/`, `level/`, `materials/`) | Made by the user | Placeholders. All of them are removed in v0.1 (see "Primitives first" below and `0008-mobs-and-world.md`). |

## Primitives first

- Game 1's models, textures, shaders and materials are stripped out in v0.1. Its sounds stay as placeholders until v0.8, so playtests keep audio feedback. Until v0.8, every visual is built from Godot primitives (cube, sphere, capsule, cylinder).
- Reason: it shows how the game plays before art effort is spent, and it may turn out that a primitive look suits the game.
- Alpha testing (after v0.6) uses the primitive look. A style checkpoint after v0.6 decides whether primitives stay or real assets replace them in v0.8.
- The asset packs above stay as candidates and are used only if real assets are chosen.

## Rules

- Record each asset's source and license before it is used in a release. Add an entry per pack to a `CREDITS.md` when the first one is added.
- Check each license allows use in a distributed game (and on F-Droid, if that is chosen).
- Handover format and placement follow `.claude/CLAUDE.md`. Formats: `.glb` models, `.png` textures, `.wav` or `.ogg` audio. Keep source files (`.blend` etc.) out of the repo.
- Keep models and textures small enough for phones and for the web build.
