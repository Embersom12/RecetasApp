
import Foundation
import Observation
import FirebaseFirestore

@Observable
@MainActor
final class FavoritesViewModel {
    var favorites: [FavoriteRecipe] = []
    var isLoading: Bool = true
    var errorMessage: String?

    private let service: FavoritesService
    private var listener: ListenerRegistration?

    init(service: FavoritesService = FavoritesService()) {	
        self.service = service
    }

    func startListening() {
        stopListening()
        isLoading = true
        errorMessage = nil

        listener = service.listenFavorites { [weak self] result in
            Task { @MainActor in
                guard let self else { return }
                self.isLoading = false
                switch result {
                case .success(let items):
                    self.favorites = items
                    self.errorMessage = nil
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }

    func stopListening() {
        listener?.remove()
        listener = nil
    }
}
