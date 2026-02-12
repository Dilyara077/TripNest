import SwiftUI
import FirebaseAnalytics
import FirebaseAuth
import Kingfisher

struct CountryDetailView: View {
    
    let place: Place
    
    @StateObject private var commentsVM = CommentsViewModel()
    @StateObject private var favoritesVM = FavoritesViewModel()
    
    @State private var editingComment: Comment?
    @State private var editedText: String = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // MARK: - Main Image
                
                if let url = URL(string: place.imageURL ?? "") {
                    KFImage(url)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                } else {
                    Color.gray.frame(height: 200)
                }
                
                // MARK: - Gallery
                
                if let gallery = place.gallery {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(gallery, id: \.self) { imageUrl in
                                if let url = URL(string: imageUrl) {
                                    KFImage(url)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 200, height: 130)
                                        .clipped()
                                        .cornerRadius(10)
                                }
                            }
                        }
                    }
                }
                
                // MARK: - Title
                
                Text(place.name)
                    .font(.largeTitle)
                    .bold()
                
                Text(place.description ?? "")
                    .font(.title3)
                    .foregroundColor(.gray)
                
                Divider()
                
                // MARK: - Comments Section
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("Comments")
                        .font(.headline)
                    
                    if commentsVM.comments.isEmpty {
                        Text("No comments yet")
                            .foregroundColor(.gray)
                            .font(.subheadline)
                    }
                    
                    ForEach(commentsVM.comments) { comment in
                        
                        VStack(alignment: .leading, spacing: 4) {
                            
                            Text(comment.text)
                                .font(.body)
                            
                            Text(Date(timeIntervalSince1970: comment.timestamp),
                                 style: .time)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding(8)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                        .contextMenu {
                            
                            if comment.userId == Auth.auth().currentUser?.uid {
                                
                                Button("Edit") {
                                    editingComment = comment
                                    editedText = comment.text
                                }
                                
                                Button("Delete", role: .destructive) {
                                    commentsVM.deleteComment(placeId: place.id, comment: comment)
                                }
                            }
                        }
                    }
                    
                    // MARK: - Add Comment
                    
                    HStack {
                        TextField("Write comment...", text: $commentsVM.newCommentText)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                        
                        Button("Send") {
                            commentsVM.sendComment(placeId: place.id)
                        }
                        .disabled(commentsVM.newCommentText.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                    
                    if let error = commentsVM.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle(place.name)
        .navigationBarTitleDisplayMode(.inline)
        
        //  FAVORITES BUTTON
        
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    favoritesVM.toggleFavorite(placeId: place.id)
                } label: {
                    Image(systemName:
                            favoritesVM.isFavorite(place.id)
                            ? "heart.fill"
                            : "heart"
                    )
                    .foregroundColor(
                        favoritesVM.isFavorite(place.id)
                        ? .red
                        : .gray
                    )
                }
            }
        }
        
        .onAppear {
            commentsVM.startObserving(placeId: place.id)
            
            Analytics.logEvent("country_detail_opened", parameters: [
                "country_name": place.name
            ])
        }
        
        // MARK: - Edit Alert
        
        .alert("Edit Comment", isPresented: Binding(
            get: { editingComment != nil },
            set: { if !$0 { editingComment = nil } }
        )) {
            
            TextField("Edit text", text: $editedText)
            
            Button("Save") {
                if let comment = editingComment {
                    commentsVM.updateComment(
                        placeId: place.id,
                        comment: comment,
                        newText: editedText
                    )
                }
                editingComment = nil
            }
            
            Button("Cancel", role: .cancel) {
                editingComment = nil
            }
        }
    }
}
