## Engine notes
1. To get a timer working you need to call it, `timer.start()` in `_ready()`.


## Current version
v0.1.0. Working on subversion v0.1 (foundation: a playable greybox on a phone). v0.0 (setup and scope) is closed: new repo, project rules, tooling, scope in `docs/design_notes/0006` to `0009`, the everything roadmap in `docs/design_notes/0001-roadmap.md`, renderer switched to Compatibility. Next: step 1 below.

## Where are we now?
This project is a sequel to the first Survivor Arena FPS. The repo is new (`Survivor_Arena_2`). The code and assets in the folder are still game 1's, kept as inspiration until v0.1 strips the assets. The game design is `docs/design_notes/0005-intial-design.md`, the scope is in `0006` to `0009`, and the schedule is the roadmap.

## v0.1 plan of action
Versions follow `versioning.md`; the final step bumps to v0.2.0. UI steps need human approval. Patch numbers (v0.1.N) are assigned as features land, in landing order, so the numbers below are expected, not fixed.

This version has several features, so work lands on a `dev/v0.1` branch (`dev-workflow.md`). The sandbox blocks `git worktree add`, so the user runs that command when a worktree is needed.

1. **Project layout and first real test** (v0.1.1) — set up `test/` and a first GdUnit4 test that runs headless and passes (the harness has only printed help so far).
   - Source: `.claude/CLAUDE.md`, roadmap v0.1.
   - Files: `test/`, `shared/` (a constants script for the physics layer names, with a test that checks them against `project.godot`).
   - Verify: the test command in `CLAUDE.md` runs the test and reports a pass; `git status` shows only intended files.
   - Deps: none.
2. **Strip game 1 assets** (v0.1.2) — remove models, textures, shaders and materials so everything starts from primitives. Game 1's sounds stay until v0.8.
   - Source: `docs/design_notes/0004-asset-sources.md`, roadmap v0.1.
   - Files: `mob/bat/`, `mob/smoke_puff/`, `mob/spawner/` (models, shaders, textures), `player/simple_gun/`, `player/projectile/`, `player/reticle.png`, `materials/`, `level/checkboard.png`, `level/sky.gdshader`, and the game 1 scenes that use them.
   - Open: do game 1's scenes and scripts stay as reference, or go? Decide at the start of this step.
   - Verify: headless import and a scene run are clean (the stale-UID warning goes away); the sound files are still present.
   - Deps: none. The user deletes in the editor so references update; Claude lists what is unused and checks.
3. **Greybox main island and placeholder lighthouse** (v0.1.3) — one island and a lighthouse built from primitives.
   - Source: roadmap v0.1, `0008` item 4.
   - Files: `level/` (scene, and a script only if needed), physics layers.
   - Verify: the user opens and runs the scene and approves it; a headless scene run is clean.
   - Deps: step 2. The user builds the scene; Claude gives exact steps.
4. **Player controller: keyboard and mouse** (v0.1.4) — move, look, jump, sprint.
   - Source: roadmap v0.1, `0007`. Game 1's controller is inspiration only; the shape cast question (`0009`) is settled here.
   - Files: `player/player.gd`, `player/player.tscn`, `test/`.
   - Verify: tests for the movement logic pass; the user playtests the feel and approves.
   - Deps: step 3.
5. **Android debug build on both test phones** (v0.1.5) — export preset, debug signing, and the permission audit.
   - Source: `0003-platforms-and-renderer.md`, roadmap v0.1.
   - Files: `export_presets.cfg`, `.godot/export_credentials.cfg` and any key under `tools/` (git-ignored), `project.godot` Android settings, `0003` (record the min and target SDK values and the permission list).
   - Verify: the greybox runs on the Android 12 phone and on GrapheneOS; the permission list is minimal and recorded.
   - Deps: step 4. The user installs the Android SDK and a JDK and enables debugging on both phones.
6. **Touch controls with handedness** (v0.1.6) — touch input actions, on-screen controls, and the left-handed or right-handed option.
   - Source: `docs/design_notes/0007-weapons-and-beam.md` item 9, roadmap v0.1.
   - Files: `player/` (touch UI scene and script), `project.godot` input map, `test/`.
   - Open: which side controls looking around (`0007`). Decide at the start of this step.
   - Verify: tests pass; the user tests on both phones, in both handed modes, and approves.
   - Deps: step 5.
7. **Close v0.1** (v0.1.7) — playtest on the target phones, security review, then bump to v0.2.0.
   - Source: `.claude/CLAUDE.md` version close checklist.
   - Files: `project.godot` (`config/version`), `RESUME-HERE.md`, roadmap.
   - Verify: version reads the same everywhere; the user approves.
   - Deps: steps 1 to 6.

### Execution
Recommended: single session with fresh restarts. The steps are small, depend on one another, mostly need your editor work, and need your approval often. Grouped subagents would add overhead without saving tokens.

- Group A (step 1): layout and first test. Can run in parallel with B.
- Group B (step 2): strip game 1 assets. Touches assets and game 1 scenes only.
- Group C (steps 3 and 4): island and controller. After B. Sequential.
- Group D (step 5): Android build. After C.
- Group E (step 6): touch controls. After D.
- Group F (step 7): close v0.1. UI/UX approval, playtest, and security review run in the main session with the user.

Status: ☐ A · ☐ B · ☐ C · ☐ D · ☐ E · ☐ F
