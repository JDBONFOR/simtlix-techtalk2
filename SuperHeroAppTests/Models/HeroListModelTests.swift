//
//  HeroListModelTests.swift
//  SuperHeroAppTests
//

import XCTest
@testable import SuperHeroApp

final class HeroListModelTests: XCTestCase {

    func testDecodeHeroListModel() throws {
        let json = """
        {
            "id": 1,
            "name": "A-Bomb",
            "images": {
                "sm": "https://example.com/sm/1.jpg"
            }
        }
        """
        let data = json.data(using: .utf8)!
        let model = try JSONDecoder().decode(HeroListModel.self, from: data)

        XCTAssertEqual(model.id, 1)
        XCTAssertEqual(model.name, "A-Bomb")
        XCTAssertEqual(model.images.sm, "https://example.com/sm/1.jpg")
    }

    func testEmptyModel() {
        XCTAssertEqual(HeroListModel.empty.id, 1)
        XCTAssertEqual(HeroListModel.empty.name, "")
        XCTAssertEqual(HeroListModel.empty.images.sm, "")
    }
}
