# omiigo-mouse

macOS-first prototype for gesture-based text entry around the cursor.

## Goal

A floating input UI appears near the cursor. Consonants are shown on the left arc, vowels on the right arc. The first MVP targets English letter layouts. The user selects letters through directional mouse movement. Fast gestures can trigger commands like Space and Enter.

## Current scope

This repository currently contains:
- MVP specification
- Swift Package setup
- architecture notes
- a first prototype skeleton for:
  - overlay state
  - letter layout
  - gesture classification
  - text buffer demo

## MVP constraints

Phase 1 targets an in-app prototype, not full system-wide text injection.

## Run

```bash
swift run
```
