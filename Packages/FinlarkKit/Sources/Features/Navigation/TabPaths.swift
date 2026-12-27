// The screens pushed on each tab's stack, one path per tab (ADR-0008).
struct TabPaths {
    private var home: [Route] = []
    private var history: [Route] = []
    private var settings: [Route] = []

    subscript(tab: AppTab) -> [Route] {
        get {
            switch tab {
            case .home: home
            case .history: history
            case .settings: settings
            }
        }
        set {
            switch tab {
            case .home: home = newValue
            case .history: history = newValue
            case .settings: settings = newValue
            }
        }
    }
}
