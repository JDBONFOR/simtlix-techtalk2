import Foundation

public class Constants {

    struct Server {
        static let baseUrl = "https://akabab.github.io/superhero-api"
        static let apiV1 = "/api"
        
        struct Path {
            static let heroes = "\(apiV1)/all.json"
            static let hero = "\(apiV1)/id"
        }
    }
}
