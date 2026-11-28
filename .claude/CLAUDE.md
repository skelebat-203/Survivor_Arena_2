# Survivor Arena FPS 2

A Godot 4.7 first-person survivor arena game (GDScript, Jolt Physics). It is a sequel to the first Survivor Arena FPS, not a v2 of it. Targets (not final): Android and web. Linux and Windows are possible through a web container.

These rules sit above the global rules in `~/.claude/rules/`. Where this file and a global rule disagree, this file wins, except for the persona rules.

## Global rules that do not apply here

This is a game project, not a web app. Ignore these global rules:

- `dev-environment.md`: the npm, `node_modules` and dependency-install sections. Its other sections (keep it lean, named constants, no `cd`, shell style) still apply.
- `lighthouse-sandbox.md` and `android-release.md`: not in use. Revisit `android-release.md` when v0.x reaches an Android store submission.
- `versioning.md`: the `package.json` locations and the Lighthouse step of the release checklist. The rest (format, patch counter, bump rules) still applies.

## Versioning

- Format `v{major}.{sub}.{patch}`, per `versioning.md`. The current version is v0.0.x until the setup version closes.
- The version lives in `project.godot` as `config/version="{major}.{sub}.{patch}"` (no `v`). It is the only location until export presets exist. When they do, add their version fields here and keep them in sync.
- Release checklist (replaces the global one), in order:
  1. All roadmap items for the version done and committed.
  2. Playtest on every target platform that has an export (frame rate, controls, audio).
  3. Security review (last item), then bump the middle segment.

## Docs

- Design docs and the roadmap live in `docs/design_notes/`. The roadmap is `docs/design_notes/0001-roadmap.md`, once it exists.
- `docs/design_notes/0002-proposed_features.md` is a working doc for unscoped ideas. The user adds ideas to it freely.
  - Once an idea is scoped, it moves out to its design doc and the roadmap.
  - An idea we decide against stays in the file with a line such as "Decided not to include: {reason}".
  - Claude edits it only when the user asks (to move or mark an idea), and never deletes an idea.
- `RESUME-HERE.md` holds the active plan, per `dev-workflow.md`.

## Existing game 1 code

Game 1's code, assets and processes are inspiration and a possible starting point, not a standard. Nothing in them is settled. Question them as they come up, and do not copy a pattern just because it exists.

## Godot and GDScript

- Engine: Godot 4.7. Match the version in `project.godot` `config/features`.
- Physics: Jolt. Use the named layers in `project.godot` (Bedrock, Terrain, Bridge, Player, Mob, Projectile). Never use a layer number in code without a named constant.
- Type every variable, parameter and return value. Use `snake_case` for files, functions and variables, `PascalCase` for classes and node names, `UPPER_SNAKE` for constants.
- One script per scene, kept next to its `.tscn` and named the same (`mob.tscn` + `mob.gd`).
- Tunable values (speeds, damage, timers, counts, colors) are `@export` vars or `const` at the top of the script. A value shared by several scripts goes in one shared constants script. No magic numbers.
- Reference input only by action name (`move_left`, `shoot`). Never hard-code keys. Actions must also work for touch if Android is a target.
- Prefer signals over `get_node` chains between scenes. Use `%UniqueName` nodes over long paths.
- Timers need `start()` in `_ready()` (see Engine notes in `RESUME-HERE.md`).
- Project layout follows Godot's recommendation: group by feature, not by file type.
  - Each feature gets a folder (`player/`, `mob/`, `level/`) holding its scenes, scripts and assets.
  - An asset used by more than one feature goes in `shared/`, split by kind: `shared/audio`, `shared/materials`, `shared/shaders`, `shared/textures`, `shared/models`. Add a subfolder when first needed.
  - Move an asset into `shared/` when a second feature uses it.
  - Commit `.import` and `.uid` files. Never commit `.godot/` or export output.

## Editing scene and resource files

- Prefer editing `.gd` files. Edit `.tscn` and `.tres` text only for small, exact changes, and say so. The Godot editor rewrites them on save and may overwrite a hand edit if the file is open.
- Never edit `.import` files, `.uid` files or anything in `.godot/`.
- Never edit `addons/` except to add or remove a plugin the user asked for.

## Running and testing

- Whether Claude may run Godot (headless checks, script parsing, tests) is a v0.0 decision. Until it is made, Claude does not run Godot. After code changes, hand over what to test by hand in the editor: the scene to open and the steps to follow.
- The sandbox has a private network and no display. Claude cannot playtest a window, hear audio or judge game feel. Say so instead of claiming a feature works.
- A test harness, if one is chosen (for example GUT or GdUnit4), is a v0.0 decision. Do not add one before then.

## Git

- Branch `main`. Follow `version-control.md`.
- Never use the original game's remote. This repo has its own remote, if any, and its own token.
- Platform rules: no secrets, signing keys or keystores in the repo. Keep them in a git-ignored `tools/` folder.
