## Why

Replace the historical Tidewatch theme with a Wang + BlackEngine recreation of pypvz that uses the original assets, layout, timing and interactions.

## What Changes

- Delete every Tidewatch art, source, test, screenshot and document.
- Normalize the pypvz asset tree under `assets/art/` and bake the bundled font glyphs into `assets/type/`.
- Implement the deterministic 50 Hz simulation, 13 adventure levels, plant/zombie behaviours, wave spawning, lawn mowers and win/lose states in Wang.
- Implement the original 800x600 presentation with mouse/keyboard gameplay, localized menus, card chooser, pause modal and end screens in Simplified Chinese, Traditional Chinese and English.
- Provide a wang-gui OpenGL window with 1:1 logical mapping, resize fitting, fixed 50 Hz clock, and GPU texture readback smoke check.

## Capabilities

### Added Capabilities

- `pvz-template`: original-asset tower defense template, deterministic simulation, native presentation, input, localization and verification entrypoints.

## Impact

The project remains a standalone BlackEngine template with an optional `window/` GUI package pinned to wang-gui v0.4.0. No audio playback is included in this change.
