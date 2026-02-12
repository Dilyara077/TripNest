import SwiftUI

struct FavoritesView: View {
    
    @StateObject private var favoritesVM = FavoritesViewModel()
    @StateObject private var placesVM = PlacesViewModel()
    
    var favoritePlaces: [Place] {
        placesVM.places.filter {
            favoritesVM.favoriteIds.contains($0.id)
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                
                if favoritePlaces.isEmpty {
                    Text("No favorites yet")
                        .foregroundColor(.gray)
                }
                
                ForEach(favoritePlaces) { place in
                    NavigationLink(destination: CountryDetailView(place: place)) {
                        HStack {
                            Text(place.name)
                            Spacer()
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
            .task {
                // 
                await placesVM.loadPage(1)
                
                
                
            }
        }
    }
}
