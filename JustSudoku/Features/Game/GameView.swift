import SwiftUI

struct GameView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        VStack(spacing: 20) {
            header

            SudokuBoardView(viewModel: viewModel)
                .padding(.horizontal)

            NumberPadView(
                isNotesMode: viewModel.isNotesMode,
                onNumberTap: viewModel.enter,
                onEraseTap: viewModel.eraseSelectedCell,
                onNotesModeTap: { viewModel.isNotesMode.toggle() }
            )
        }
        .padding(.top, 24)
        .navigationTitle("Game")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Reset") {
                    viewModel.resetPuzzle()
                }
            }
        }
        .alert(item: completionAlertBinding) { alert in
            Alert(
                title: Text(alert.title),
                message: Text(alert.message),
                dismissButton: .default(Text("OK"))
            )
        }
    }

    private var header: some View {
        VStack(spacing: 4) {
            Text(viewModel.puzzle.difficulty.title)
                .font(.headline)

            Text("No hints. No mistake warnings. Fill it like paper.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal)
    }

    private var completionAlertBinding: Binding<CompletionAlert?> {
        Binding {
            guard let completionState = viewModel.completionState else { return nil }
            return CompletionAlert(state: completionState)
        } set: { newValue in
            if newValue == nil {
                viewModel.completionState = nil
            }
        }
    }
}

private struct SudokuBoardView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        GeometryReader { geometry in
            let boardSize = min(geometry.size.width, geometry.size.height)
            let cellSize = boardSize / 9

            ZStack(alignment: .topLeading) {
                ForEach(viewModel.board.cells) { cell in
                    SudokuCellView(
                        cell: cell,
                        size: cellSize,
                        isSelected: cell.id == viewModel.selectedCellID,
                        isHighlighted: viewModel.isRelatedToSelection(cell)
                    ) {
                        viewModel.select(cell: cell)
                    }
                    .position(
                        x: CGFloat(cell.column) * cellSize + cellSize / 2,
                        y: CGFloat(cell.row) * cellSize + cellSize / 2
                    )
                }

                SudokuGridLines()
                    .stroke(.primary, lineWidth: 1.4)
                    .frame(width: boardSize, height: boardSize)
            }
            .frame(width: boardSize, height: boardSize)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

private struct SudokuCellView: View {
    let cell: SudokuCell
    let size: CGFloat
    let isSelected: Bool
    let isHighlighted: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            ZStack {
                background

                if let value = cell.value {
                    Text(String(value))
                        .font(.title2.weight(cell.isGiven ? .semibold : .regular).monospacedDigit())
                        .foregroundStyle(cell.isGiven ? Color.primary : Color.blue)
                } else if !cell.notes.isEmpty {
                    notesView
                }
            }
            .frame(width: size, height: size)
            .clipped()
            .border(Color(.separator), width: 0.5)
        }
        .frame(width: size, height: size)
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
    }

    private var background: some View {
        Rectangle()
            .fill(backgroundColor)
    }

    private var backgroundColor: Color {
        if isSelected {
            return Color.blue.opacity(0.22)
        }

        if isHighlighted {
            return Color.blue.opacity(0.08)
        }

        return Color(.secondarySystemBackground)
    }

    private var notesView: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 0), count: 3), spacing: 0) {
            ForEach(1...9, id: \.self) { note in
                Text(cell.notes.contains(note) ? String(note) : "")
                    .font(.caption2.monospacedDigit())
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .padding(3)
    }

    private var accessibilityLabel: String {
        let position = "Row \(cell.row + 1), column \(cell.column + 1)"

        if let value = cell.value {
            return "\(position), \(cell.isGiven ? "given" : "entered") \(value)"
        }

        return "\(position), empty"
    }
}

private struct NumberPadView: View {
    let isNotesMode: Bool
    let onNumberTap: (Int) -> Void
    let onEraseTap: () -> Void
    let onNotesModeTap: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            numberRow(1...3)
            numberRow(4...6)
            numberRow(7...9)

            Spacer(minLength: 12)

            HStack(spacing: 12) {
                notesModeButton

                Button(role: .destructive) {
                    onEraseTap()
                } label: {
                    Text("Erase")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
            .controlSize(.large)
        }
        .padding(.horizontal)
        .padding(.bottom)
        .frame(maxHeight: .infinity, alignment: .top)
    }

    private func numberRow(_ values: ClosedRange<Int>) -> some View {
        HStack(spacing: 10) {
            ForEach(Array(values), id: \.self) { value in
                Button {
                    onNumberTap(value)
                } label: {
                    Text(String(value))
                        .font(.title.weight(.semibold).monospacedDigit())
                        .frame(maxWidth: .infinity, minHeight: 52)
                }
                .buttonStyle(.bordered)
            }
        }
    }

    @ViewBuilder
    private var notesModeButton: some View {
        if isNotesMode {
            Button {
                onNotesModeTap()
            } label: {
                Text("Notes On")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
        } else {
            Button {
                onNotesModeTap()
            } label: {
                Text("Notes")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
        }
    }
}

private struct CompletionAlert: Identifiable {
    let id: GameViewModel.CompletionState
    let title: String
    let message: String

    init(state: GameViewModel.CompletionState) {
        id = state

        switch state {
        case .solved:
            title = "Solved"
            message = "The puzzle is complete."
        case .incorrect:
            title = "Not Quite"
            message = "The grid is full, but the puzzle is not solved correctly yet. No cells are marked."
        }
    }
}

private struct SudokuGridLines: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let cellWidth = rect.width / 9
        let cellHeight = rect.height / 9

        for index in 0...9 where index % 3 == 0 {
            let x = CGFloat(index) * cellWidth
            path.move(to: CGPoint(x: x, y: rect.minY))
            path.addLine(to: CGPoint(x: x, y: rect.maxY))

            let y = CGFloat(index) * cellHeight
            path.move(to: CGPoint(x: rect.minX, y: y))
            path.addLine(to: CGPoint(x: rect.maxX, y: y))
        }

        return path
    }
}

#Preview {
    NavigationStack {
        GameView()
    }
}
