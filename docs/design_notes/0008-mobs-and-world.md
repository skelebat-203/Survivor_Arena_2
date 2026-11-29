# Mobs, Hives and world: scoped decisions

Scoping round 3 for `0005-intial-design.md` sections 9 (Mobs and Hives) and 10 (World). This doc records what is part of the game. `0005` holds the detail of each item and this doc does not repeat it. When to build each item is set in the roadmap.

## Scoped items

| # | Item | 0005 reference | Notes |
|---|---|---|---|
| 1 | Hives: spawners that send mobs at the tower | 9 | Same item as `0006` item 4. The glow is aesthetic with a very short range (2 to 4 m). |
| 2 | Bat mob (Gloamwings): 3 hits, chases, knocked back on death | 9 | The current bat is a placeholder. See "Placeholder assets". |
| 3 | "Weeping angel" mechanic mob | 9 | In scope, placed late on the roadmap. Its mechanics may change. Skin and beam interaction stay Open. |
| 4 | Platform types: main island, bridge segments, mini islands, obstructed islands, drifting islands, fast islands | 10 | In scope. The roadmap spreads them across several versions, not one. A platform has a setting that flips it between static and moving (moving platforms from `0002`), so there is no separate moving type. |
| 5 | A route to the tower always exists | 10 | Needed once platforms generate. |
| 6 | Cap on simultaneously active islands | 10 | Also helps phone performance. |
| 7 | Infinite shifting map: platforms fall and new ones generate | 10, 0002 | |
| 8 | Dark look: recolored nature pack, fog, one warm amber light, sickly Hive glow | 10 | Art direction. |
| 9 | Retreat to heal: a mob near death may run away to heal, then return | New | See "Retreat to heal". Placed late on the roadmap. |

## Retreat to heal

- A mob near death has an {nn}% chance of running away to heal, then coming back. The chance starts low.
- The retreat is visible and audible, so the player can react.
- The mob returns with partial HP, not full.
- It retreats toward its Hive. If that Hive is destroyed, it does not heal.
- No separate injured model at first. A tint marks the injured state.
- Reason: with limited ammo, a fleeing mob wastes the shots already spent on it, so the player needs a clear cue.

## Placeholder assets

All current game 1 assets are placeholders. They will all be replaced. Whether a mob needs a rebuild is decided when its new asset is added. Mobs target the tower, not the player (`0006` item 2), so the bat's behavior changes regardless.

## Decided not to include

- Mobs that run away to prevent camping. Decided not to include: mobs target the tower, not the player, so camping is not the problem it was in game 1. Recorded in `0002-proposed_features.md`.

## Open items

- Retreat to heal: the flee chance (Tuning).
- Angel-mechanic mob: skin, and whether the beam freezes it (`0005` section 9).
- Whether the bat needs a rebuild: answered when the new asset arrives.
