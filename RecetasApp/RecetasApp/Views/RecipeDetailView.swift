import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe

    @State private var isFavorite = false
    @State private var isSaving = false
    @State private var feedbackMessage: String?

    private let favoritesService = FavoritesService()

    var body: some View {
        ScrollView {	
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: recipe.imageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        Rectangle()
                            .fill(.secondary.opacity(0.2))
                            .overlay(Image(systemName: "photo"))
                    default:
                        ProgressView()
                            .frame(maxWidth: .infinity)
                    }
                }
                .frame(height: 240)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Text(recipe.name)
                    .font(.title2.bold())

                HStack(spacing: 12) {
                    Label(recipe.category, systemImage: "fork.knife")
                    if !recipe.area.isEmpty {
                        Label(recipe.area, systemImage: "globe")
                    }
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)

                Button {
                    Task { await saveToFavorites() }
                } label: {
                    HStack {		
                        if isSaving {
                            ProgressView()
                        }
                        Text(isFavorite ? "En favoritas" : "Guardar en favoritas")
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(isFavorite || isSaving)

                if let feedbackMessage {
                    Text(feedbackMessage)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                if !recipe.ingredients.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Ingredientes")
                            .font(.headline)
                        ForEach(recipe.ingredients, id: \.self) { item in
                            Text("• \(item)")
                        }
                    }
                }	

                VStack(alignment: .leading, spacing: 8) {
                    Text("Preparación")
                        .font(.headline)
                    Text(recipe.instructions)
                }
            }
            .padding()
        }
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await checkFavoriteStatus()
        }
    }

    private func checkFavoriteStatus() async {
        isFavorite = (try? await favoritesService.isFavorite(recipeId: recipe.id)) ?? false
    }

    private func saveToFavorites() async {
        isSaving = true
        defer { isSaving = false }
        do {
            try await favoritesService.addFavorite(recipe)
            isFavorite = true
            feedbackMessage = "Guardada en Firestore."
        } catch {
            feedbackMessage = "No se pudo guardar: \(error.localizedDescription)"
        }
    }
}
