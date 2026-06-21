import Foundation

final class GameViewModel: ObservableObject {
    enum CompletionState: Equatable {
        case solved
        case incorrect
    }

    @Published private(set) var puzzle: SudokuPuzzle
    @Published var board: SudokuBoard
    @Published var selectedCellID: Int?
    @Published var isNotesMode = false
    @Published var completionState: CompletionState?

    private let validator = SudokuValidator()

    init(puzzle: SudokuPuzzle = .sample) {
        self.puzzle = puzzle
        self.board = SudokuBoard(puzzle: puzzle)
    }

    var selectedCell: SudokuCell? {
        guard let selectedCellID else { return nil }
        return board.cells.first { $0.id == selectedCellID }
    }

    func select(cell: SudokuCell) {
        selectedCellID = cell.id
    }

    func enter(_ value: Int) {
        guard let selectedCell else { return }

        if isNotesMode {
            board.toggleNote(value, row: selectedCell.row, column: selectedCell.column)
        } else if !selectedCell.isGiven, selectedCell.userValue == value {
            board.setValue(nil, row: selectedCell.row, column: selectedCell.column)
        } else {
            board.setValue(value, row: selectedCell.row, column: selectedCell.column)
        }

        checkCompletion()
    }

    func eraseSelectedCell() {
        guard let selectedCell else { return }

        board.erase(row: selectedCell.row, column: selectedCell.column)
        completionState = nil
    }

    func resetPuzzle() {
        board = SudokuBoard(puzzle: puzzle)
        selectedCellID = nil
        isNotesMode = false
        completionState = nil
    }

    func isRelatedToSelection(_ cell: SudokuCell) -> Bool {
        guard let selectedCell else { return false }

        return cell.row == selectedCell.row
            || cell.column == selectedCell.column
            || (cell.row / 3 == selectedCell.row / 3 && cell.column / 3 == selectedCell.column / 3)
    }

    private func checkCompletion() {
        switch validator.validate(board: board, puzzle: puzzle) {
        case .incomplete:
            completionState = nil
        case .solved:
            completionState = .solved
        case .incorrect:
            completionState = .incorrect
        }
    }
}
