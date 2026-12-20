import Foundation

// Errores de la API con mensajes en español para mostrar al usuario.
enum APIError: LocalizedError {
    case invalidURL
    case offline
    case badStatus(Int)
    case decoding

    var errorDescription: String? {
        switch self {
        case .invalidURL: "La dirección de la API no es válida."
        case .offline: "No hay conexión a internet."
        case .badStatus(429): "Demasiadas consultas seguidas. Espera unos segundos y vuelve a intentar."
        case .badStatus(let code): "El servidor respondió con el código \(code)."
        case .decoding: "No se pudo leer la respuesta del servidor."
        }
    }
}

// Servicio que consulta TheMealDB (ya listo: no lo modifiques).
// Úsalo desde tu ViewModel:  let recipes = try await service.searchRecipes(query: "chicken")
struct RecipeAPIService {
    func searchRecipes(query: String) async throws -> [Recipe] {
        var components = URLComponents(string: "https://www.themealdb.com/api/json/v1/1/search.php")
        components?.queryItems = [URLQueryItem(name: "s", value: query)]
        guard let url = components?.url else { throw APIError.invalidURL }

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(from: url)
        } catch {
            throw APIError.offline
        }

        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw APIError.badStatus(http.statusCode)
        }

        do {
            let decoded = try JSONDecoder().decode(MealsResponse.self, from: data)
            return (decoded.meals ?? []).map { $0.toRecipe() }   // sin resultados: lista vacía
        } catch {
            throw APIError.decoding
        }
    }
}
