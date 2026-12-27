import Domain
import SwiftUI

extension AppShellScreen {
    // ADR-0008: every modal is built here.
    struct SheetContent: View {
        let sheet: Sheet

        @Environment(\.dismiss) private var dismiss

        var body: some View {
            NavigationStack {
                Group {
                    switch sheet {
                    case .add(.expense):
                        PlaceholderScreen(title: Text("Add Expense", bundle: .module), systemImage: "arrow.up.right")
                    case .add(.income):
                        PlaceholderScreen(title: Text("Add Income", bundle: .module), systemImage: "arrow.down.left")
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(role: .close) { dismiss() }
                    }
                }
            }
        }
    }
}
