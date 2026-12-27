import SwiftUI

extension AppShellScreen {
    struct TabStack: View {
        let tab: AppTab

        @Environment(Router.self) private var router

        var body: some View {
            @Bindable var router = router

            NavigationStack(path: $router.paths[tab]) {
                TabRoot(tab: tab)
                    .navigationDestination(for: Route.self) { RouteDestination(route: $0) }
            }
        }
    }
}
