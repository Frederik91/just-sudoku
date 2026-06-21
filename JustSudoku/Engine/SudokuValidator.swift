import Foundation

enum SudokuValidationResult: Equatable {
    case incomplete
    case solved
    case incorrect
}

struct SudokuValidator {
    func validate(board: SudokuBoard, puzzle: SudokuPuzzle) -> SudokuValidationResult {
        var enteredValues: [Int] = []

        for cell in board.cells {
            guard let value = cell.value else {
                return .incomplete
            }

            enteredValues.append(value)
        }

        return enteredValues == puzzle.solution ? .solved : .incorrect
    }
}
