import SwiftUI
import FirebaseCore

@main
struct TripNestApp: App {
    
    @StateObject private var authViewModel =
        AuthViewModel(repository: FirebaseAuthRepository())
    
    init() {
        configureFirebase()
    }
    
    var body: some Scene {
        WindowGroup {
            if authViewModel.user != nil {
                ContentView(authViewModel: authViewModel)
            } else {
                LoginView(viewModel: authViewModel)
            }

        }
    }
    
    private func configureFirebase() {
        guard
            let filePath = Bundle.main.path(
                forResource: "GoogleService-Info (1)",
                ofType: "plist"
            ),
            let options = FirebaseOptions(contentsOfFile: filePath)
        else {
            fatalError(" Firebase config file not found")
        }
        
        FirebaseApp.configure(options: options)
        print(" Firebase configured manually")
    }
}
