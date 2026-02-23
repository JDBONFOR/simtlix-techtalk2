//
//  HeroesListViewModelTests.swift
//  SuperHeroAppTests
//

import XCTest
@testable import SuperHeroApp

final class HeroesListViewModelTests: XCTestCase {

    func testInitialState() {
        let viewModel = HeroesViewModel()

        XCTAssertEqual(viewModel.state, .loading)
        XCTAssertTrue(viewModel.heroes.isEmpty)
    }

    func testHeroListWhenLoadingReturnsPlaceholders() {
        let viewModel = HeroesViewModel()
        XCTAssertEqual(viewModel.state, .loading)

        let list = viewModel.heroList
        XCTAssertEqual(list.count, 5)
        XCTAssertTrue(list.allSatisfy { $0.name.isEmpty && $0.id == 1 })
    }

    func testRedactedReasonWhenLoading() {
        let viewModel = HeroesViewModel()
        XCTAssertEqual(viewModel.redactedReason, .placeholder)
    }
}
