import SwiftUI

struct SettingsView: View {
    var body: some View {
        Form {
            Section("Principles") {
                LabeledContent("Hints", value: "Never")
                LabeledContent("Mistake warnings", value: "Never")
                LabeledContent("Ads", value: "Never")
            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
