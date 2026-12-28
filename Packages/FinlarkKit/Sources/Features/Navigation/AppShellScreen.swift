import SwiftUI

// ADR-0008: the tab bar, with one navigation stack per tab, and the sheet the router presents.
struct AppShellScreen: View {
    @Environment(Router.self) private var router

    var body: some View {
        @Bindable var router = router

        TabView(selection: $router.selectedTab) {
            Tab(value: AppTab.home) {
                TabStack(tab: .home)
            } label: {
                Label {
                    Text("Home", bundle: .module)
                } icon: {
                    Image(systemName: "house")
                }
            }

            Tab(value: AppTab.history) {
                TabStack(tab: .history)
            } label: {
                Label {
                    Text("History", bundle: .module)
                } icon: {
                    Image(systemName: "clock.arrow.circlepath")
                }
            }

            Tab(value: AppTab.settings) {
                TabStack(tab: .settings)
            } label: {
                Label {
                    Text("Settings", bundle: .module)
                } icon: {
                    Image(systemName: "gearshape")
                }
            }
        }
        .tabBarMinimizeBehavior(.onScrollDown)
        .sheet(item: $router.presentedSheet) { SheetContent(sheet: $0) }
    }
}

#if DEBUG
    #Preview("Light") {
        PreviewStore(isOnboardingComplete: true) { AppShellScreen() }
    }

    #Preview("Dark") {
        PreviewStore(isOnboardingComplete: true) { AppShellScreen() }.preferredColorScheme(.dark)
    }

    #Preview("Accessibility size") {
        PreviewStore(isOnboardingComplete: true) { AppShellScreen() }.dynamicTypeSize(.accessibility3)
    }

    #Preview("Spanish") {
        PreviewStore(isOnboardingComplete: true) { AppShellScreen() }.environment(\.locale, Locale(identifier: "es"))
    }
#endif
