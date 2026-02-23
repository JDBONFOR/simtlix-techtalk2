import Foundation

// MARK: - Hero
struct Hero: Codable {
    let id: Int
    let name: String
    let powerstats: Powerstats
    let biography: Biography
    let appearance: Appearance
    let work: Work
    let connections: Connections
    let images: HeroImage
    
    static let empty: Hero = {
        Hero(id: 1,
             name: "",
             powerstats: Powerstats(intelligence: 1, strength: 1, speed: 1, durability: 1, power: 1, combat: 1),
             biography: Biography(fullName: "", alterEgos: "", aliases: [], placeOfBirth: "", firstAppearance: "", alignment: "", publisher: ""),
             appearance: Appearance(gender: "", race: "", height: [], weight: [], eyeColor: "", hairColor: ""),
             work: Work(occupation: "", base: ""),
             connections: Connections(groupAffiliation: "", relatives: ""),
             images: HeroImage(url: ""))
    }()
}

// MARK: - Appearance
struct Appearance: Codable {
    let gender: String
    let race: String?
    let height, weight: [String]
    let eyeColor, hairColor: String
}

// MARK: - Biography
struct Biography: Codable {
    let fullName, alterEgos: String
    let aliases: [String]
    let placeOfBirth, firstAppearance, alignment: String
    let publisher: String?
    
    var fullname: String {
        return fullName.isEmpty ? "-" : fullName
    }
}

// MARK: - Connections
struct Connections: Codable {
    let groupAffiliation, relatives: String
}

// MARK: - Image
struct HeroImage: Codable {
    let url: String
    
    enum CodingKeys: String, CodingKey {
        case url = "lg"
    }
}

// MARK: - Powerstats
struct Powerstats: Codable {
    let intelligence, strength, speed, durability: Int
    let power, combat: Int
    
    var strengthPercent: Float {
        return Float(strength) / 100
    }
    
    var speedPercent: Float {
        return Float(speed) / 100
    }
    
    var intelligencePercent: Float {
        return Float(intelligence) / 100
    }
    
    var powerPercent: Float {
        return Float(power) / 100
    }
    
    var combatPercent: Float {
        return Float(combat) / 100
    }
    
    var durabilityPercent: Float {
        return Float(durability) / 100
    }
}

// MARK: - Work
struct Work: Codable {
    let occupation, base: String
}
