import Foundation
import Observation

@Observable
@MainActor
final class RecipesViewModel {
    enum State {
        case loading
        case error(String)
        case loaded([Recipe])
    }

    var state: State = .loading
    var searchText: String = ""

    private let apiService: RecipeAPIService

    init(apiService: RecipeAPIService = RecipeAPIService()) {
        self.apiService = apiService
    }

    func loadRecipes(query: String = "chicken") async {
        state = .loading
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let queryToUse = trimmed.isEmpty ? "chicken" : trimmed

        do {
            let recipes = try await apiService.searchRecipes(query: queryToUse)
            state = .loaded(recipes)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
