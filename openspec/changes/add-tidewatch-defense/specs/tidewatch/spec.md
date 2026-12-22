## ADDED Requirements

### Requirement: Harbor defense

Tidewatch SHALL let the player build, earn pearls, recycle, pause, resume and restart on a four-lane board.

#### Scenario: Invalid build

- **WHEN** placement is outside the grid, occupied or unaffordable
- **THEN** the grid and balance stay unchanged

#### Scenario: Three tides

- **WHEN** the player repels all waves or the harbor runs out of lives
- **THEN** the result stays fixed until restart

### Requirement: Replay

The demo SHALL use a fixed simulation clock and a shared input route.

#### Scenario: Native replay

- **WHEN** the winning route is run in the VM and natively
- **THEN** the final state hashes agree and the player wins

#### Scenario: Window smoke

- **WHEN** the desktop demo plays a replay
- **THEN** the visible board uses the same simulation and exposes a nonblack frame for verification
