import Foundation
import FirebaseFirestore

// P03: documento de la colección "favorites" en Firestore
struct FavoriteRecipe: Identifiable, Codable {
    @DocumentID var id: String?
    let recipeId: String
let name: String
let category: String
let imageURL: String?
    let addedAt: Date

    init(recipe: Recipe, addedAt: Date = .now) {
        self.recipeId = recipe.id
    self.name = recipe.name
    self.category = recipe.category
    self.imageURL = recipe.imageURL?.absoluteString
        self.addedAt = addedAt
    }
}
