# Roadmap

This is the everything roadmap, not only the coding one. Each item shows the part Claude does (code, tests, docs) and the part you do (Godot editor work, assets, art, audio, devices, admin). The roadmap says when, and the design docs say what. Each item points to its design doc and does not repeat it. Items are commitments. Every scoped item is built in a v0.x version, before the v1.0 launch.

Version format and rules: `.claude/CLAUDE.md` and the global `versioning.md`. No release builds until alpha testing starts. Before then, testing uses debug builds.

Source key: `0003` platforms and renderer, `0004` asset sources, `0005` overall design, `0006` core loop, `0007` weapons and beam, `0008` mobs and world, `0009` flow and systems.

Standing rules for every version:
- Any asset you add gets its source and license recorded (`0004`), and an entry in `CREDITS.md`.
- Claude gives exact editor steps whenever a script needs a scene change (`CLAUDE.md`).
- You playtest on a device and report. Claude cannot see, hear or feel the game.
- Until v0.8, every visual is built from Godot primitives (cube, sphere, capsule, cylinder), with no imported models or textures. Real assets arrive in v0.8, unless playtesting shows the primitive style is right for the game (`0004`).

## v0.0 Setup and scope ✅ (v0.0.1 to v0.0.8, committed as v0.1.0)

| Item | Claude | You | Done |
|---|---|---|---|
| New repo, project rules, tooling (Godot 4.7.2, GdUnit4), platform and renderer decisions | Docs, setup, checks | Decisions, installs | ✅ v0.0.1 to v0.0.4 |
| Scope the game, write this roadmap | Docs | Decisions, review | ✅ v0.0.5, v0.0.6 |
| Renderer switch and Git plugin removal | Remove the plugin folder and settings | Switch the renderer in the editor | ✅ v0.0.7 |
| Close the version | Version in `project.godot`, v0.1 plan | Approve | ✅ v0.0.8 |

Outcomes:
- Design docs `0003` to `0009` record the decisions and scope.
- Audit reports: none. A playtest and a security review do not apply to a setup version.
- Carried over: the first real GdUnit4 test run (the harness starts and prints help, but no test has run yet; it moves to v0.1). The stale-UID warning in a game 1 material goes away when game 1's assets are stripped (v0.1).
- Changes in approach: the roadmap covers everything and not only code. Visuals use primitives until v0.8, with a style checkpoint after v0.6. No release builds until alpha testing. v0.0 landed as one commit.
- The project name is `Lightkeper` (working title).

## v0.1 Foundation: a playable greybox on a phone

| Item | Claude | You | Source |
|---|---|---|---|
| Remove game 1 assets (models, textures, shaders, materials) so everything starts from primitives. Game 1's sounds stay as placeholders until v0.8. | List what is unused, check references with a headless run | Delete them in the editor so references update | 0004 |
| Android debug build runs on both test phones (Android 12, GrapheneOS) | Export commands, permission audit, min and target SDK values | Install the Android SDK and a JDK, set up the export preset and a debug key, enable debugging on both phones | 0003 |
| Player controller: move, look, jump, sprint on keyboard and mouse | Script, tests | Build the player scene | 0007 |
| Touch controls with the left-handed or right-handed option | Input actions, touch UI scripts, tests | Build the on-screen control scene, test on both phones | 0007 item 9 |
| Greybox main island with a placeholder lighthouse | Any scripts needed | Build the scene from primitive shapes | 0008 item 4 |
| Project layout in place (feature folders, `shared/`, first tests) | Folders, first GdUnit4 tests | Review | CLAUDE.md |

## v0.2 Combat basics: the first fight

| Item | Claude | You | Source |
|---|---|---|---|
| Hold-to-fire and tap-to-fire, consistent across touch, mouse and gamepad | Firing script, tests | Fire button scene, playtest the feel | 0007 items 2 to 4 |
| Limited ammo (basic: a count that runs down) | Script, tests | HUD hookup | 0006 item 8 |
| Bat mob that targets the tower | Mob script, targeting, tests | Primitive bat scene | 0006 item 2, 0008 item 2 |
| Hive spawner | Spawner script, tests | Primitive Hive scene | 0006 item 4, 0008 item 1 |
| Max active mobs and spawn timing | Script, tests | Tuning playtest | 0009 item 2 |
| Tower HP and run end when it is destroyed | Script, tests | Tower scene | 0006 item 1 |
| Player HP, lives (set to 1), and death ends the run | Script, tests | Playtest | 0006 item 3 |
| End state (game over screen, basic) | Script | Build the screen scene | 0009 item 1 |

## v0.3 Tension: beam, repair, pressure

| Item | Claude | You | Source |
|---|---|---|---|
| Rotating lighthouse beam, pacing, and the quiet window | Script, tuning values, tests | Beam light and visual in the editor, playtest | 0007 items 5 to 7 |
| Tower repair | Script, tests | Repair interaction visuals | 0006 item 5 |
| Difficulty ramp, including swarm mode | Script, tests | Tuning playtest | 0006 item 6 |
| Scoring: mobs killed, time survived | Script, tests | Score display | 0009 item 3 |
| HUD: player HP, ammo, tower HP | Scripts | Build the HUD scene for phone screens | 0009 item 5 |

## v0.4 World, part 1: islands and routes

| Item | Claude | You | Source |
|---|---|---|---|
| Bridge segments and mini islands | Placement scripts, tests | Build the platform scenes from primitives | 0008 item 4 |
| A route to the tower always exists | Route-check logic, tests | Playtest | 0008 item 5 |
| Cap on simultaneously active islands | Script, tests | Check phone performance | 0008 item 6 |
| Hives placed on mini islands | Placement script | Hive scene variants | 0006 item 4 |
| Beam extends the player's sight range | Script | Visual effect | 0007 item 8 |

## v0.5 World, part 2: a shifting map

| Item | Claude | You | Source |
|---|---|---|---|
| Infinite shifting map: platforms fall and new ones generate | Generator script, tests | Playtest and tuning | 0008 item 7 |
| Drifting islands (fade in and out with a visual warning) | Script | Fade material and warning effect | 0008 item 4 |
| Obstructed islands (rocks and trees with colliders) | Placement script | Build the scenes from primitives | 0008 item 4 |
| Static or moving setting on platforms | Script, tests | Test | 0008 item 4 |

## v0.6 Pickups: the pull away from the tower

| Item | Claude | You | Source |
|---|---|---|---|
| Fast islands that carry pickups | Script, tests | Island scene variant | 0008 item 4 |
| Ammo pickups, with the death-spiral safeguard | Spawn rules, tests | Pickup scene and visuals | 0006 items 8, 9 |
| Buff pickups and their first payoffs | Scripts, tests | Pickup visuals, tuning playtest | 0006 items 7, 9, 0009 item 6 |
| Alpha setup: release build and signing key, tester list, how builds and feedback are shared | Export and signing commands, release docs | Choose testers and the channel, back up the key | 0003, android-release.md |

**Proposed: alpha testing starts after v0.6.** The full core loop exists by then: defend, sortie, pick up, return. Release builds begin here.

**Style checkpoint after v0.6:** playtest the primitive look and decide whether it stays or the real assets in v0.8 replace it. Alpha testers see the primitive look, and that is expected.

## v0.7 More mobs

| Item | Claude | You | Source |
|---|---|---|---|
| Retreat to heal | Behavior script, tests | Retreat cue (visual, sound), tint | 0008 item 9 |
| "Weeping angel" mechanic mob | Behavior script, tests | Choose its skin, build the scene | 0008 item 3 |

## v0.8 Look, music and sound

| Item | Claude | You | Source |
|---|---|---|---|
| Dark look: recolored nature pack, fog, one warm amber light, sickly Hive glow | Shader and fog code help, material values | Recolor assets, build materials, set up lighting | 0008 item 8 |
| Replace the primitives with real assets, except wherever the style checkpoint keeps the primitive look (rebuild mobs where needed) | Rework scripts for the new scenes | Source or make the models, import them | 0008, 0004 |
| Music and sound effects, including the mood sound (low drone, heartbeat, silence when something moves) | Audio manager script, hookups, tests | Source or make the music and effects, mix them | 0005 section 2 |

## v0.9 Meta, exports and polish

| Item | Claude | You | Source |
|---|---|---|---|
| Start screen, with story text (a few words) | Script | Build the screen, write the words | 0009 item 1, 0005 sections 2, 3 |
| Story text on the death screen | Script | Write the words | 0005 sections 2, 3 |
| Local stats and metrics | Storage script, tests | Stats screen | 0009 item 4 |
| Web and desktop exports | Export commands and presets | Test in Firefox, Chromium, Linux and Windows | 0003 |
| Performance pass on the target phones | Review the code for hot spots | Profile on the phones and report | 0003 |
| Final game title, app icon | Wire into the export | Decide and make them | 0005 section 13 |

## v1.0 Launch

Not new features. Store release (without Google Play Services: GitHub Releases, F-Droid, Accrescent), and the final accessibility and security passes. Details later, with `android-release.md` as the starting point.

| Item | Claude | You |
|---|---|---|
| Release docs and checks, security review | Write and run | Review |
| Store listing text, screenshots, accounts | Draft the text | Create the accounts, take the screenshots |

## For discussion (not yet a roadmap commitment)

- Readable silhouettes for gameplay-critical things on a phone (`0005` section 2). This looks like a rule for all art and not a feature. Where should it live: a rule in `CLAUDE.md`, a design doc, or a checklist item for each art version (v0.4, v0.5, v0.8)?
