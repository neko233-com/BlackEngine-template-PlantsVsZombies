## Context

Four lanes connect a harbor and an incoming fleet. The project owns all content.

## Goals / Non-Goals

Support a complete single-player session, keyboard shortcuts, pointer placement and deterministic regression tests. Network play and mobile packaging are out of scope.

## Decisions

World and Route own integer ticks, combat and a winning input tape. Game owns input and phase transitions. Ink, Reef and Sprites compose one reusable RGBA surface. BlackEngine main.scene defines the lane layout and grass colors. Event resolves pointer hits and Bmath interpolates projectiles. The host accumulates fractional ticks at 30 Hz. The BE scene shows the level layout for inspection.

## Risks / Trade-offs

The native host needs a graphics context. Keep simulation tests independent of the window and report the host used for readback.
