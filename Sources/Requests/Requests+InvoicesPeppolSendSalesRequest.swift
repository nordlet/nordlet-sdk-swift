import Foundation

extension Requests {
    public struct InvoicesPeppolSendSalesRequest: Codable, Hashable, Sendable {
        public let id: String
        /// The `sha256` that `sales/invoices/peppol-xml` returned for the approved file, as 64 hexadecimal characters
        public let expectedSha256: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            id: String,
            expectedSha256: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.id = id
            self.expectedSha256 = expectedSha256
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.id = try container.decode(String.self, forKey: .id)
            self.expectedSha256 = try container.decodeIfPresent(String.self, forKey: .expectedSha256)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.id, forKey: .id)
            try container.encodeIfPresent(self.expectedSha256, forKey: .expectedSha256)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case id
            case expectedSha256
        }
    }
}