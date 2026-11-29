# Survivor Arena FPS 2

A Godot 4.7 first-person survivor arena game (GDScript, Jolt Physics). It is a sequel to the first Survivor Arena FPS, not a v2 of it. Targets: Android first (including GrapheneOS, with no Google Play Services), then web and desktop (Linux, Windows) as nice-to-haves. Renderer: Compatibility. Details in `docs/design_notes/0003-platforms-and-renderer.md`.

These rules sit above the global rules in `~/.claude/rules/`. Where this file and a global rule disagree, this file wins, except for the persona rules.

## Global rules that do not apply here

This is a game project, not a web app. Ignore these global rules:

- `dev-environment.md`: the npm, `node_modules` and dependency-install sections. Its other sections (keep it lean, named constants, no `cd`, shell style) still apply.
- `lighthouse-sandbox.md` and `android-release.md`: not in use. Revisit `android-release.md` when v0.x reaches an Android store submission.
- `versioning.md`: the `package.json` locations, the Lighthouse step of the release checklist, and the rule that a middle-segment bump comes with a release build. The rest (format, patch counter, bump rules) still applies.

## Versioning

- Format `v{major}.{sub}.{patch}`, per `versioning.md`. The current version is v0.0.x until the setup version closes.
- The version lives in `project.godot` as `config/version="{major}.{sub}.{patch}"` (no `v`). It is the only location until export presets exist. When they do, add their version fields here and keep them in sync.
- No release builds at version boundaries. Release builds start when alpha testing starts (the roadmap says when). Until then, testing uses debug builds.
- Version close checklist (replaces the global release checklist), in order:
  1. All roadmap items for the version done and committed.
  2. Playtest on the target platforms that have an export (frame rate, controls, audio).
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
- Platform: no Google Play Services plugins, and no Android permission without a stated need. Do not raise the minimum Android version unless the process in `0003-platforms-and-renderer.md` is followed.
- Assets are handed over when a feature needs them. Formats: `.glb` models, `.png` textures, `.wav` or `.ogg` audio. Record source and license per `0004-asset-sources.md`. Claude can check names, formats, sizes and placement, but cannot view models or hear audio.
- Reference input only by action name (`move_left`, `shoot`). Never hard-code keys. Actions must also work for touch if Android is a target.
- Prefer signals over `get_node` chains between scenes. Use `%UniqueName` nodes over long paths.
- Timers need `start()` in `_ready()` (see Engine notes in `RESUME-HERE.md`).
- Project layout follows Godot's recommendation: group by feature, not by file type.
  - Each feature gets a folder (`player/`, `mob/`, `level/`) holding its scenes, scripts and assets.
  - An asset used by more than one feature goes in `shared/`, split by kind: `shared/audio`, `shared/materials`, `shared/shaders`, `shared/textures`, `shared/models`. Add a subfolder when first needed.
  - Move an asset into `shared/` when a second feature uses it.
  - Commit `.import` and `.uid` files. Never commit `.godot/` or export output.

## Editing scene and resource files

- Division of work: Claude writes the scripts (`.gd`), tests and docs. The user builds scenes, models and materials in the Godot editor.
- When a script needs a scene change, Claude gives exact steps: which node to add, which properties to set, which script to attach.
- Prefer editing `.gd` files. Edit `.tscn` and `.tres` text only for small, exact changes, and say so. The Godot editor rewrites them on save and may overwrite a hand edit if the file is open.
- Never edit `.import` files, `.uid` files or anything in `.godot/`.
- Never edit `addons/` except to add or remove a plugin the user asked for.

## Running and testing

- Claude writes most of the code, so Claude may run a pinned Godot binary headless from `tools/godot/` (git-ignored). Allowed: script and project checks, headless import, tests, and later exports. Not allowed: the editor or a windowed game.
- The user installs the binary. Claude never downloads and runs it, and never runs anything else downloaded.
- Whether headless Godot runs inside the sandbox is verified in v0.0 step 4. If it does not, say so and hand over manual test steps instead.
- The command line is the same on every run. After a run, check `git status` for unintended `.uid`, `.import` or scene changes, because the editor and the CLI both write them. Prefer running when the editor is closed.
- The sandbox has a private network and no display. Claude cannot playtest a window, hear audio or judge game feel. Say so instead of claiming a feature works. A passing check or test is not a playtest.
- Test harness: GdUnit4, pinned at v6.2.3, in `addons/gdUnit4/` (installed by the user). Claude runs tests headless through its CLI. Do not update it unless the user asks, and then use a release at least two weeks old.
- Commands (`{godot}` is `tools/godot/Godot_v4.7.2-stable_linux.x86_64`, `{project}` is the project root):
  - Parse check: `{godot} --headless --path {project} --check-only --script res://{path}.gd`
  - Import (run after adding or removing scripts or addons, so the class cache is current): `{godot} --headless --no-header --path {project} --import`
  - Tests: `{godot} --headless --no-header --path {project} -s -d res://addons/gdUnit4/bin/GdUnitCmdTool.gd -- -a res://test`
- Never leave a copy of an addon or a Godot project inside the project folder (for example a download in `tools/`). Godot scans it and reports duplicate UIDs and class names. `tools/.gdignore` keeps Godot out of `tools/`.

## Fresh clone setup

`tools/` and `addons/` are git-ignored, so a fresh clone needs them installed by hand. The user does this. Claude never downloads and runs anything.

- Godot 4.7.2: unzip `Godot_v4.7.2-stable_linux.x86_64.zip` (from `https://github.com/godotengine/godot/releases/download/4.7.2-stable/`) into `tools/godot/`. Check the zip against `SHA512-SUMS.txt` from the same release, matching the exact file name.
- GdUnit4 v6.2.3: download `https://github.com/godot-gdunit-labs/gdUnit4/archive/refs/tags/v6.2.3.zip` into a folder outside the project, unzip it there, and copy its `addons/gdUnit4` folder into `addons/`.
- Then run the import command once (see Running and testing).

## Git

- Branch `main`. Follow `version-control.md`.
- From v0.1 on, all work happens on dev branches (`dev/v0.1` and so on, per `dev-workflow.md`). `main` only receives a finished version, by fast-forward after the user's approval.
- Never use the original game's remote. This repo has its own remote, if any, and its own token.
- Platform rules: no secrets, signing keys or keystores in the repo. Keep them in a git-ignored `tools/` folder.
