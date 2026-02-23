//
//  ClientResourcesTests.swift
//  SuperHeroAppTests
//

import XCTest
@testable import SuperHeroApp

final class ClientResourcesTests: XCTestCase {

    func testHeroesRequestURL() {
        let resource = ClientResources.hero(.heroes)
        let request = resource.request

        XCTAssertEqual(request.httpMethod, HTTPMethod.Get)
        XCTAssertNotNil(request.url)
        XCTAssertTrue(request.url?.absoluteString.contains(Constants.Server.baseUrl) == true)
        XCTAssertTrue(request.url?.absoluteString.contains("all.json") == true)
    }

    func testHeroByIdRequestURL() {
        let resource = ClientResources.hero(.hero(id: 42))
        let request = resource.request

        XCTAssertEqual(request.httpMethod, HTTPMethod.Get)
        XCTAssertTrue(request.url?.absoluteString.contains("42") == true)
        XCTAssertTrue(request.url?.absoluteString.contains(".json") == true)
    }

    func testRequestHeaders() {
        let resource = ClientResources.hero(.heroes)
        let request = resource.request

        XCTAssertEqual(request.value(forHTTPHeaderField: "Content-Type"), "application/json")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Accept"), "application/json")
    }
}
