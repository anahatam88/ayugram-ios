import XCTest
@testable import AyuGramCore

final class PrivacyPolicyTests: XCTestCase {
    func testDefaultPolicyAllowsPresenceEvents() {
        let policy = PrivacyPolicy()

        XCTAssertTrue(policy.permits(.readReceipt))
        XCTAssertTrue(policy.permits(.onlineStatus))
        XCTAssertTrue(policy.permits(.typingStatus))
    }

    func testGhostPolicyCanSuppressEveryPresenceEvent() {
        let policy = PrivacyPolicy(
            suppressReadReceipts: true,
            suppressOnlineStatus: true,
            suppressTypingStatus: true
        )

        XCTAssertFalse(policy.permits(.readReceipt))
        XCTAssertFalse(policy.permits(.onlineStatus))
        XCTAssertFalse(policy.permits(.typingStatus))
    }
}

