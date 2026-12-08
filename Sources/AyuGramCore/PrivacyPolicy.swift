public struct PrivacyPolicy: Codable, Equatable, Sendable {
    public var suppressReadReceipts: Bool
    public var suppressOnlineStatus: Bool
    public var suppressTypingStatus: Bool

    public init(
        suppressReadReceipts: Bool = false,
        suppressOnlineStatus: Bool = false,
        suppressTypingStatus: Bool = false
    ) {
        self.suppressReadReceipts = suppressReadReceipts
        self.suppressOnlineStatus = suppressOnlineStatus
        self.suppressTypingStatus = suppressTypingStatus
    }

    public func permits(_ event: OutgoingPresenceEvent) -> Bool {
        switch event {
        case .readReceipt:
            return !suppressReadReceipts
        case .onlineStatus:
            return !suppressOnlineStatus
        case .typingStatus:
            return !suppressTypingStatus
        }
    }
}

public enum OutgoingPresenceEvent: Sendable {
    case readReceipt
    case onlineStatus
    case typingStatus
}

