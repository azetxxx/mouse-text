# Omiigo Mouse MVP Spec

## Objective

Build a macOS-first prototype for text input using mouse gestures around the cursor.

## Core interaction

1. User activates input mode.
2. A floating overlay appears near the cursor.
3. Left side shows consonants on a curved column.
4. Right side shows vowels on a curved column.
5. User moves the cursor toward a target slot.
6. A highlighted slot represents the currently selected letter.
7. A commit action confirms the letter.
8. After commit, the overlay re-anchors around the new cursor position.

## Command gestures

- Fast move to the right: Space
- Fast move to bottom-right: Enter

## Layout rules

- Left side: consonants
- Right side: vowels
- Frequent letters closer to center
- Activation anchor should bias toward the right side of available screen space, leaving more room for leftward consonant movement
- Layout must adapt to screen boundaries

## MVP scope

### Included
- in-app prototype
- overlay geometry model
- letter slot placement
- gesture classification
- text buffer simulation
- debug rendering plan

### Excluded
- system-wide text injection
- global mouse button hook
- accessibility automation
- user-specific adaptive layout

## Suggested initial letter ordering

### Vowels
Near center priority:
- e
- a
- i
- o
- u

### Consonants
Near center priority:
- t
- n
- s
- r
- h
- l
- d

Outer slots:
- c
- m
- f
- w
- g
- p
- b
- v
- k
- x
- q
- j
- z
- y

## First milestone

A runnable macOS-targeted prototype with:
- data model for arcs and slots
- simulated cursor movement input
- gesture engine
- command detection
- text buffer output
