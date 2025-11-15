import Foundation

class GameManager: ObservableObject {
    @Published var currentPlayerIndex = 0
    @Published var players: [Player] = []
    @Published var gameBoard: GameBoard
    @Published var diceValue = 0
    @Published var gameOver = false
    @Published var winner: Player?
    @Published var moveHistory: [String] = []
    
    private let settings: GameSettings
    private var moveCount = 0
    
    init(settings: GameSettings) {
        self.settings = settings
        self.gameBoard = GameManager.generateBoard(size: settings.boardSize)
        self.players = GameManager.createPlayers(count: settings.numberOfPlayers, names: settings.playerNames)
    }
    
    static func generateBoard(size: Int) -> GameBoard {
        let totalFields = size * size
        var snakesAndLadders: [Int: Int] = [:]
        
        let forbiddenPositions = [1, totalFields]
        
        generateFeatures(
            for: &snakesAndLadders,
            type: .ladder,
            totalFields: totalFields,
            forbiddenPositions: forbiddenPositions,
            count: size
        )
        
        generateFeatures(
            for: &snakesAndLadders,
            type: .snake,
            totalFields: totalFields,
            forbiddenPositions: forbiddenPositions,
            count: size 
        )
        
        return GameBoard(size: size, snakesAndLadders: snakesAndLadders)
    }
    
    private enum FeatureType {
        case ladder, snake
    }
    
    private static func generateFeatures(
        for snakesAndLadders: inout [Int: Int],
        type: FeatureType,
        totalFields: Int,
        forbiddenPositions: [Int],
        count: Int
    ) {
        var featuresGenerated = 0
        let maxAttempts = count * 5
        
        let maxFeatures: Int
        switch totalFields {
        case 0...25:
            maxFeatures = min(count, 4)
        case 26...50:
            maxFeatures = min(count, 6)
        case 51...100:
            maxFeatures = min(count, 8)
        default:
            maxFeatures = min(count, 10)
        }
        
        for _ in 0..<maxAttempts where featuresGenerated < maxFeatures {
            let startPosition: Int
            let minOffset: Int
            let maxOffset: Int
            
            switch type {
            case .ladder:
                let maxStartPosition = min(totalFields * 2 / 3, totalFields - 5)
                startPosition = Int.random(in: 2...maxStartPosition)
                minOffset = min(3, totalFields - startPosition - 1)
                maxOffset = min(15, totalFields - startPosition)
            case .snake:

                let minStartPosition = max(totalFields / 3, 6)
                startPosition = Int.random(in: minStartPosition...(totalFields - 2))
                minOffset = max(-15, 1 - startPosition)
                maxOffset = -min(3, startPosition - 2)
            }
            
            guard startPosition > 1 && startPosition < totalFields,
                  !forbiddenPositions.contains(startPosition),
                  snakesAndLadders[startPosition] == nil,
                  
                  !hasNearbyFeatures(startPosition, in: snakesAndLadders, radius: 3)
            else {
                continue
            }
            
            let offset = type == .ladder ?
                Int.random(in: minOffset...maxOffset) :
                Int.random(in: minOffset...maxOffset)
            

            let endPosition = startPosition + offset
            
            guard endPosition > 1 && endPosition < totalFields,
                  endPosition != startPosition,
                  abs(offset) >= 3,
                  !forbiddenPositions.contains(endPosition),
                  snakesAndLadders[endPosition] == nil,
        
                  !hasNearbyFeatures(endPosition, in: snakesAndLadders, radius: 2)
            else {
                continue
            }
            

            var isValid = true
            for (existingStart, existingOffset) in snakesAndLadders {
                let existingEnd = existingStart + existingOffset

                if existingStart == endPosition ||
                   existingEnd == startPosition ||
                   existingStart == startPosition ||
                   existingEnd == endPosition {
                    isValid = false
                    break
                }
            }
            
            if isValid {
                snakesAndLadders[startPosition] = offset
                featuresGenerated += 1
            }
        }
    }


    private static func hasNearbyFeatures(_ position: Int, in snakesAndLadders: [Int: Int], radius: Int) -> Bool {
        for checkPos in max(1, position - radius)...min(position + radius, 100) {
            if snakesAndLadders[checkPos] != nil {
                return true
            }
        }
        return false
    }
    
    static func createPlayers(count: Int, names: [String]) -> [Player] {
        return (0..<count).map { index in
            Player(id: index + 1, position: 0, name: names[index])
        }
    }
    
    func rollDice() -> Int {
        return Int.random(in: 1...6)
    }
    
    func makeMove() {
        guard !gameOver else { return }
        
        let diceRoll = Int.random(in: 1...6)
        diceValue = diceRoll
        moveCount += 1
        
        var currentPlayer = players[currentPlayerIndex]
        let newPosition = currentPlayer.position + diceRoll
        
        if newPosition <= gameBoard.size * gameBoard.size {
            currentPlayer.position = newPosition
            
            if let specialMove = gameBoard.snakesAndLadders[newPosition] {
                let oldPosition = currentPlayer.position
                currentPlayer.position += specialMove
                
                if specialMove > 0 {
                    moveHistory.append("\(currentPlayer.name) climbed ladder from \(oldPosition) to \(currentPlayer.position)")
                } else {
                    moveHistory.append("\(currentPlayer.name) slid down snake from \(oldPosition) to \(currentPlayer.position)")
                }
            }
            
            players[currentPlayerIndex] = currentPlayer
            
            if currentPlayer.position == gameBoard.size * gameBoard.size {
                gameOver = true
                winner = currentPlayer
                moveHistory.append("🎉 \(currentPlayer.name) wins the game!")
                saveGameResult()
                return
            }
            
            moveHistory.append("\(currentPlayer.name) rolled \(diceRoll), moved to \(currentPlayer.position)")
        } else {
            moveHistory.append("\(currentPlayer.name) rolled \(diceRoll), needs exact number to win")
        }
        
        currentPlayerIndex = (currentPlayerIndex + 1) % players.count
    }
    
    func resetGame() {
        currentPlayerIndex = 0
        diceValue = 1
        gameOver = false
        winner = nil
        moveCount = 0
        moveHistory.removeAll()
        
        for i in 0..<players.count {
            players[i].position = 0
        }
        
        self.gameBoard = GameManager.generateBoard(size: settings.boardSize)
        
        moveHistory.append("New game started with \(players.count) players")
    }
    
    private func saveGameResult() {
        guard let winner = winner else { return }
        
        let result = GameResult(
            date: Date(),
            winner: winner.name,
            boardSize: settings.boardSize,
            numberOfPlayers: settings.numberOfPlayers,
            moves: moveCount
        )
        
        ResultsManager.shared.saveResult(result)
    }
}
