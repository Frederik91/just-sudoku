# Just Sudoku

Just Sudoku is a minimal iPhone Sudoku app focused on a paper-like solving experience: no ads, no hints, and no mistake warnings.

## Current State

The project is a fresh SwiftUI iOS foundation with a simple `Hello Sudoku` flow:

- Home screen.
- Game placeholder with a 9x9 Sudoku-style grid.
- Settings placeholder that records the core product principles.
- Initial folders for features, models, engine, and persistence.

## Open The App

Open `JustSudoku.xcodeproj` in Xcode and run the `JustSudoku` scheme on an iPhone simulator.

If command-line builds fail with `xcode-select` pointing to Command Line Tools, select a full Xcode installation:

```sh
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
```

If Xcode reports that the iOS platform is not installed, open Xcode and install the iOS platform/runtime from Xcode Settings > Components. The command-line build needs an eligible iOS or iOS Simulator destination.

## Verification

The project currently has a shared `JustSudoku` scheme. Basic project validation can be run with:

```sh
xcodebuild -list -project JustSudoku.xcodeproj
plutil -lint JustSudoku.xcodeproj/project.pbxproj
```

## Docs

- `docs/vision.md`
- `docs/implementation-plan.md`
