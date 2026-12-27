import Domain
import Testing

@testable import Features

struct RouterTests {
    @Test(
        "ADR-0008: each route belongs to the tab it's pushed from",
        arguments: [(Route.plan, AppTab.home), (.categories, .settings), (.recurring, .settings)]
    )
    func routeTab(route: Route, tab: AppTab) {
        #expect(route.tab == tab)
    }

    @Test("ADR-0008: pushing a route adds it to the selected tab's stack only")
    func pushAddsToSelectedTab() {
        let router = Router()
        router.selectedTab = .settings
        router.push(.categories)
        router.push(.recurring)
        #expect(router.paths[.settings] == [.categories, .recurring])
        #expect(router.paths[.home] == [])
    }

    @Test("ADR-0008: opening a route selects its tab")
    func openSelectsTab() {
        let router = Router()
        router.open(.categories)
        #expect(router.selectedTab == .settings)
    }

    @Test("ADR-0008: opening a route replaces the screens already pushed on its tab")
    func openReplacesPath() {
        let router = Router()
        router.paths[.settings] = [.categories]
        router.open(.recurring)
        #expect(router.paths[.settings] == [.recurring])
    }

    @Test("ADR-0008: opening a route dismisses the presented sheet")
    func openDismissesSheet() {
        let router = Router()
        router.present(.add(.expense))
        router.open(.plan)
        #expect(router.presentedSheet == nil)
    }

    @Test("ADR-0008: opening a route leaves the other tabs' stacks as they were")
    func openKeepsOtherPaths() {
        let router = Router()
        router.paths[.home] = [.plan]
        router.open(.categories)
        #expect(router.paths[.home] == [.plan])
        #expect(router.paths[.history] == [])
    }
}
