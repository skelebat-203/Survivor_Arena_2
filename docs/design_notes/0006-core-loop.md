# Core loop: scoped decisions

Scoping round 1 for `0005-intial-design.md` sections 4 (Core Loop) and 5 (Pull and Push Design). This doc records what is part of the game. `0005` holds the detail of each item and this doc does not repeat it. When to build each item is set in the roadmap, not here.

Everything below goes on the roadmap. "Deferred" in `0005` means the detail is not decided yet, not that the item is dropped.

## Scoped items

| # | Item | 0005 reference | Notes |
|---|---|---|---|
| 1 | Lighthouse tower with HP. Tower destroyed ends the run. | 4 | |
| 2 | Mobs target the tower, and attack the player only when the player is in the way. | 4 | |
| 3 | Player HP, and the player can die. Death ends the run, using a lives system set to 1. | New | See "Player HP and death". |
| 4 | Hives spawn mobs faster than the player can kill them. The player destroys Hives. | 4, 9 | |
| 5 | Tower repair. | 4 | Rate and rules are Tuning. |
| 6 | Difficulty rises periodically. | 4 | Includes swarm mode from `0002` (a stage where each mob that dies is replaced with no cooldown). |
| 7 | Buff pickups on fast islands. | 5 | Payoff effects are not decided. Initial candidates are in `0009`. |
| 8 | Limited ammo, found in the world. Core to the game, not an add-on. | 5, 6 | Decided in this round. |
| 9 | Pickup rules: visibility, lifespan, placement, lucky spawns, death-spiral safeguard. | 5 | Rates are Tuning. |

## Player HP and death

- The player has HP and can die. This is new: `0005` names only the tower as a fail state.
- Mobs damage the player only when the player is in their way (item 2).
- Player death ends the run, built on a lives system. The player has a number of lives, set to 1. If testing shows more lives are needed, only the number changes.
- Open if lives go above 1: what happens on losing a life (respawn at the tower, and any penalty). Not needed while lives is 1.
- Tuning: HP value, damage per hit, and the number of lives (starts at 1). Game 1 used 3 hits.
- Open: HP display on the HUD, and the death animation (game 1 notes: camera points to the sky, gun moves out of frame).

## Decided not to include

- Tower buff at 100% HP. Decided not to include: the tower already motivates protection. The design problem is encouraging the player to leave. (From `0005` section 4, marked Cut there.)

## Open items

- What losing a life does when lives is above 1 (see above).
- Items still marked Tuning or Open in `0005` stay there until playtesting.
