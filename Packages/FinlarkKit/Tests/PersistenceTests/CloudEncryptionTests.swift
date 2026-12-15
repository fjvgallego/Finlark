import SwiftData
import Testing

@testable import Persistence

struct CloudEncryptionTests {
    @Test("ADR-0017: every attribute is encrypted in iCloud")
    func encryptsEveryAttribute() {
        let schema = Schema(versionedSchema: SchemaV1.self)

        for entity in schema.entities {
            for attribute in entity.attributes {
                #expect(
                    attribute.options.contains(.allowsCloudEncryption),
                    "\(entity.name).\(attribute.name) isn't encrypted"
                )
            }
        }
    }
}
