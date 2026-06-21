# High-Level Implementation Plan

## Technical Direction

Build Just Sudoku as a native iOS app using Swift and SwiftUI.

Initial assumptions:

- iPhone-only for MVP.
- No backend.
- No account system.
- No analytics SDK.
- Bundled local puzzle data.
- Local persistence only.

Recommended minimum target: iOS 17 or newer, unless there is a specific reason to support older devices.

## Proposed Project Structure

```text
JustSudoku/
  JustSudokuApp.swift
  Features/
    Home/
      HomeView.swift
    Game/
      GameView.swift
      GameViewModel.swift
      SudokuGridView.swift
      SudokuCellView.swift
      NumberPadView.swift
    Settings/
      SettingsView.swift
  Models/
    Difficulty.swift
    SudokuBoard.swift
    SudokuCell.swift
    SudokuPuzzle.swift
    SavedGame.swift
  Engine/
    PuzzleLoader.swift
    SudokuValidator.swift
  Persistence/
    SavedGameStore.swift
  Resources/
    puzzles.json
JustSudokuTests/
  PuzzleLoaderTests.swift
  SudokuValidatorTests.swift
```

This structure should stay flexible. We should keep files small enough to understand, but avoid over-architecting before the app exists.

## Phase 1: App Foundation

Goals:

- Create the SwiftUI iOS project.
- Add basic app entry point.
- Add home screen shell.
- Add game screen shell.
- Establish simple navigation between home and game.

Deliverables:

- App launches successfully in simulator.
- User can navigate to an empty game screen.
- Basic app name and bundle settings are in place.

## Phase 2: Core Data Models

Goals:

- Define puzzle, board, cell, notes, and difficulty models.
- Represent fixed givens separately from user-entered values.
- Represent pencil marks as a set of numbers per editable cell.

Key model concepts:

- `SudokuPuzzle`: immutable puzzle definition, including givens and solution.
- `SudokuBoard`: current playable board state.
- `SudokuCell`: one cell containing given value, user value, and notes.
- `Difficulty`: easy, medium, hard, expert.

Deliverables:

- Models compile.
- Unit tests cover basic board construction and editable/given cell behavior.

## Phase 3: Puzzle Loading

Goals:

- Add a bundled `puzzles.json` file.
- Load puzzles by difficulty.
- Select a puzzle for a new game.

Recommended MVP approach:

- Use a curated bundled puzzle bank.
- Store givens and solution for each puzzle.
- Avoid runtime generation until after the core app is usable.

Deliverables:

- App can load local puzzles.
- Tests verify puzzle decoding and basic data integrity.
- Each loaded puzzle has 81 givens/user slots and 81 solution values.

## Phase 4: Sudoku Validation

Goals:

- Detect whether the board is fully filled.
- Compare a completed board to the puzzle solution.
- Avoid per-move validation.

Validation rules:

- No warnings while entering values.
- No incorrect-cell highlighting.
- Completion check only when all editable cells are filled.

Deliverables:

- `SudokuValidator` can determine incomplete, complete-correct, and complete-incorrect states.
- Unit tests cover all validation outcomes.

## Phase 5: Game UI

Goals:

- Render the 9x9 grid.
- Show fixed givens distinctly from user entries.
- Support selected cell state.
- Add number pad input.
- Add erase.
- Add notes mode.

Interaction rules:

- Tapping a given cell selects it but does not allow editing.
- Tapping a number enters it into the selected editable cell.
- In notes mode, tapping a number toggles that note.
- Entering a final value clears notes for that cell.
- Erase clears user value or notes for editable cells.

Deliverables:

- User can solve a puzzle manually.
- Grid is usable on small and large iPhones.
- Given numbers cannot be changed.

## Phase 6: Persistence

Goals:

- Save the active puzzle state locally.
- Resume after app relaunch.
- Preserve user entries, notes, selected difficulty, and elapsed time if timer is included.

Recommended approach:

- Start with a small JSON-encoded saved game file or `UserDefaults` if state remains simple.
- Move to SwiftData only if persistence becomes more complex.

Deliverables:

- Closing and reopening the app restores the current puzzle.
- Starting a new puzzle replaces the saved active puzzle after confirmation.

## Phase 7: Home And New Game Flow

Goals:

- Provide a simple home screen.
- Let users continue an active puzzle.
- Let users start a new puzzle by difficulty.
- Confirm before replacing an unfinished puzzle.

Deliverables:

- Home screen has `Continue` when a saved puzzle exists.
- Home screen has `New Puzzle`.
- Difficulty selection starts a fresh puzzle.

## Phase 8: Completion Flow

Goals:

- Detect when the board is full.
- Validate against the solution.
- Show a restrained completion result.

Recommended behavior:

- If correct, show a simple success message.
- If incorrect, say the puzzle is not solved correctly yet.
- Do not identify wrong cells.

Deliverables:

- Correct completions are recognized.
- Incorrect full boards do not reveal specific mistakes.

## Phase 9: Settings And Polish

Goals:

- Add only settings that support the paper-like experience.
- Improve accessibility and layout.
- Support light and dark mode.

Possible MVP settings:

- Show or hide timer.
- Highlight selected row, column, and box.
- Highlight matching numbers.

Deliverables:

- Settings are persisted locally.
- VoiceOver labels exist for grid cells and controls.
- UI works on current common iPhone sizes.

## Phase 10: TestFlight Readiness

Goals:

- Prepare the app for real-device testing.
- Verify the product philosophy with a small group.

Checklist:

- Test new game flow.
- Test resume flow.
- Test notes mode.
- Test completion behavior.
- Test small iPhone layout.
- Test dark mode.
- Confirm there are no hints, warnings, ads, or tracking prompts.

Deliverables:

- TestFlight build.
- Short tester feedback list.
- Prioritized fixes before App Store submission.

## Early Risk Areas

- Grid touch handling can become fiddly on small screens.
- Notes need to be readable without cluttering the cell.
- Puzzle difficulty quality depends on the bundled puzzle bank.
- Completion validation must not accidentally become mistake assistance.
- Persistence should be reliable but not overbuilt.

## Recommended First Milestone

The first concrete milestone should be a playable local prototype:

- One hardcoded puzzle.
- 9x9 grid.
- Number entry.
- Erase.
- Notes mode.
- Completion check.

This will validate the core interaction before investing in puzzle banks, settings, and polish.
