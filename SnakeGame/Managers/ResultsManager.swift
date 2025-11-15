import Foundation

class ResultsManager: ObservableObject {
    static let shared = ResultsManager()
    
    @Published var results: [GameResult] = []
    
    private let userDefaultsKey = "SnakesAndLaddersResults"
    
    private init() {
        loadResults()
    }
    
    func saveResult(_ result: GameResult) {
        results.append(result)
        saveToUserDefaults()
    }
    
    func clearResults() {
        results.removeAll()
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
    
    private func saveToUserDefaults() {
        if let encoded = try? JSONEncoder().encode(results) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    private func loadResults() {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey),
              let decodedResults = try? JSONDecoder().decode([GameResult].self, from: data) else { return }
        results = decodedResults
    }
}
