import XCTest
@testable import PocketUtils

final class RuntimeTests: XCTestCase {
    func testEnvironment() {
        XCTAssertTrue(Runtime.isTests)
    }
}
