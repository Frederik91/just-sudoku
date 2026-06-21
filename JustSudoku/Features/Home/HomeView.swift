import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                Spacer()

                VStack(spacing: 12) {
                    Text("Just Sudoku")
                        .font(.largeTitle.weight(.semibold))

                    Text("A quiet Sudoku app with no hints, no ads, and no interruptions.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                NavigationLink {
                    GameView()
                } label: {
                    Text("Start Sample Puzzle")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding(.horizontal, 32)

                NavigationLink {
                    SettingsView()
                } label: {
                    Text("Settings")
                        .font(.subheadline)
                }
                .foregroundStyle(.secondary)

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
}
