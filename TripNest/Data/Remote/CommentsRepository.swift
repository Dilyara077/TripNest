import Foundation
import FirebaseDatabase
import FirebaseAuth

final class CommentsRepository {
    
    private let db = Database.database().reference()
    
    func observeComments(for placeId: String,
                         onUpdate: @escaping ([Comment]) -> Void) {
        
        db.child("comments")
            .child(placeId)
            .observe(.value) { snapshot in
                
                var comments: [Comment] = []
                
                for child in snapshot.children {
                    if let snap = child as? DataSnapshot,
                       let dict = snap.value as? [String: Any],
                       let userId = dict["userId"] as? String,
                       let text = dict["text"] as? String,
                       let timestamp = dict["timestamp"] as? TimeInterval {
                        
                        let comment = Comment(
                            id: snap.key,
                            userId: userId,
                            text: text,
                            timestamp: timestamp
                        )
                        
                        comments.append(comment)
                    }
                }
                
                comments.sort { $0.timestamp < $1.timestamp }
                onUpdate(comments)
            }
    }
    
    func addComment(text: String, placeId: String) {
        
        guard let userId = Auth.auth().currentUser?.uid else { return }
        
        let commentRef = db.child("comments")
            .child(placeId)
            .childByAutoId()
        
        let data: [String: Any] = [
            "userId": userId,
            "text": text,
            "timestamp": Date().timeIntervalSince1970
        ]
        
        commentRef.setValue(data)
    }
    
    // DELETE
    func deleteComment(placeId: String, commentId: String) {
        db.child("comments")
            .child(placeId)
            .child(commentId)
            .removeValue()
    }
    
    // UPDATE
    func updateComment(placeId: String, comment: Comment) {
        let data: [String: Any] = [
            "text": comment.text,
            "timestamp": comment.timestamp
        ]
        
        db.child("comments")
            .child(placeId)
            .child(comment.id)
            .updateChildValues(data)
    }
}
