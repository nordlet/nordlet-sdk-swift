import Foundation

public enum PlKsefReceivedSyncDeclarationsResponseState: String, Codable, Hashable, CaseIterable, Sendable {
    case started
    case pending
    case done
}