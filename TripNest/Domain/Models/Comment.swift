import Foundation

struct Comment: Identifiable {
    let id: String
    let userId: String
    let text: String
    let timestamp: TimeInterval
    
    init(id: String = UUID().uuidString,
         userId: String,
         text: String,
         timestamp: TimeInterval = Date().timeIntervalSince1970) {
        self.id = id
        self.userId = userId
        self.text = text
        self.timestamp = timestamp
    }
}
