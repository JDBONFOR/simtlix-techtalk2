import SwiftUI

struct HeroesListView: View {
    
    @StateObject var viewModel = HeroesViewModel()
    @State var darkMode: Bool = false
    
    var body: some View {
        ZStack(alignment: .center) {
            switch viewModel.state {
//            case .loading:
//                ProgressView()
            case .success, .loading:
                NavigationView {
                    List {
                        ForEach(viewModel.heroList, id: \.id) { hero in
                            NavigationLink(
                                destination: HeroDetailView(viewModel: HeroDetailViewModel(hero.id)),
                                label: {
                                    HeroListCellView(hero: hero)
                                })
                        }
                    }
                    .redacted(reason: viewModel.redactedReason)
                    .navigationBarTitle("Characters", displayMode: .automatic)
                    .navigationBarItems(trailing:
                        Button(action: {
                            darkMode.toggle()
                        }) {
                            Image(systemName: "switch.2")
                        }
                    )
                }
                .navigationViewStyle(StackNavigationViewStyle())
            case .error:
                EmptyView()
            }
        }
        .preferredColorScheme(darkMode ? .dark : .light)
        .onAppear {
            viewModel.getAllHeroes()
        }
    }
}

struct HeroesListView_Previews: PreviewProvider {
    static var previews: some View {
        HeroesListView()
    }
}
