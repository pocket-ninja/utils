import XCTest
@testable import PocketUtils

final class TemplateTests: XCTestCase {
    func testEnvironment() {
        XCTAssertTrue(Environment.isTests)
    }
}
