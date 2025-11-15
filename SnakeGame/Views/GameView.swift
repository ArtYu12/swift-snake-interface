import SwiftUI

struct GameView: View {
    let settings: GameSettings
    @StateObject private var gameManager: GameManager
    @Namespace private var animation
    
    init(settings: GameSettings) {
        self.settings = settings
        self._gameManager = StateObject(wrappedValue: GameManager(settings: settings))
    }
    
    var body: some View {
        VStack(spacing: 15) {
            HStack {
                VStack(alignment: .leading) {
                    Text("\(LocalizedStrings.currentPlayer):")
                        .font(.headline)
                    Text(gameManager.players[gameManager.currentPlayerIndex].name)
                        .font(.title2)
                        .bold()
                }
                
                Spacer()
                
                if gameManager.gameOver {
                    Button(action: {
                        gameManager.resetGame()
                    }) {
                        Text(LocalizedStrings.playAgain)
                            .font(.title3)
                            .bold()
                            .foregroundColor(.white)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity)
                            .background(Color.green)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                } else {
                    Button(action: {
                        gameManager.makeMove()
                    }) {
                        Text(LocalizedStrings.rollDice)
                            .font(.title3)
                            .bold()
                            .foregroundColor(.white)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
                
                DiceView(value: gameManager.diceValue)
            }
            .padding(.horizontal)
            
            BoardView(
                board: gameManager.gameBoard,
                players: gameManager.players,
                currentPlayerId: gameManager.players[gameManager.currentPlayerIndex].id
            )
            .frame(height: 380)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(LocalizedStrings.movesHistory)
                    .font(.headline)
                    .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 6) {
                    let lastThreeMoves = Array(gameManager.moveHistory.suffix(3).reversed())
                    
                    if lastThreeMoves.isEmpty {
                        Text("No moves yet")
                            .foregroundColor(.gray)
                            .italic()
                            .padding(.horizontal)
                    } else {
                        ForEach(lastThreeMoves, id: \.self) { move in
                            Text(move)
                                .padding(.horizontal)
                                .padding(.vertical, 8)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(6)
                        }
                    }
                }
                .background(Color.gray.opacity(0.05))
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
                .padding(.horizontal)
            }
            
            Spacer()
        }
        .padding(.vertical, 0)
    }
}

struct DiceView: View {
    let value: Int
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .frame(width: 50, height: 50)
                .shadow(radius: 2)
            
            Text("\(value)")
                .font(.title2) 
                .bold()
                .foregroundColor(.black)
        }
    }
}
