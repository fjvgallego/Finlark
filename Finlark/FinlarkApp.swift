import Features
import SwiftUI

@main
struct FinlarkApp: App {
    #if DEBUG
        private let cloudKitCheck = CloudKitCheckRun(arguments: ProcessInfo.processInfo.arguments)
    #endif

    var body: some Scene {
        WindowGroup {
            RootScreen()
                #if DEBUG
                    .task {
                        await cloudKitCheck?.run()
                    }
                #endif
        }
    }
}
