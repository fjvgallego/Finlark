import Domain
import SwiftUI

extension AppShellScreen {
    // Temporary: stands in for quick add (HOM-007) until Home and History are built.
    struct AddExpenseButton: View {
        @Environment(Router.self) private var router

        var body: some View {
            Button {
                router.present(.add(.expense))
            } label: {
                Text("Add Expense", bundle: .module)
            }
            .buttonStyle(.glassProminent)
        }
    }
}
