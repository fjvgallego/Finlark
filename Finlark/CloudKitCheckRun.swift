#if DEBUG
    import Foundation
    import Persistence
    import SwiftData
    import os

    // ADR-0012: the checks on the CloudKit development container (docs/technical/cloudkit-checks.md). Runs only in
    // debug builds started with -cloudKitCheckSeed or -cloudKitCheckReport (ADR-0007), on a store that syncs to the
    // development environment of the app's container.
    struct CloudKitCheckRun {
        private enum Mode {
            case seed
            case report
        }

        private static let containerIdentifier = "iCloud.com.fjvgallego.Finlark"
        private static let reports = 20
        private static let secondsBetweenReports: UInt64 = 15
        private static let logger = Logger(subsystem: "com.fjvgallego.Finlark", category: "CloudKitCheck")

        private let mode: Mode
        private let container: ModelContainer

        init?(arguments: [String]) {
            let mode: Mode? =
                if arguments.contains("-cloudKitCheckSeed") {
                    .seed
                } else if arguments.contains("-cloudKitCheckReport") {
                    .report
                } else {
                    nil
                }
            guard let mode else {
                return nil
            }
            do {
                self.container = try ModelContainer(
                    for: Schema(versionedSchema: SchemaV1.self),
                    migrationPlan: FinlarkMigrationPlan.self,
                    configurations: ModelConfiguration(cloudKitDatabase: .private(Self.containerIdentifier))
                )
            } catch {
                Self.logger.error(
                    "CloudKit check: the store didn't open: \(String(describing: error), privacy: .private)")
                return nil
            }
            self.mode = mode
        }

        // Reports every 15 seconds for 5 minutes, so a second device shows the sample split once it has synced.
        func run() async {
            if mode == .seed {
                do {
                    try CloudKitCheck.insertSampleSplit(into: container.mainContext, now: .now)
                    Self.logger.notice("CloudKit check: sample split saved")
                } catch {
                    Self.logger.error(
                        "CloudKit check: the sample split wasn't saved: \(String(describing: error), privacy: .private)"
                    )
                    return
                }
            }
            for _ in 0..<Self.reports {
                report()
                try? await Task.sleep(nanoseconds: Self.secondsBetweenReports * NSEC_PER_SEC)
            }
        }

        private func report() {
            do {
                guard let summary = try CloudKitCheck.summary(in: container.mainContext) else {
                    Self.logger.notice("CloudKit check: the sample split hasn't arrived yet")
                    return
                }
                Self.logger.notice(
                    """
                    CloudKit check: \(summary == .expected ? "PASSED" : "FAILED", privacy: .public) \
                    shares \(summary.shares), items \(summary.splitItems), people \(summary.people), \
                    repayments \(summary.repayments), \
                    shares per item \(summary.sharesPerItem.description, privacy: .public), \
                    items per share \(summary.itemsPerShare.description, privacy: .public), \
                    encrypted values match \(summary.encryptedValuesMatch)
                    """
                )
            } catch {
                Self.logger.error(
                    "CloudKit check: the store couldn't be read: \(String(describing: error), privacy: .private)")
            }
        }
    }
#endif
