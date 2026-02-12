import Foundation
import FirebaseAuth
import Combine

final class CommentsViewModel: ObservableObject {
    
    @Published var comments: [Comment] = []
    @Published var newCommentText: String = ""
    @Published var errorMessage: String?
    
    private let repository = CommentsRepository()
    
    // MARK: - Start Observing Realtime Comments
    
    func startObserving(placeId: String) {
        repository.observeComments(for: placeId) { [weak self] comments in
            DispatchQueue.main.async {
                self?.comments = comments
            }
        }
    }
    
    // MARK: - Create
    
    func sendComment(placeId: String) {
        
        guard Auth.auth().currentUser != nil else {
            errorMessage = "User not authenticated"
            return
        }
        
        let trimmed = newCommentText.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        
        repository.addComment(text: trimmed, placeId: placeId)
        
        newCommentText = ""
    }
    
    // MARK: - Delete
    
    func deleteComment(placeId: String, comment: Comment) {
        repository.deleteComment(placeId: placeId, commentId: comment.id)
    }
    
    // MARK: - Update
    
    func updateComment(placeId: String, comment: Comment, newText: String) {
        
        let trimmed = newText.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        
        let updatedComment = Comment(
            id: comment.id,
            userId: comment.userId,
            text: trimmed,
            timestamp: Date().timeIntervalSince1970
        )
        
        repository.updateComment(placeId: placeId, comment: updatedComment)
    }
}

