import Foundation

protocol PlaceRepositoryProtocol {
    func fetchPlaces(limit: Int, offset: Int) async throws -> [Place]
    func searchPlaces(query: String) async throws -> [Place]
}

final class PlaceRepository: PlaceRepositoryProtocol {
    
    private let apiClient: APIClient
    private let localDataSource = CountryLocalDataSource()
    
    private var cachedCountries: [Place] = []
    
    init(apiClient: APIClient = .shared) {
        self.apiClient = apiClient
    }
    
    // MARK: - Load once (remote → cache → offline fallback)
    
    private func fetchAllIfNeeded() async throws {
        guard cachedCountries.isEmpty else { return }
        
        do {
            let remote = try await apiClient.fetchCountries()
            cachedCountries = remote
            localDataSource.saveCountries(remote)
        } catch {
            let local = localDataSource.fetchCountries()
            
            if !local.isEmpty {
                cachedCountries = local
            } else {
                throw error
            }
        }
    }
    
    // MARK: - Pagination (limit + offset)
    
    func fetchPlaces(limit: Int, offset: Int) async throws -> [Place] {
        
        try await fetchAllIfNeeded()
        
        guard offset < cachedCountries.count else {
            return []
        }
        
        let endIndex = min(offset + limit, cachedCountries.count)
        return Array(cachedCountries[offset..<endIndex])
    }
    
    // MARK: - Search (local filter)
    
    func searchPlaces(query: String) async throws -> [Place] {
        
        try await fetchAllIfNeeded()
        
        if query.isEmpty {
            return cachedCountries
        }
        
        return cachedCountries.filter {
            $0.name.lowercased().contains(query.lowercased())
        }
    }
}
