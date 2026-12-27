import Observation

// ADR-0008: owns the selected tab, one path per tab and the presented sheet.
@Observable
public final class Router {
    var selectedTab = AppTab.home
    var paths = TabPaths()
    var presentedSheet: Sheet?

    public init() {}

    func push(_ route: Route) {
        paths[selectedTab].append(route)
    }

    func present(_ sheet: Sheet) {
        presentedSheet = sheet
    }

    // ADR-0008: the single way in from outside the app, such as a notification tap.
    public func open(_ route: Route) {
        presentedSheet = nil
        selectedTab = route.tab
        paths[route.tab] = [route]
    }
}
