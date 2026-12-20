import SwiftUI

struct RecipeCard: View {
    let recipe: Recipe

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            RemoteImage(url: recipe.imageURL)
                .frame(height: 150)
                .clipShape(.rect(cornerRadius: 12))
            Text(recipe.name)
                .font(.headline)
                .lineLimit(2, reservesSpace: true)
            Text(recipe.category)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    RecipeCard(recipe: SampleRecipes.all[0])
        .frame(width: 170)
        .padding()
}
