//
//  UtilsTests.swift
//  SuperHeroAppTests
//

import XCTest
@testable import SuperHeroApp

final class UtilsTests: XCTestCase {

    func testFormateDateValid() {
        let input = "2021-08-28 12:00:00"
        let result = Utils.formateDate(input)
        XCTAssertFalse(result.isEmpty)
        XCTAssertTrue(result.contains("2021"))
    }

    func testFormateDateInvalid() {
        let result = Utils.formateDate("invalid-date")
        XCTAssertEqual(result, "")
    }

    func testFormateDateEmpty() {
        let result = Utils.formateDate("")
        XCTAssertEqual(result, "")
    }
}
