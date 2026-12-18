import Foundation

public struct PlKsefReceivedSyncDeclarationsResponse: Codable, Hashable, Sendable {
    public let state: PlKsefReceivedSyncDeclarationsResponseState
    public let from: Nullable<String>
    public let stored: Int64
    public let linked: Int64
    public let skipped: Int64
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        state: PlKsefReceivedSyncDeclarationsResponseState,
        from: Nullable<String>,
        stored: Int64,
        linked: Int64,
        skipped: Int64,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.state = state
        self.from = from
        self.stored = stored
        self.linked = linked
        self.skipped = skipped
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.state = try container.decode(PlKsefReceivedSyncDeclarationsResponseState.self, forKey: .state)
        self.from = try container.decode(Nullable<String>.self, forKey: .from)
        self.stored = try container.decode(Int64.self, forKey: .stored)
        self.linked = try container.decode(Int64.self, forKey: .linked)
        self.skipped = try container.decode(Int64.self, forKey: .skipped)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.state, forKey: .state)
        try container.encode(self.from, forKey: .from)
        try container.encode(self.stored, forKey: .stored)
        try container.encode(self.linked, forKey: .linked)
        try container.encode(self.skipped, forKey: .skipped)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case state
        case from
        case stored
        case linked
        case skipped
    }
}