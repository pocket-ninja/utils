//
//  Copyright © 2020 sroik. All rights reserved.
//

import XCTest
@testable import PocketUtils

class MathTests: XCTestCase {
    func testTimes() {
        var callCount = 0
        10.times { callCount += 1 }
        XCTAssertEqual(callCount, 10)
    }

    func testClamping() {
        XCTAssertEqual(10.clamped(from: 0, to: 5), 5)
        XCTAssertEqual((-10).clamped(from: 0, to: 5), 0)
        XCTAssertEqual(3.clamped(from: 0, to: 5), 3)
    }
    
    func testLerp() {
        XCTAssertEqual(lerp(from: -2, to: 2, time: 0.5), 0)
        XCTAssertEqual(lerp(from: -2, to: 2, time: 2), 6)
        
        XCTAssertEqual(lerp(from: 10, to: 0, time: 0.2), 8)
        XCTAssertEqual(lerp(from: 10, to: 0, time: 1), 0)
    }
    
    func testInverseLerp() {
        XCTAssertEqual(inverseLerp(from: -2, to: 2, value: 0), 0.5)
        XCTAssertEqual(inverseLerp(from: -2, to: 2, value: 6), 2)
        
        XCTAssertEqual(inverseLerp(from: 10, to: 0, value: 8), 0.2)
        XCTAssertEqual(inverseLerp(from: 10, to: 0, value: 0), 1)
    }

    func testUnitClamped() {
        XCTAssertEqual((-0.5).unitClamped, 0)
        XCTAssertEqual(0.3.unitClamped, 0.3)
        XCTAssertEqual(1.5.unitClamped, 1)
    }

    func testClampedInverseLerp() {
        XCTAssertEqual(clampedInverseLerp(from: -2, to: 2, value: 0), 0.5)
        XCTAssertEqual(clampedInverseLerp(from: -2, to: 2, value: 6), 1)
        XCTAssertEqual(clampedInverseLerp(from: -2, to: 2, value: -6), 0)

        XCTAssertEqual(clampedInverseLerp(from: 10, to: 0, value: 8), 0.2)
        XCTAssertEqual(clampedInverseLerp(from: 10, to: 0, value: 12), 0)
        XCTAssertEqual(clampedInverseLerp(from: 10, to: 0, value: -1), 1)
    }

    func testClampedInverseLerpWithEmptyRange() {
        XCTAssertEqual(clampedInverseLerp(from: 5, to: 5, value: 4), 0)
        XCTAssertEqual(clampedInverseLerp(from: 5, to: 5, value: 5), 0)
        XCTAssertEqual(clampedInverseLerp(from: 5, to: 5, value: 6), 0)
    }
}
