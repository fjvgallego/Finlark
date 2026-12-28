import DesignSystem
import SwiftUI

// Shown when the store can't be opened at launch.
public struct StoreUnavailableScreen: View {
    public init() {}

    public var body: some View {
        ContentUnavailableView {
            Label {
                Text("Finlark Can't Open Your Data", bundle: .module)
            } icon: {
                Image(systemName: "exclamationmark.triangle")
            }
        } description: {
            Text(
                """
                Your data hasn't been deleted. Make sure your iPhone has free storage, then open Finlark again. \
                If this keeps happening, check for an update in the App Store.
                """,
                bundle: .module
            )
        }
        .tintedBackdrop()
    }
}

#Preview("Light") {
    StoreUnavailableScreen()
}

#Preview("Dark") {
    StoreUnavailableScreen().preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    StoreUnavailableScreen().dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    StoreUnavailableScreen().environment(\.locale, Locale(identifier: "es"))
}
