# Design Doc: Survivor Arena 2 (working title: Lampkeeper, Light keeper, Keeper of the Light)

Status key: 
- **Likely** = leaning yes, not locked. 
- **Open** = needs a decision. 
- **Tuning** = decided in principle, numbers later. 
- **Risk** = test early. Nothing here is final until marked Locked.

## 1. Overview

- **Pitch:** FPS tower defense. Defend a lighthouse on a drifting island chain in a dark void, and go out to destroy the Hives that spawn endless mobs.
- **Platforms:** Phone-first (touch), plus web and desktop.
- **Test devices:** Android 12, Android 17, Firefox, Chromium.
- **Renderer:** Compatibility.
- ""Engine:"" Godot 4.7
- **Session structure:** Infinite game (no win state). Session length target deferred.

## 2. Tone and Theme

- **Tone:** Creepy horror. Quiet dread with sudden spikes. No gore, no reliance on jump scares.
- **Theme:** Attention is power. What you don't see us what will get you.
- **Core fear:** The things you can't watch while busy with everything else.
- **Tone rules:**
  - Less is scarier: fog, dark palette, one warm light color.
  - Sound carries the dread: low drone, rising heartbeat, silence when something moves.
  - Gameplay-critical things (platform edges, the angel-mechanic mob) keep a readable silhouette on a phone.
  - Story is delivered in a few words (start and death screens), never required reading.

## 3. Premise (The Vigil)

The player keeps the lamp of a lighthouse on the last lit island in the void. Hives drift in the dark and send mobs toward the light. If the lamp dies, the run ends.

Lore (placeholder, not shown in-game):
> The island was the last place the dark hadn't reached. A lighthouse stood on it, and a keeper kept its lamp burning. The Hives came from the Below, feeding on the light.

## 4. Core Loop

| Phase | Player action | Tension |
|---|---|---|
| Defend | Shoot mobs near the tower, keep the lamp alive | Mobs damage the tower |
| Sortie | Cross bridges and islands to destroy Hives, grab pickups | Tower is exposed while the player is away |
| Return | Get back and repair | Pickups tempt the player to stay out |
| Repeat | Map shifts, new Hives and pickups appear | Routes change |

### Key rules
- **The tower is the mobs' target, not the player (Likely).** Mobs attack the player only if the player is in the way. Every time the player leaves, the tower is under threat.
- **Tower destroyed = game over (Likely).**
- **Hives outpace the player (Likely).** Mobs spawn faster than the player can kill them, so the Hives must be destroyed.
- **Difficulty rises periodically (Likely)** to encourage trips out for pickups.
- **Tower repair (Likely).** Repair is the pull back to the tower. Rate and rules are Tuning (see section 11).
- **No tower buff at 100% HP (Cut).** The tower already motivates protection; the design problem is encouraging the player to leave.

## 5. Pull and Push Design

| Force | Mechanism |
|---|---|
| Pull toward the tower | Tower is the mob target and the fail state. Repair. |
| Push away from the tower | Hives (must be destroyed), buffs, ammo |

### Pickups
- **Buffs (Likely).** Spawn semi-randomly on far islands that drift in from the void, then away. These islands move faster than others. Payoff effects are Deferred.
- **Ammo (Under discussion, leaning Likely).** Limited, found in the world. Spawns follow the same rules as buffs.
- **Visibility:** Same brightness as Hives, but visually distinct (different colors).
- **Lifespan:** Short. The island drifts off quickly and does not return.
- **Placement:** Ammo and buffs are never on the same island and tend to spawn far apart. Occasionally they spawn close together as a lucky moment. Rate is Tuning.
- **Death-spiral safeguard (Likely):** When the player is at zero ammo, an ammo island is always within range of the tower.

## 6. Weapons and Input

- **Limited ammo (primary weapon).** Found in the world.
- **Overheat:** Moved to `0002-proposed_features.md` (an enemy de-buff or an alternate weapon mechanic).
- **Fire modes (Likely):**
  - Hold to fire: constant, slow rate.
  - Tap to fire: fast rate, requires repeated tapping.
  - Purpose: touch players can avoid tap fatigue.
- **Consistency requirement:** Hold vs. tap behavior must be consistent across all devices (touch, mouse, gamepad trigger).
- **Open:** Whether tap rate is capped, and whether hold has a perk (accuracy or ammo efficiency) so tap is not strictly better.

## 7. Lighthouse Beam

- **Rotating beam (Likely).** Rotates around the tower.
- **Pacing:** Danger rises when the beam is away; mobs press harder in the dark.
- **Quiet window:** The part of the cycle where the beam is on the mobs gives a window of peace to grab ammo or repair. This is the same mechanic as the pacing, viewed from the safe side. (Idea is that they aren't attacking because they are eating the light)
- **Tuning:** Rotation speed and quiet-window length need tuning. Upgrades could change them later.

## 8. Fear vs. Action (Parked)

Ideas to keep tension from being diluted by constant waves. All parked for now.

| Idea                                            | Effect                                                                                                       |
| ----------------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| Low visibility, small sight radius              | Hives show only as a glow. Sound comes before sight. Or no glue, player find them by sound and mob direction |
| Things shifting in the dark                     | Uncertainty                                                                                                  |
| Larger variety of mobs with states or abilities | Some dormant until lit, some flee the light, some act only in the dark                                       |
| Scarce ammo                                     | Player chooses targets                                                                                       |
| Quiet gaps                                      | Heartbeat and breathing audible                                                                              |
| Resident Evil-style tension                     | Scarcity, limited information, tension and release                                                           |

## 9. Mobs and Hives

- **Hives (Likely):** The spawners. Asset class name. Glow in a sickly color (green or violet).
- **Mob A (existing bat asset):** 3 hits to kill, chase within 10-20 m, knocked back on death.
- **Mob B (working name: "weeping angel"):**
  - Moves only when not looked at. Invulnerable to damage. Killed by watching it while it is over air; it falls into the kill zone (the Below).
  - The name is a working name for the mechanic set only (derived from Doctor Who). The final mob will not be an angel or a statue.
  - Skin candidates: tree that mimics scenery (Stillwood), scarecrow, moth swarm, keeper's shadow. Undecided.
  - Parked ideas: it advances on the lamp, not the player, moving when unwatched; the beam may or may not count as "looking."
  - Open: Does the beam freeze it? Is it visible in low light, or only audible?
- **Mobs that run away to prevent camping:** From the ideas list, undecided.

## 10. World

- **Look:** Nature asset pack recolored to a dark, haunting tone. Palette: desaturated blue-black and gray-green, one warm amber for the lighthouse. Hives use a sickly glow. Fog hides distance.
- **Platform types:**

| Type | Role |
|---|---|
| Main island | Lighthouse. Fixed. |
| Bridge segments | Routes between islands |
| Mini islands | Stepping stones. Some empty, some with Hives. |
| Obstructed islands | Rocks and trees with colliders; cover and hiding |
| Drifting islands | Fade in and out of the void with a visual warning |
| Fast islands | Carry pickups; drift in then away quickly |

- **Rules:** A route to the tower always exists. Cap simultaneously active islands (also helps phone performance).
- **Infinite shifting map:** Platforms fall and new ones generate.
- **Light beam** increases sight range giving the player early warning for hives and pickups

## 11. Tuning and Open Questions

| Item | Status |
|---|---|
| Tower repair rate and rules (including whether repair pauses during attack) | Tuning |
| Beam rotation and quiet-window length | Tuning |
| Lucky-spawn rate | Tuning |
| Buff payoffs | Deferred |
| Session length target (infinite game) | Deferred |
| Tap rate cap and hold perk | Open |
| Angel-mechanic mob skin, and beam interaction | Open |
| Mob variety and states | Parked |

## 12. Risks

- **Pickup timing window (Risk: test):** The spawn distance and fast-island speed set whether a pickup is reachable. If the window is too short, pickups are unreachable. If too long, there is no urgency.
- **Always run:** If leaving is always correct, the tower is only a commute. Repair and mob pressure must make returning meaningful.
- **Repair too easy:** The tower becomes a healing station and the player never needs to leave.
- **Shader compatibility:** Custom shaders (sky, smoke, spawner glow) must be tested on the Compatibility renderer on both Android versions and in Firefox and Chromium.
- **Mobile web:** Treat as best-effort until tested.

## 13. Names (working, throwaway, kept here for reference)

Title: Lampkeeper. Lighthouse: the Beacon. Void: the Below. Hives (likely). Bats: Gloamwings. Drifting islands: Driftholds. Berserk: Flare. Overheat: Burnout.

## 14. Planned (from original ideas doc, not yet scoped)

Start screen and end state; moving platforms; gun overheat (see section 6); power-ups and berserk mode; swarm mode; stats and player HP display. Safe home base is replaced by the lighthouse.
