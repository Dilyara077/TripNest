import Foundation

struct Favorite: Identifiable, Codable {
    let id: String
    let userId: String
    let placeId: String
    let createdAt: Date
}
