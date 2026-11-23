#if DEBUG
    import Foundation
    import SwiftData
    import Testing

    @testable import Persistence

    struct CloudKitCheckTests {
        @Test("ADR-0012: the CloudKit check's sample split reads back whole from the store")
        func sampleSplitReadsBack() throws {
            let container = try ModelContainer.inMemory()
            try CloudKitCheck.insertSampleSplit(into: ModelContext(container), now: Fixtures.createdAt)

            #expect(try CloudKitCheck.summary(in: container.mainContext) == .expected)
        }

        @Test("ADR-0012: the CloudKit check has no summary before the sample split arrives")
        func noSummaryBeforeSync() throws {
            let container = try ModelContainer.inMemory()

            #expect(try CloudKitCheck.summary(in: container.mainContext) == nil)
        }
    }
#endif
