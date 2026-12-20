    # Recetas App · Evaluación final (EF) · Aula 1

    Proyecto base. Lee el enunciado y las instrucciones (Blackboard) antes de empezar.

    ## Antes del examen

    1. Agrega el `GoogleService-Info.plist` del proyecto de Firebase de tu equipo a la carpeta `RecetasApp` (bundle ID `pe.edu.cibertec.RecetasApp`).
    2. Abre `RecetasApp.xcodeproj` y espera a que Xcode descargue **firebase-ios-sdk 11.15.0**.
    3. Compila con ⌘B y ejecuta con ⌘R: la app debe abrir sin cerrarse.

    ## Ya viene listo (no lo modifiques)

    | Archivo | Qué hace |
    |---|---|
    | `RecetasAppApp.swift` | `FirebaseApp.configure()` |
    | `Models/Recipe.swift` | Modelo `Recipe` |
| `Models/RecipeDTO.swift` | DTOs de TheMealDB y `toRecipe()` |
| `Services/RecipeAPIService.swift` | `searchRecipes(query:) async throws -> [Recipe]` |
| `Data/SampleRecipes.swift` | Datos de ejemplo para los `#Preview` |
    | `firestore.rules` | Plantilla de reglas (P05) |

    API: [TheMealDB](https://www.themealdb.com/api.php), gratis y sin clave.

    ## Integrantes

    | Código | Apellidos y nombres |
   i202506075    Alvaro de Jesus Fernandez Llanos
   i202504353    Joaquin Andres Cordova Salvador        
   i201914305    Alvaro Sagastegui Uchuya


