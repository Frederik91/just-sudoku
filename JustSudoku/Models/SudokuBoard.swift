import Foundation

struct SudokuBoard: Equatable {
    var cells: [SudokuCell]

    init(puzzle: SudokuPuzzle) {
        cells = puzzle.givens.enumerated().map { index, given in
            SudokuCell(
                row: index / 9,
                column: index % 9,
                givenValue: given,
                userValue: nil,
                notes: []
            )
        }
    }

    func cell(row: Int, column: Int) -> SudokuCell {
        cells[index(row: row, column: column)]
    }

    mutating func setValue(_ value: Int?, row: Int, column: Int) {
        let cellIndex = index(row: row, column: column)
        guard !cells[cellIndex].isGiven else { return }

        cells[cellIndex].userValue = value

        if value != nil {
            cells[cellIndex].notes.removeAll()
        }
    }

    mutating func toggleNote(_ note: Int, row: Int, column: Int) {
        let cellIndex = index(row: row, column: column)
        guard !cells[cellIndex].isGiven, cells[cellIndex].userValue == nil else { return }

        if cells[cellIndex].notes.contains(note) {
            cells[cellIndex].notes.remove(note)
        } else {
            cells[cellIndex].notes.insert(note)
        }
    }

    mutating func erase(row: Int, column: Int) {
        let cellIndex = index(row: row, column: column)
        guard !cells[cellIndex].isGiven else { return }

        cells[cellIndex].userValue = nil
        cells[cellIndex].notes.removeAll()
    }

    private func index(row: Int, column: Int) -> Int {
        row * 9 + column
    }
}
