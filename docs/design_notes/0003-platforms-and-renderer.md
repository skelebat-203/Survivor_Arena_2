# Platforms and renderer

Decided in v0.0 step 3.

## Targets

| Platform | Priority | Notes |
|---|---|---|
| Android | Primary | Must also run on GrapheneOS, without Google Play Services. |
| Web | Nice to have | Needs the Compatibility renderer. |
| Desktop (Linux, Windows) | Nice to have | Native Godot export from the same project. No web container needed. |
| iOS | Out of scope | Needs a Mac and a paid Apple account. |

Desktop widens the audience, so it is included when it costs little.

## Renderer

Compatibility (OpenGL). It is the only renderer that supports Android, web and desktop from one project. Expect simpler visuals than the Mobile renderer. The switch from Mobile is a separate v0.0 step (see `RESUME-HERE.md`); no project files change before the setup is complete.

## Android support

- Support as many Android versions as possible, back to Godot's export minimum, and still support Android 17.
- Test devices: one phone on Android 12, one on GrapheneOS (Android 17).
- A feature may raise the minimum Android version only if all of these are done and recorded here:
  1. We tried to rework the feature so it runs on the older versions.
  2. We justified why keeping the feature is worth dropping the older versions.
  3. The user approved.
- The target SDK must be recent enough to run on Android 17. This depends on the Godot 4.7 export templates. Verify when the Android export is set up.

## GrapheneOS and Google Play Services

- No dependency on Google Play Services. Do not use Play Billing, Play Games, AdMob or Play Asset Delivery.
- Scores and saves are local only, in `user://`. Online leaderboards need a decision in scope (v0.0 step 5), since the Play Games option is ruled out.
- Declare only the Android permissions a feature needs. An offline game should need few or none. Check the export preset's permission list when the Android export is set up. No storage permission: saves use `user://`.
- Distribution that does not need Play Services: GitHub Releases APK, F-Droid, Accrescent. Store rules are in the global `android-release.md`.

## Input

Android needs on-screen controls (for example a move stick plus drag-to-look). Keyboard and mouse (web, desktop) and gamepad share the same input actions. Scoped in v0.0 step 5.

## Open items

- Min SDK and target SDK values: set when the Android export is configured.
- Exact permission list: set when the Android export is configured.
