import Foundation

protocol AuthRepository {
    var currentUser: AppUser? { get }
    
    func signIn(email: String, password: String) async throws
    func signUp(email: String, password: String) async throws
    func signOut() throws
}
