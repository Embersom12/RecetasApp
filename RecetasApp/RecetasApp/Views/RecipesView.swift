import SwiftUI

struct RecipesView: View {
    @State private var viewModel = RecipesViewModel()

    var body: some View {
        Group {
            switch viewModel.state {
            case .loading:
                ProgressView("Cargando recetas…")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

            case .error(let message):
                ContentUnavailableView {
                    Label("Error al cargar", systemImage: "wifi.exclamationmark")
                } description: {
                    Text(message)
                } actions: {
                    Button("Reintentar") {
                        Task { await viewModel.loadRecipes(query: viewModel.searchText) }
                    }
                    .buttonStyle(.borderedProminent)
                }

            case .loaded(let recipes):
                let filtered = filteredRecipes(recipes)
                if filtered.isEmpty {
                    ContentUnavailableView(
                        "Sin resultados",
                        systemImage: "magnifyingglass",
                        description: Text("Intenta con otro término de búsqueda.")
                    )
                } else {
                    List(filtered) { recipe in
                        NavigationLink(value: recipe) {
                            RecipeCard(recipe: recipe)
                        }
                    }
                    .listStyle(.plain)
                }
            }
        }
        .navigationTitle("Recetas")
        .navigationDestination(for: Recipe.self) { recipe in
            RecipeDetailView(recipe: recipe)
        }
        .searchable(text: $viewModel.searchText, prompt: "Buscar receta…")
        .onSubmit(of: .search) {
            Task { await viewModel.loadRecipes(query: viewModel.searchText) }
        }
        .task {
            if case .loading = viewModel.state {
                await viewModel.loadRecipes(query: "chicken")
            }
        }
    }

    private func filteredRecipes(_ recipes: [Recipe]) -> [Recipe] {
        let query = viewModel.searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return recipes }
        return recipes.filter {
            $0.name.localizedCaseInsensitiveContains(query) ||
            $0.category.localizedCaseInsensitiveContains(query)
        }
    }
}
