import Foundation
import SwiftUI

final class HeroDetailViewModel: ObservableObject {
    @Published var hero: Hero?
    @Published var state: StateType = .loading
    
    private var client = NetworkingProvider.shared
    var id: Int = 0
    
    init(_ id: Int) {
        self.id = id
    }
    
    func getHeroDetail() {
        client.fetchData(.hero(.hero(id: id))) { [weak self] (result: Hero?, error) in
            DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: {
                guard let self = self else { return }
                
                if let error = error {
                    print(error)
                    self.state = .error
                } else if let result = result {
                    self.hero = result
                    self.state = .success
                }
            })
        }
    }
    
    var redactedReason: RedactionReasons {
        return state == .loading ? .placeholder : []
    }
    
    var heroModel: Hero? {
        switch state {
        case .loading:
            return Hero.empty
        case .success:
            return hero
        case .error:
            return nil
        }
    }
}

