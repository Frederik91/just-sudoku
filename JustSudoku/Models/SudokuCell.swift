import Foundation

struct SudokuCell: Identifiable, Equatable {
    let row: Int
    let column: Int
    let givenValue: Int?
    var userValue: Int?
    var notes: Set<Int>

    var id: Int { row * 9 + column }
    var value: Int? { givenValue ?? userValue }
    var isGiven: Bool { givenValue != nil }
}
