import SwiftUI

@main
struct SnakesAndLaddersApp: App {
    var body: some Scene {
        WindowGroup {
            MainContentView()
        }
    }
}

struct MainContentView: View {
    @StateObject private var languageManager = LanguageManager()
    
    var body: some View {
        TabView {
            NavigationView {
                SettingsView()
            }
            .tabItem {
                Image(systemName: "gamecontroller")
                Text(LocalizedStrings.gameTab)
            }
            
            NavigationView {
                ResultsView()
            }
            .tabItem {
                Image(systemName: "chart.bar.doc.horizontal")
                Text(LocalizedStrings.resultsTab)
            }
        }
        .accentColor(.blue)
        .id(languageManager.currentLanguage)
    }
}
