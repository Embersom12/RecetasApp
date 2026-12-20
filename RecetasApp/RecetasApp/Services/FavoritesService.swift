import Foundation
import FirebaseFirestore

final class FavoritesService {
    private let db = Firestore.firestore()
    private let collectionName = "favorites"

    func isFavorite(recipeId: String) async throws -> Bool {
        let snapshot = try await db.collection(collectionName)
            .whereField("recipeId", isEqualTo: recipeId)
            .limit(to: 1)
            .getDocuments()
        return !snapshot.documents.isEmpty
    }

    func addFavorite(_ recipe: Recipe) async throws {
        if try await isFavorite(recipeId: recipe.id) {
            return
        }
        let favorite = FavoriteRecipe(recipe: recipe)
        _ = try db.collection(collectionName).addDocument(from: favorite)
    }

    func listenFavorites(
        onChange: @escaping (Result<[FavoriteRecipe], Error>) -> Void
    ) -> ListenerRegistration {
        db.collection(collectionName)
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    onChange(.failure(error))
                    return
                }
                guard let documents = snapshot?.documents else {
                    onChange(.success([]))
                    return
                }
                let items: [FavoriteRecipe] = documents.compactMap { doc in
                    try? doc.data(as: FavoriteRecipe.self)
                }
                onChange(.success(items))
            }
    }
}
