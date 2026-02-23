import Foundation

struct HeroListModel: Codable {
    let id: Int
    let name: String
    let images: HeroListImage
    
    enum CodingKeys: String, CodingKey {
        case id, name, images
    }
    
    static let empty: HeroListModel = {
        HeroListModel(id: 1, name: "", images: HeroListImage(sm: ""))
    }()
}

struct HeroListImage: Codable {
    let sm: String
}
