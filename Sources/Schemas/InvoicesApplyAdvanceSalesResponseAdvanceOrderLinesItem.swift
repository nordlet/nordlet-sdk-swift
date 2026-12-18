import Foundation

public struct InvoicesApplyAdvanceSalesResponseAdvanceOrderLinesItem: Codable, Hashable, Sendable {
    public let description: String
    public let unit: String?
    public let quantity: String?
    public let unitPriceExclVat: String?
    public let netAmount: String
    public let vatAmount: String
    public let vatClassifierCode: String?
    public let vatRatePercent: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        description: String,
        unit: String? = nil,
        quantity: String? = nil,
        unitPriceExclVat: String? = nil,
        netAmount: String,
        vatAmount: String,
        vatClassifierCode: String? = nil,
        vatRatePercent: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.description = description
        self.unit = unit
        self.quantity = quantity
        self.unitPriceExclVat = unitPriceExclVat
        self.netAmount = netAmount
        self.vatAmount = vatAmount
        self.vatClassifierCode = vatClassifierCode
        self.vatRatePercent = vatRatePercent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.description = try container.decode(String.self, forKey: .description)
        self.unit = try container.decodeIfPresent(String.self, forKey: .unit)
        self.quantity = try container.decodeIfPresent(String.self, forKey: .quantity)
        self.unitPriceExclVat = try container.decodeIfPresent(String.self, forKey: .unitPriceExclVat)
        self.netAmount = try container.decode(String.self, forKey: .netAmount)
        self.vatAmount = try container.decode(String.self, forKey: .vatAmount)
        self.vatClassifierCode = try container.decodeIfPresent(String.self, forKey: .vatClassifierCode)
        self.vatRatePercent = try container.decodeIfPresent(String.self, forKey: .vatRatePercent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.description, forKey: .description)
        try container.encodeIfPresent(self.unit, forKey: .unit)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.unitPriceExclVat, forKey: .unitPriceExclVat)
        try container.encode(self.netAmount, forKey: .netAmount)
        try container.encode(self.vatAmount, forKey: .vatAmount)
        try container.encodeIfPresent(self.vatClassifierCode, forKey: .vatClassifierCode)
        try container.encodeIfPresent(self.vatRatePercent, forKey: .vatRatePercent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case description
        case unit
        case quantity
        case unitPriceExclVat
        case netAmount
        case vatAmount
        case vatClassifierCode
        case vatRatePercent
    }
}