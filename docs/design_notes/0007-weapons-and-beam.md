# Weapons, input and the lighthouse beam: scoped decisions

Scoping round 2 for `0005-intial-design.md` sections 6 (Weapons and Input) and 7 (Lighthouse Beam). This doc records what is part of the game. `0005` holds the detail of each item and this doc does not repeat it. When to build each item is set in the roadmap.

## Scoped items

| # | Item | 0005 reference | Notes |
|---|---|---|---|
| 1 | Limited ammo, found in the world | 5, 6 | Scoped in `0006-core-loop.md` item 8. |
| 2 | Hold-to-fire at a slow rate | 6 | |
| 3 | Tap-to-fire at a fast rate | 6 | Tap rate cap is Open. |
| 4 | Consistent fire behavior across touch, mouse and gamepad | 6 | Requirement. |
| 5 | Rotating lighthouse beam | 7 | |
| 6 | Pacing: danger rises when the beam is away | 7 | |
| 7 | Quiet window: mobs stop pressing while the beam is on them | 7 | Rotation speed and window length are Tuning. |
| 8 | Beam extends the player's sight range, for early warning of Hives and pickups | 10 | Grouped here with the beam. |
| 9 | Handedness option for touch controls | New | See below. |

## Handedness (touch controls)

- The player chooses left-handed or right-handed. The choice sets which side of the screen holds the shoot side.
- The shoot side has the action controls (shoot and the other actions). The other side has movement.
- Hold versus tap is not a setting. It follows how the player presses the fire control, on every input device: holding fires at the slow rate, tapping at the fast rate.
- Open: which side controls looking around (drag to look).
- Mouse, keyboard and gamepad use the same input actions (`CLAUDE.md`).

## Perk for hold-to-fire

No perk at this time. Open to adding one (accuracy or ammo efficiency). To be finalized through playtesting.

## Moved out

- Overheat: moved to `0002-proposed_features.md`. It would be an enemy de-buff or part of an alternate weapon, not a second ammo type.

## Open items

- Tap rate cap.
- Which side controls looking.
- Hold-to-fire perk (playtesting).
