import SwiftUI

// ADR-0019: how a screen opens another screen. Rows add the shared row style for their look.
struct RouteButton<Label: View>: View {
    let route: Route
    @ViewBuilder let label: Label

    @Environment(Router.self) private var router

    var body: some View {
        Button {
            router.push(route)
        } label: {
            label
        }
    }
}

#if DEBUG
    #Preview("Light") {
        RouteButton(route: .plan) { Text("Plan", bundle: .module) }
            .environment(Router())
    }

    #Preview("Dark") {
        RouteButton(route: .plan) { Text("Plan", bundle: .module) }
            .environment(Router())
            .preferredColorScheme(.dark)
    }

    #Preview("Accessibility size") {
        RouteButton(route: .plan) { Text("Plan", bundle: .module) }
            .environment(Router())
            .dynamicTypeSize(.accessibility3)
    }

    #Preview("Spanish") {
        RouteButton(route: .plan) { Text("Plan", bundle: .module) }
            .environment(Router())
            .environment(\.locale, Locale(identifier: "es"))
    }
#endif
