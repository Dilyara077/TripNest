import Foundation
import FirebaseAuth

final class FirebaseAuthRepository: AuthRepository {
    
    var currentUser: AppUser? {
        guard let user = Auth.auth().currentUser else { return nil }
        return AppUser(id: user.uid, email: user.email)
    }
    
    func signIn(email: String, password: String) async throws {
        try await Auth.auth().signIn(withEmail: email, password: password)
    }
    
    func signUp(email: String, password: String) async throws {
        try await Auth.auth().createUser(withEmail: email, password: password)
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
}
