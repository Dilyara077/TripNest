import Foundation
import SwiftUI

struct RootView: View {
    
    @StateObject private var authVM =
        AuthViewModel(repository: FirebaseAuthRepository())
    
    var body: some View {
        
        if authVM.user != nil {
            
            TabView {
                
                ContentView(authViewModel: authVM)
                    .tabItem {
                        Label("Countries", systemImage: "globe")
                    }
                
                FavoritesView()
                    .tabItem {
                        Label("Favorites", systemImage: "heart")
                    }
            }
            
        } else {
            LoginView(viewModel: authVM)
        }
    }
}
