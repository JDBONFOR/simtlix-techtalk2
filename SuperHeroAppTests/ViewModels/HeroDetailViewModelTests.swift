//
//  HeroDetailViewModelTests.swift
//  SuperHeroAppTests
//

import XCTest
@testable import SuperHeroApp

final class HeroDetailViewModelTests: XCTestCase {

    func testInitialState() {
        let viewModel = HeroDetailViewModel(100)

        XCTAssertEqual(viewModel.state, .loading)
        XCTAssertNil(viewModel.hero)
    }

    func testInitStoresId() {
        let viewModel = HeroDetailViewModel(42)
        XCTAssertEqual(viewModel.id, 42)
    }

    func testHeroModelWhenLoadingReturnsEmpty() {
        let viewModel = HeroDetailViewModel(1)
        let model = viewModel.heroModel

        XCTAssertNotNil(model)
        XCTAssertEqual(model?.name, "")
        XCTAssertEqual(model?.id, 1)
    }

    func testRedactedReasonWhenLoading() {
        let viewModel = HeroDetailViewModel(1)
        XCTAssertEqual(viewModel.redactedReason, .placeholder)
    }
}
