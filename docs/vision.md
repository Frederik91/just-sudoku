# Just Sudoku Vision

## Purpose

Just Sudoku is a bare-minimum iPhone Sudoku app for people who want a digital alternative to a paper puzzle.

Most Sudoku apps are either expensive, full of ads, or built around assistance features that change the experience: mistake warnings, hints, auto-correction, lives, coins, streaks, and other game mechanics. Just Sudoku should deliberately avoid that.

The app should feel calm, private, and honest. It should give the player a puzzle, a grid, a number pad, and pencil marks. Nothing more than needed.

## Product Principles

1. No ads.
2. No subscriptions.
3. No hints.
4. No mistake warnings while solving.
5. No gamified pressure.
6. No accounts.
7. No unnecessary tracking.
8. Fast launch, simple controls, readable grid.

## Target User

The target user is someone who already enjoys Sudoku and wants the experience of paper without carrying a book or newspaper.

They do not want the app to teach them, correct them, interrupt them, or nudge them toward purchases. They want a clean puzzle and the freedom to solve it themselves.

## Core Experience

The user opens the app, starts or resumes a puzzle, and solves it manually.

The app supports:

- A 9x9 Sudoku grid.
- Fixed given numbers.
- User-entered answers.
- Pencil notes.
- Erasing.
- Selecting cells.
- Starting a new puzzle by difficulty.
- Resuming an unfinished puzzle.

The app does not warn the user when an entered number is wrong. Validation should only happen when the puzzle is complete, or through an explicit final check if we later decide to support that.

## MVP Scope

The first version should include:

- iPhone-only SwiftUI app.
- Bundled puzzle bank.
- Difficulty selection: easy, medium, hard, expert.
- Main game screen with grid and number pad.
- Pencil mark mode.
- Auto-save current puzzle state.
- Resume current puzzle.
- Completion detection.
- Basic settings for visual preferences only.
- Light and dark mode support.

## Explicit Non-Goals For MVP

The first version should not include:

- Hints.
- Mistake highlighting.
- Auto notes.
- Candidate elimination.
- Lives, coins, streak rewards, boosters, or score systems.
- Ads.
- Accounts.
- Online sync.
- Leaderboards.
- Daily challenge infrastructure.
- Runtime puzzle generation unless bundled puzzles become a blocker.

## Validation Philosophy

The app should preserve the paper-like solving experience.

During play, the app should accept user input without judging it. A wrong number is treated the same as it would be on paper: it is just what the player wrote down.

Recommended MVP behavior:

- Do not validate individual moves.
- Do not show conflicts as errors.
- When the board is completely filled, compare against the solution.
- If correct, show a simple completion message.
- If incorrect, tell the user the puzzle is not complete correctly, without identifying the wrong cells.

## Design Direction

The design should be quiet and practical.

Desired qualities:

- Paper-like, not arcade-like.
- Strong readable grid.
- Clear 3x3 box boundaries.
- Large tappable controls.
- Minimal animations.
- No noisy colors.
- No intrusive modals.

The app should feel more like a notebook than a mobile game.

## Monetization Direction

The product should avoid ads and subscriptions permanently.

Preferred options:

- Free at launch.
- Optional tip jar later.
- Or a one-time paid app if we decide the project needs direct revenue.

Any monetization should preserve the full solving experience without locking core functionality.

## Success Criteria

The MVP succeeds if:

- A user can start and finish a Sudoku puzzle comfortably on an iPhone.
- The app never interrupts solving with hints, warnings, ads, or pressure.
- Puzzle state survives closing and reopening the app.
- The interface is clear on small and large iPhones.
- The codebase is simple enough to maintain as a small independent app.
