import Foundation
import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage: String?
    @Published var user: AppUser?
    @Published var isLoading = false
    
    private let repository: AuthRepository
    
    init(repository: AuthRepository) {
        self.repository = repository
        self.user = repository.currentUser
    }
    
    var isAuthenticated: Bool {
        user != nil
    }
    
    func signIn() async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await repository.signIn(email: email, password: password)
            user = repository.currentUser
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func signUp() async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await repository.signUp(email: email, password: password)
            user = repository.currentUser
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func signOut() {
        do {
            try repository.signOut()
            user = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

