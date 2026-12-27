import SwiftData
import Testing

@testable import Persistence

struct CloudEncryptionTests {
    @Test("ADR-0017: every attribute is encrypted in iCloud")
    func encryptsEveryAttribute() {
        let unencrypted = Schema(versionedSchema: SchemaV1.self).entities.flatMap { entity in
            entity.attributes
                .filter { !$0.options.contains(.allowsCloudEncryption) }
                .map { "\(entity.name).\($0.name)" }
        }

        #expect(unencrypted.isEmpty, "Not encrypted: \(unencrypted)")
    }
}
