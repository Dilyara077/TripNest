import SwiftUI

struct LoginView: View {
    
    @ObservedObject var viewModel: AuthViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            
            Text("TripNest")
                .font(.largeTitle)
                .bold()
            
            VStack(spacing: 16) {
                
                TextField("Email", text: $viewModel.email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                
                SecureField("Password", text: $viewModel.password)
                    .textFieldStyle(.roundedBorder)
            }
            
            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
            }
            
            Button("Sign In") {
                Task {
                    await viewModel.signIn()
                }
            }
            .buttonStyle(.borderedProminent)
            
            Button("Create Account") {
                Task {
                    await viewModel.signUp()
                }
            }
        }
        .padding()
    }
}
