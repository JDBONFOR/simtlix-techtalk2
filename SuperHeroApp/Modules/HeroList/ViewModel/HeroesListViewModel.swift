import Foundation
import SwiftUI

enum StateType {
    case loading
    case success
    case error
}

final class HeroesViewModel: ObservableObject {
    @Published var heroes: [HeroListModel] = []
    @Published var state: StateType = .loading
    
    private var client = NetworkingProvider.shared
    
    func getAllHeroes() {
        client.fetchData(.hero(.heroes)) { [weak self] (result: [HeroListModel]?, error) in
            guard let self = self else { return }
            
            if let error = error {
                print(error)
                self.state = .error
            } else if let result = result {
                self.heroes = result
                self.state = .success
            }
        }        
    }
    
    var redactedReason: RedactionReasons {
        return state == .loading ? .placeholder : []
    }
    
    var heroList: [HeroListModel] {
        switch state {
        case .loading:
            return [HeroListModel.empty,
                    HeroListModel.empty,
                    HeroListModel.empty,
                    HeroListModel.empty,
                    HeroListModel.empty]
        case .success:
            return heroes
        case .error:
            return []
        }
    }
}
