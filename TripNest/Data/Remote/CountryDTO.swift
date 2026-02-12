import Foundation

struct CountryDTO: Codable {
    let name: Name
    let cca3: String
    let region: String?
    let flags: Flags?
    
    struct Name: Codable {
        let common: String
    }
    
    struct Flags: Codable {
        let png: String?
    }
}

