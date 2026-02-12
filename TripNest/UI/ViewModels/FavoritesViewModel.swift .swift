import Foundation
import Combine

final class FavoritesViewModel: ObservableObject {
    
    @Published var favoriteIds: [String] = []
    
    private let repository = FavoritesRepository()
    
    init() {
        startObserving()
    }
    
    private func startObserving() {
        repository.observeFavorites { [weak self] ids in
            DispatchQueue.main.async {
                self?.favoriteIds = ids
            }
        }
    }
    
    func toggleFavorite(placeId: String) {
        if favoriteIds.contains(placeId) {
            repository.removeFavorite(placeId: placeId)
        } else {
            repository.addFavorite(placeId: placeId)
        }
    }
    
    func isFavorite(_ placeId: String) -> Bool {
        favoriteIds.contains(placeId)
    }
}
