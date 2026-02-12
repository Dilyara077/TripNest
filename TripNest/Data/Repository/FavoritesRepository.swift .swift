import Foundation
import FirebaseDatabase
import FirebaseAuth

final class FavoritesRepository {

    private let ref = Database.database().reference()

    func observeFavorites(completion: @escaping ([String]) -> Void) {

        guard let userId = Auth.auth().currentUser?.uid else { return }

        ref.child("favorites")
            .child(userId)
            .observe(.value) { snapshot in

                var ids: [String] = []

                for child in snapshot.children {
                    if let snap = child as? DataSnapshot {
                        ids.append(snap.key)
                    }
                }

                completion(ids)
            }
    }

    func addFavorite(placeId: String) {
        guard let userId = Auth.auth().currentUser?.uid else { return }

        ref.child("favorites")
            .child(userId)
            .child(placeId)
            .setValue(true)
    }

    func removeFavorite(placeId: String) {
        guard let userId = Auth.auth().currentUser?.uid else { return }

        ref.child("favorites")
            .child(userId)
            .child(placeId)
            .removeValue()
    }
}
