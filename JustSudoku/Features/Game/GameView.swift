import SwiftUI

struct GameView: View {
    @StateObject private var viewModel = GameViewModel()

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 9)

    var body: some View {
        VStack(spacing: 20) {
            header

            LazyVGrid(columns: columns, spacing: 0) {
                ForEach(viewModel.board.cells) { cell in
                    SudokuCellView(
                        cell: cell,
                        isSelected: cell.id == viewModel.selectedCellID,
                        isHighlighted: viewModel.isRelatedToSelection(cell)
                    ) {
                        viewModel.select(cell: cell)
                    }
                }
            }
            .aspectRatio(1, contentMode: .fit)
            .overlay {
                SudokuGridLines()
                    .stroke(.primary, lineWidth: 1.4)
            }
            .padding(.horizontal)

            NumberPadView(
                isNotesMode: viewModel.isNotesMode,
                onNumberTap: viewModel.enter,
                onEraseTap: viewModel.eraseSelectedCell,
                onNotesModeTap: { viewModel.isNotesMode.toggle() }
            )

            Spacer()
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

private struct SudokuCellView: View {
    let cell: SudokuCell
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
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .aspectRatio(1, contentMode: .fit)
            .border(Color(.separator), width: 0.5)
        }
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

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 9)

    var body: some View {
        VStack(spacing: 16) {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(1...9, id: \.self) { value in
                    Button {
                        onNumberTap(value)
                    } label: {
                        Text(String(value))
                            .font(.title3.weight(.semibold).monospacedDigit())
                            .frame(maxWidth: .infinity, minHeight: 44)
                    }
                    .buttonStyle(.bordered)
                }
            }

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
