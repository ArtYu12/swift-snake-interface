import Foundation

struct Player {
    let id: Int
    var position: Int
    var name: String
}

struct GameSettings {
    let boardSize: Int
    let numberOfPlayers: Int
    let playerNames: [String]
}

struct GameBoard {
    let size: Int
    var snakesAndLadders: [Int: Int]
    var totalFields: Int { size * size }
}


struct GameResult: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let winner: String
    let boardSize: Int
    let numberOfPlayers: Int
    let moves: Int
}
