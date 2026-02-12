import Foundation
import Combine

@MainActor
final class PlacesViewModel: ObservableObject {
    
    @Published var places: [Place] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    @Published var currentPage = 1
    @Published var totalPages = 1
    
    private let limit = 20
    private let repository = PlaceRepository()
    
    func loadPage(_ page: Int) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let offset = (page - 1) * limit
            let result = try await repository.fetchPlaces(limit: limit, offset: offset)
            
            places = result
            currentPage = page
            
            // считаем totalPages вручную
            let totalCount = try await repository.searchPlaces(query: "").count
            totalPages = Int(ceil(Double(totalCount) / Double(limit)))
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func nextPage() async {
        guard currentPage < totalPages else { return }
        await loadPage(currentPage + 1)
    }
    
    func previousPage() async {
        guard currentPage > 1 else { return }
        await loadPage(currentPage - 1)
    }
    
    func loadAllForFavorites() async {
        isLoading = true
        errorMessage = nil
        
        do {
            var all: [Place] = []
            var offset = 0
            let limit = 50
            
            while true {
                let chunk = try await repository.fetchPlaces(limit: limit, offset: offset)
                if chunk.isEmpty { break }
                all.append(contentsOf: chunk)
                offset += limit
            }
            
            places = all
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }


}

