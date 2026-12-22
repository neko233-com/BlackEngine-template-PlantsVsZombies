## Context

pypvz is a Python/Pygame tower defense at 800x600 logical pixels and 50 Hz. The template must keep Wang as the only implementation language, use BlackEngine project conventions, and consume original pypvz imagery without redrawing.

## Goals / Non-Goals

- Goals: deterministic simulation, original asset fidelity, 1:1 native window, complete adventure flow, input responsiveness, system-language localization, headless-first verification.
- Non-Goals: audio playback, additional languages beyond zh-Hans/zh-Hant/en, pixel remakes or custom art.

## Decisions

- Reuse pypvz 800x600 coordinates, cell geometry, card layout, costs/cooldowns and crop tables directly.
- Keep the software canvas at 800x600 RGBA; scale blits in `Ink.wang`; optional display fit viewport in `window/src/Viewport.wang`.
- Decode indexed/RGB/RGBA PNGs through `src/PngLoad.wang` because BlackEngine's built-in PNG decoder only accepts RGBA.
- Cache decoded sheets explicitly in `Art.Store`; Wang AOT does not persist lazily initialized mutable globals.
- Use wang-gui v0.4.0 for the OpenGL window, event polling and texture readback, while the game remains playable headlessly.
- System UI culture resolves once at launch with `--lang` override; baked glyph masks come from the bundled DroidSansFallback.ttf.

## Risks / Trade-offs

- Several native Chinese images are overlaid with localized strips for other languages; visual polish is limited but functional.
- Audio is explicitly absent.
- GPU/window behavior is verified on macOS Apple M4 only; Windows/Linux remain unverified.
