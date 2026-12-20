import Foundation

// Datos de ejemplo para los #Preview (sin internet, sin imágenes).
enum SampleRecipes {
    static let all: [Recipe] = [
        Recipe(id: "52795", name: "Chicken Handi", category: "Chicken", area: "Indian", imageURL: nil,
               instructions: "Calienta el aceite, dora la cebolla, agrega el pollo y las especias y cocina a fuego lento.",
               ingredients: ["1.2 kg Chicken", "5 thinly sliced Onion", "2 finely chopped Tomatoes", "1 tsp Salt"]),
        Recipe(id: "52772", name: "Teriyaki Chicken Casserole", category: "Chicken", area: "Japanese", imageURL: nil,
               instructions: "Mezcla la salsa teriyaki, hornea el pollo con verduras y sirve con arroz.",
               ingredients: ["3/4 cup Soy Sauce", "1/2 cup Water", "2 Chicken Breasts"]),
        Recipe(id: "52940", name: "Brown Stew Chicken", category: "Chicken", area: "Jamaican", imageURL: nil,
               instructions: "Sazona el pollo, dóralo y cocínalo en su salsa con verduras.",
               ingredients: ["1 whole Chicken", "1 chopped Tomato", "2 chopped Onions"])
    ]
}
