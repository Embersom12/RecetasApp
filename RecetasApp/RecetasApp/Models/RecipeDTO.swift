import Foundation

// DTOs de la API de TheMealDB (ya listos: no los modifiques).
// GET https://www.themealdb.com/api/json/v1/1/search.php?s=chicken
// Respuesta: { "meals": [ { "idMeal": "52795", "strMeal": "Chicken Handi", ... } ] }
// Si no hay resultados: { "meals": null }

struct MealsResponse: Decodable {
    let meals: [MealDTO]?
}

struct MealDTO: Decodable {
    let idMeal: String
    let strMeal: String
    let strCategory: String?
    let strArea: String?
    let strInstructions: String?
    let strMealThumb: String?

    // TheMealDB manda los ingredientes en 20 campos sueltos:
    // strIngredient1 … strIngredient20 y strMeasure1 … strMeasure20
    let ingredients: [String]

    private struct AnyKey: CodingKey {
        var stringValue: String
        var intValue: Int? { nil }
        init(_ string: String) { stringValue = string }
        init?(stringValue: String) { self.stringValue = stringValue }
        init?(intValue: Int) { nil }
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: AnyKey.self)
        idMeal = try container.decode(String.self, forKey: AnyKey("idMeal"))
        strMeal = try container.decode(String.self, forKey: AnyKey("strMeal"))
        strCategory = try container.decodeIfPresent(String.self, forKey: AnyKey("strCategory"))
        strArea = try container.decodeIfPresent(String.self, forKey: AnyKey("strArea"))
        strInstructions = try container.decodeIfPresent(String.self, forKey: AnyKey("strInstructions"))
        strMealThumb = try container.decodeIfPresent(String.self, forKey: AnyKey("strMealThumb"))

        var list: [String] = []
        for number in 1...20 {
            let name = (try? container.decodeIfPresent(String.self, forKey: AnyKey("strIngredient\(number)"))) ?? nil
            let measure = (try? container.decodeIfPresent(String.self, forKey: AnyKey("strMeasure\(number)"))) ?? nil
            let cleanName = (name ?? "").trimmingCharacters(in: .whitespaces)
            guard !cleanName.isEmpty else { continue }
            let cleanMeasure = (measure ?? "").trimmingCharacters(in: .whitespaces)
            list.append(cleanMeasure.isEmpty ? cleanName : "\(cleanMeasure) \(cleanName)")
        }
        ingredients = list
    }

    // DTO → modelo de la app
    func toRecipe() -> Recipe {
        Recipe(
            id: idMeal,
            name: strMeal,
            category: strCategory ?? "Sin categoría",
            area: strArea ?? "—",
            imageURL: strMealThumb.flatMap(URL.init(string:)),
            instructions: (strInstructions ?? "Sin instrucciones.").trimmingCharacters(in: .whitespacesAndNewlines),
            ingredients: ingredients
        )
    }
}
