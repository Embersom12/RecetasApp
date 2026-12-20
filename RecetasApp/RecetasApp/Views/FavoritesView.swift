import SwiftUI

struct FavoritesView: View {
    @State private var viewModel = FavoritesViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Cargando favoritas…")
            } else if let errorMessage = viewModel.errorMessage {
                ContentUnavailableView(
                    "Error en favoritas",
                    systemImage: "exclamationmark.triangle",
                    description: Text(errorMessage)
                )
            } else if viewModel.favorites.isEmpty {
                ContentUnavailableView(
                    "Sin favoritas aún",
                    systemImage: "heart.slash",
                    description: Text("Guarda una receta desde el detalle para verla aquí.")
                )
            } else {
                List(viewModel.favorites) { item in
                    HStack(spacing: 12) {
                        AsyncImage(url: item.imageURL.flatMap(URL.init)) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Color.secondary.opacity(0.2)
                        }
                        .frame(width: 64, height: 64)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.name)
                                .font(.headline)
                            Text(item.category)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Mis favoritas")
        .onAppear { viewModel.startListening() }
        .onDisappear { viewModel.stopListening() }
    }
}
