// ADR-0008: every pushed screen is a case. A route to a record will carry the record's stable ID.
public enum Route {
    case plan
    case categories
    case recurring

    // The tab `Router.open(_:)` selects for the route.
    var tab: AppTab {
        switch self {
        case .plan: .home
        case .categories, .recurring: .settings
        }
    }
}

extension Route: Hashable {}
