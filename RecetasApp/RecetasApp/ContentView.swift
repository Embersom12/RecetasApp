import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                RecipesView()
            }
            .tabItem {
                Label("Recetas", systemImage: "fork.knife")
            }
	
            NavigationStack {
                FavoritesView()
            }
            .tabItem {
                Label("Mis favoritas", systemImage: "heart.fill")
            }
        }
    }
}
