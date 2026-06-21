import Foundation

struct SudokuPuzzle: Equatable {
    let id: String
    let difficulty: Difficulty
    let givens: [Int?]
    let solution: [Int]

    init(id: String, difficulty: Difficulty, givens: [Int?], solution: [Int]) {
        precondition(givens.count == 81)
        precondition(solution.count == 81)

        self.id = id
        self.difficulty = difficulty
        self.givens = givens
        self.solution = solution
    }
}

extension SudokuPuzzle {
    static let sample = SudokuPuzzle(
        id: "sample-easy-001",
        difficulty: .easy,
        givens: SudokuPuzzle.values(from: "530070000600195000098000060800060003400803001700020006060000280000419005000080079"),
        solution: SudokuPuzzle.values(from: "534678912672195348198342567859761423426853791713924856961537284287419635345286179").compactMap { $0 }
    )

    private static func values(from string: String) -> [Int?] {
        string.map { character in
            guard let value = Int(String(character)), value > 0 else {
                return nil
            }

            return value
        }
    }
}
