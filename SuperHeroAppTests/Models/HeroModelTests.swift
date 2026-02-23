//
//  HeroModelTests.swift
//  SuperHeroAppTests
//

import XCTest
@testable import SuperHeroApp

final class HeroModelTests: XCTestCase {

    func testDecodeHero() throws {
        let json = """
        {
            "id": 1,
            "name": "A-Bomb",
            "powerstats": {
                "intelligence": 38,
                "strength": 100,
                "speed": 17,
                "durability": 80,
                "power": 24,
                "combat": 64
            },
            "biography": {
                "fullName": "Richard Milhouse Jones",
                "alterEgos": "No alter egos found.",
                "aliases": ["Rick Jones"],
                "placeOfBirth": "Scarsdale, Arizona",
                "firstAppearance": "Hulk Vol 2 #2",
                "alignment": "good",
                "publisher": "Marvel Comics"
            },
            "appearance": {
                "gender": "Male",
                "race": "Human",
                "height": ["6'8", "203 cm"],
                "weight": ["980 lb", "441 kg"],
                "eyeColor": "Yellow",
                "hairColor": "No Hair"
            },
            "work": {
                "occupation": "Musician",
                "base": "-"
            },
            "connections": {
                "groupAffiliation": "Hulk Family",
                "relatives": "Marlo Chandler-Jones (wife)"
            },
            "images": {
                "lg": "https://example.com/lg/1.jpg"
            }
        }
        """
        let data = json.data(using: .utf8)!
        let hero = try JSONDecoder().decode(Hero.self, from: data)

        XCTAssertEqual(hero.id, 1)
        XCTAssertEqual(hero.name, "A-Bomb")
        XCTAssertEqual(hero.powerstats.strength, 100)
        XCTAssertEqual(hero.powerstats.strengthPercent, 1.0)
        XCTAssertEqual(hero.powerstats.intelligencePercent, 0.38)
        XCTAssertEqual(hero.biography.fullname, "Richard Milhouse Jones")
        XCTAssertEqual(hero.images.url, "https://example.com/lg/1.jpg")
    }

    func testBiographyFullnameWhenEmpty() {
        let json = """
        {"fullName":"","alterEgos":"","aliases":[],"placeOfBirth":"","firstAppearance":"","alignment":"","publisher":null}
        """
        let bio = try! JSONDecoder().decode(Biography.self, from: json.data(using: .utf8)!)
        XCTAssertEqual(bio.fullname, "-")
    }

    func testBiographyFullnameWhenNotEmpty() {
        let json = """
        {"fullName":"Bruce Wayne","alterEgos":"","aliases":[],"placeOfBirth":"","firstAppearance":"","alignment":"","publisher":null}
        """
        let bio = try! JSONDecoder().decode(Biography.self, from: json.data(using: .utf8)!)
        XCTAssertEqual(bio.fullname, "Bruce Wayne")
    }

    func testPowerstatsPercentValues() throws {
        let json = """
        {"intelligence":50,"strength":100,"speed":25,"durability":75,"power":0,"combat":10}
        """
        let stats = try JSONDecoder().decode(Powerstats.self, from: json.data(using: .utf8)!)
        XCTAssertEqual(stats.strengthPercent, 1.0)
        XCTAssertEqual(stats.speedPercent, 0.25)
        XCTAssertEqual(stats.intelligencePercent, 0.5)
        XCTAssertEqual(stats.durabilityPercent, 0.75)
        XCTAssertEqual(stats.powerPercent, 0.0)
        XCTAssertEqual(stats.combatPercent, 0.1)
    }

    func testHeroEmpty() {
        XCTAssertEqual(Hero.empty.id, 1)
        XCTAssertEqual(Hero.empty.name, "")
        XCTAssertEqual(Hero.empty.powerstats.strength, 1)
    }
}
