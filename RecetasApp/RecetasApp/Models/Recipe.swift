import Foundation

// Modelo que usa la app (ya listo: no lo modifiques).
struct Recipe: Identifiable, Hashable {
    let id: String
    let name: String
    let category: String
    let area: String           // país o región de origen
    let imageURL: URL?
    let instructions: String
    let ingredients: [String]  // por ejemplo "1 tsp Salt"
}
