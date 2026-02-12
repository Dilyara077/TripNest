import Foundation

class APIClient {
    
    static let shared = APIClient()
    init() {}

    
    private let baseURL = "https://restcountries.com/v3.1"
    
    func fetchCountries() async throws -> [Place] {
        
        let urlString = "\(baseURL)/all?fields=name,cca3,region,flags"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        let decoded = try JSONDecoder().decode([CountryDTO].self, from: data)
        
        return decoded.map {
            Place(
                id: $0.cca3,
                name: $0.name.common,
                description: $0.region,
                imageURL: $0.flags?.png,
                gallery: nil,
                rating: nil
            )
        }

    }

    }

