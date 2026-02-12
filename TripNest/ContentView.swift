import SwiftUI
import FirebaseAnalytics
import Kingfisher

struct ContentView: View {
    
    @ObservedObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = PlacesViewModel()
    
    var body: some View {
        NavigationStack {
            
            VStack {
                
                if viewModel.isLoading {
                    ProgressView("Loading countries...")
                }
                
                else if let error = viewModel.errorMessage {
                    VStack(spacing: 12) {
                        Text(error)
                            .foregroundColor(.red)
                        
                        Button("Retry") {
                            Task {
                                await viewModel.loadPage(1)
                            }
                        }
                    }
                }
                
                else {
                    
                    List(viewModel.places) { place in
                        
                        NavigationLink {
                            CountryDetailView(place: place)
                                .onAppear {
                                    Analytics.logEvent("country_opened", parameters: [
                                        "country_name": place.name
                                    ])
                                }
                        } label: {
                            
                            HStack(spacing: 12) {
                                
                                if let url = URL(string: place.imageURL ?? "") {
                                    KFImage(url)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 60, height: 40)
                                        .clipped()
                                } else {
                                    Color.gray.frame(width: 60, height: 40)
                                }
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(place.name)
                                        .font(.headline)
                                    
                                    Text(place.description ?? "")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                    
                    //  PAGE PAGINATION CONTROLS
                    
                    HStack(spacing: 20) {
                        
                        Button("Prev") {
                            Task {
                                await viewModel.previousPage()
                            }
                        }
                        .disabled(viewModel.currentPage == 1)
                        
                        Text("Page \(viewModel.currentPage) of \(viewModel.totalPages)")
                            .bold()
                        
                        Button("Next") {
                            Task {
                                await viewModel.nextPage()
                            }
                        }
                        .disabled(viewModel.currentPage == viewModel.totalPages)
                    }
                    .padding()
                }
            }
            .navigationTitle("TripNest")
            .toolbar {
                
                //  Favorites
                ToolbarItem(placement: .navigationBarLeading) {
                    NavigationLink(destination: FavoritesView()) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.red)
                    }
                }
                
                // Logout
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Logout") {
                        authViewModel.signOut()
                    }
                    .foregroundColor(.red)
                }
            }
        }
        .task {
            await viewModel.loadPage(1)
            Analytics.logEvent("countries_screen_opened", parameters: nil)
        }
    }
}
