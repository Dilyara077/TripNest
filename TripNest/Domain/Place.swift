import Foundation

struct Place: Identifiable, Codable {
    let id: String
    let name: String
    let description: String?
    let imageURL: String?
    let gallery: [String]?
    let rating: Double?
}

