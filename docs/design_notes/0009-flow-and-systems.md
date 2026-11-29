# Game flow and supporting systems: scoped decisions

Scoping round 4: `0005-intial-design.md` section 14, the remaining ideas in `0002-proposed_features.md`, and the fixes carried over from game 1. This doc records what is part of the game. When to build each item is set in the roadmap.

## Scoped items

| # | Item | Source | Notes |
|---|---|---|---|
| 1 | Start screen and end state | 0005 §14, 0002 | The end state shows when the tower is destroyed or the player dies (`0006`). |
| 2 | Max active mobs, and spawn timing | 0002 | A cap is needed for phone performance. Works with Hives that outspawn the player (`0006` item 4). |
| 3 | Scoring: mobs killed and time survived | 0002 | |
| 4 | Stats and metrics: best speed, most kills, longest time, jumps, games played | 0002 | Stored locally only. No Play Games (`0003`). |
| 5 | HUD: player HP, ammo, tower HP | 0002, 0006 | |
| 6 | Buff payoffs, initial candidates: move speed boost, slow mobs, fire speed boost, power shot | 0002 | These are initial thoughts, not the final list. They fill the buff pickups in `0006` item 7. |

## Carried-over fixes from game 1

Each fix is folded into a scoped item. None is a separate task.

| Game 1 fix | Where it goes |
|---|---|
| Movement uses shape casts, not ray casts | Decided when the player controller is built. Game 1 code is inspiration only (`CLAUDE.md`). |
| Aim is a bit off | Resolved by the new player controller and touch aim (`0007`). |
| Spawner skips spawning if a mob is under it | Part of the Hive spawner (`0008` item 1). |
| Mob death sound timing | Part of the mob rebuild with the new assets (`0008` item 2). |
| Player death and its animation (camera to the sky, gun out of frame) | `0006` item 3. The 3-hit trigger becomes player HP. |

## Decided not to include

- Safe home base (from `0002`). Decided not to include: the lighthouse replaces it (`0005` section 14). Recorded in `0002`.

## Moved or folded elsewhere

- Swarm mode (`0002`): folded into the difficulty ramp (`0006` item 6).
- Berserk mode ("Flare"): kept in `0002-proposed_features.md` as proposed. It is not scoped, because the buff is not settled.
- Moving platforms (`0002`): scoped as a setting on platform types, in `0008` item 4.
