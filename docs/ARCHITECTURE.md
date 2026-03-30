# Architecture

## Modules

### InputModeController
Owns the state machine for activation, active input mode, selection, commit, and reset.

### CursorTracker
Tracks current cursor position, deltas, direction, and movement speed.

### LayoutEngine
Builds left and right arcs relative to an anchor point. Applies edge-aware placement bias.

### GestureResolver
Maps movement vectors into:
- consonant slot selection
- vowel slot selection
- Space command
- Enter command

### TextBufferController
Maintains composed output for the prototype.

## Rendering strategy

Phase 1 uses a local prototype representation.
Phase 2 can render via SwiftUI + AppKit overlay window.

## Platform strategy

- SwiftUI for app shell and visualization
- AppKit / Quartz for overlay windowing and event monitoring in later phases
