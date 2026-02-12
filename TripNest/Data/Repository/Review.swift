import Foundation

struct Review: Identifiable, Codable {
    let id: String
    let userId: String
    let placeId: String
    let text: String
    let rating: Double
    let timestamp: Date
}
