## 1. Assets and presentation

- [x] 1.1 Remove Tidewatch art/source/docs and install normalized original pypvz assets under `assets/art/`.
- [x] 1.2 Bake localized glyph masks into `assets/type/` and render at native 800x600.
- [x] 1.3 Implement menu, help, card chooser, day/night/pool gameplay, pause, victory/defeat and award screens.
- [x] 1.4 Optimize opaque background blits, 1:1 sprite blits and glyph sampling.

## 2. Simulation and controls

- [x] 2.1 Implement deterministic world step, 13 levels, waves, graves, sun, plants, zombies, bullets and cars.
- [x] 2.2 Implement mouse hover/click/right-click, drag placement, shovel, pause and keyboard shortcuts.
- [x] 2.3 Localize UI in zh-Hans, zh-Hant and en with system-language selection and override.

## 3. Native window and verification

- [x] 3.1 Implement wang-gui OpenGL window with fit mapping, 50 Hz clock, GPU capture and smoke mode.
- [x] 3.2 Add VM/native tests for world, controls, locale, presentation and viewport.
- [x] 3.3 Verify offline screenshots, 13-level render soak, native builds and GPU readback smoke on macOS.
- [ ] 3.4 Add pypvz audio playback and volume wiring (not implemented).
- [ ] 3.5 Verify Windows/Linux hosts and physical keyboard/mouse manually.
- [ ] 3.6 Complete a full manual playthrough of all 13 levels.
