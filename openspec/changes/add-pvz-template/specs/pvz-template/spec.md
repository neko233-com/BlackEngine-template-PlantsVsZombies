## ADDED Requirements

### Requirement: Original pypvz assets

The template SHALL render every visible character, card, background and screen using the normalized original pypvz asset tree, with no historical Tidewatch artwork.

#### Scenario: Historical art removed

- **WHEN** the worktree is inspected after the rebuild
- **THEN** Tidewatch art, source, tests and screenshots are absent
- **AND** pypvz assets exist under `assets/art/` with PascalCase normalized names

#### Scenario: Sun sprite loads

- **WHEN** a sun is alive during gameplay
- **THEN** the renderer draws the original Sun frame sheet without error

### Requirement: Native resolution and input mapping

The game SHALL use the upstream 800x600 logical canvas and 50 Hz fixed simulation, mapping window pointer coordinates to logical coordinates after aspect-fit scaling.

#### Scenario: Default window size

- **WHEN** the window client area measures 800x600
- **THEN** logical and client coordinates are identical
- **AND** clicking menu buttons, cards, lawn cells and suns invokes the matching action

#### Scenario: Drag placement

- **WHEN** the player holds the left button and drags a selected seed packet or shovel
- **THEN** hover coordinates track pointer movement and releasing on a valid target places or shovels

#### Scenario: Resized window

- **WHEN** the client is resized to another aspect ratio
- **THEN** the 800x600 canvas is letterboxed and input coordinates are remapped through the same fit

### Requirement: System language and localization

The game SHALL select Simplified Chinese, Traditional Chinese or English from the system UI culture unless a `--lang` override is supplied, and cover titles, menus, prompts and results with fallback to English.

#### Scenario: Chinese culture

- **WHEN** the system reports zh-CN, zh-Hans, zh-SG
- **THEN** Simplified Chinese is used
- **WHEN** the system reports zh-TW, zh-HK, zh-MO, zh-Hant
- **THEN** Traditional Chinese is used

#### Scenario: Unsupported culture

- **WHEN** the system reports an unsupported culture
- **THEN** English strings are used

### Requirement: Deterministic simulation

The simulation SHALL advance as a pure `(state, dt)` fixed 50 Hz step without wall clock or external randomness, reproducing identical hashes for identical input sequences and freezing after victory or defeat.

#### Scenario: Adventure levels build

- **WHEN** any of the 13 levels is created
- **THEN** its rows, cars, initial sun and wave list are valid

#### Scenario: Terminal state

- **WHEN** a level reaches victory or defeat
- **THEN** subsequent ticks do not change the state hash
