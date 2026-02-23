//
//  ConstantsTests.swift
//  SuperHeroAppTests
//

import XCTest
@testable import SuperHeroApp

final class ConstantsTests: XCTestCase {

    func testServerBaseUrl() {
        XCTAssertEqual(Constants.Server.baseUrl, "https://akabab.github.io/superhero-api")
    }

    func testServerPathHeroes() {
        XCTAssertTrue(Constants.Server.Path.heroes.contains("all.json"))
    }

    func testServerPathHero() {
        XCTAssertTrue(Constants.Server.Path.hero.contains("id"))
    }
}
