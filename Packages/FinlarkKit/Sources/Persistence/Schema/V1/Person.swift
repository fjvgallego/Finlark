import Foundation
import SwiftData

extension SchemaV1 {
    @Model
    public final class Person {
        public internal(set) var id = UUID()
        public internal(set) var createdAt = Date.distantPast
        @Attribute(.allowsCloudEncryption) public internal(set) var name = ""
        public internal(set) var isArchived = false

        @Relationship(deleteRule: .nullify, inverse: \Share.person)
        public internal(set) var shares: [Share]?

        init(id: UUID = UUID(), createdAt: Date, name: String) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
        }
    }
}

public typealias Person = SchemaV1.Person
