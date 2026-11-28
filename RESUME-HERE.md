## Engine notes
1. To get a timer working you need to call it, `timer.start()` in `_ready()`.


## Current version
v0.0 (setup and scope). Nothing built yet. Next: step 1 below.

## Where are we now?
This project is a sequel to the first Survivor Arena FPS. The folder was copied from game 1, so it still carries game 1's git history and remote. `.claude/CLAUDE.md` is drafted and awaiting review (step 2). Everything carried over from game 1 is inspiration, not a standard.

## v0.0 plan of action
Versions follow `versioning.md`; the final step bumps to v0.1.0. v0.0 is setup and scope: no gameplay work. Steps that need a decision from the user stop and wait.

1. **Set up a new git repo** (v0.0.1) — detach from game 1's repo and start a clean one on `main`.
   - Source: user request.
   - Files: `.git/`, `.gitignore`, `.gitmodules` (listed by `ls` but unreadable; check it).
   - Verify: `git remote -v` shows none (or the new repo only); branch is `main`; first commit is clean; uncommitted game 1 edits are handled as the user decides.
   - Deps: user decides keep or discard game 1 history, new repo name and host, and the new token (`safety.md`).
2. **Review CLAUDE.md** (v0.0.2) — go through the project rules with the user and adjust.
   - Source: user request.
   - Files: `.claude/CLAUDE.md`.
   - Verify: user approves.
   - Deps: step 1 (so the Git section is final).
3. **Decide targets and renderer** (v0.0.3) — confirm Android and web, and the renderer each needs.
   - Source: user request.
   - Files: `project.godot`, `.claude/CLAUDE.md`.
   - Verify: decision recorded in a design doc. Note: Godot's web export needs the Compatibility renderer, and the project uses Mobile. Android FPS also needs touch controls.
   - Deps: none.
4. **Decide Godot access for Claude** (v0.0.4) — discuss whether Claude may run Godot, and in what mode.
   - Source: user request.
   - Files: `.claude/CLAUDE.md` (Running and testing), possibly a test harness choice.
   - Verify: decision recorded in `.claude/CLAUDE.md`.
   - Deps: step 2.
5. **Scope the game** (v0.0.5) — collect ideas into scoped design docs: game 1's feature list and carried-over fixes, plus new ideas.
   - Source: `docs/design_notes/0002-proposed_features.md` (working doc of unscoped ideas), "Updates that need to be made" below.
   - Files: `docs/design_notes/0003-*.md` onward (one design doc per scoped topic).
   - Verify: each idea is scoped (moved to its design doc) or marked "Decided not to include" with a reason in `0002-proposed_features.md`; user approves.
   - Deps: steps 3 and 4.
6. **Write the roadmap** (v0.0.6) — turn the approved scope into versions v0.1 and up.
   - Source: step 5 design docs.
   - Files: `docs/design_notes/0001-roadmap.md`.
   - Verify: every roadmap item points to a design doc; user approves.
   - Deps: step 5.
7. **Close v0.0** (v0.0.7) — set `config/version` in `project.godot`, replace this plan with the v0.1 plan, bump to v0.1.0.
   - Source: `versioning.md`.
   - Files: `project.godot`, `RESUME-HERE.md`, roadmap.
   - Verify: version reads the same everywhere; user approves.
   - Deps: step 6.

### Execution
Recommended: single session with fresh restarts. The steps are small, mostly conversation, and need the user's approval often.

- Group A (steps 1–2): repo and rules. Sequential.
- Group B (steps 3–4): platform and tooling decisions. Can run in either order after A.
- Group C (steps 5–6): scope and roadmap. Sequential, after B.
- Group D (step 7): close v0.0.

Status: ☐ A · ☐ B · ☐ C · ☐ D

## Updates that need to be made (carried over from game 1; triaged in step 5)
1. Fix movement engine so is uses shapecast instead of ray cast
2. Adjust aim. It is a bit off
3. If spawner has a mob under it do not spawn
4. Tweak mob death sound to align timing of sound and death
5. Add player death
	- Death annimation - camera points to the sky, gun moves out of frame
	- Trigger player death - 3 hits
