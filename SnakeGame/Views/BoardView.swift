import SwiftUI

struct BoardView: View {
    let board: GameBoard
    let players: [Player]
    let currentPlayerId: Int
    
    var body: some View {
        GeometryReader { geometry in
            let cellSize = geometry.size.width / CGFloat(board.size)
            
            ZStack {
                ForEach(0..<board.size, id: \.self) { row in
                    ForEach(0..<board.size, id: \.self) { column in
                        let position = calculatePosition(row: row, column: column, size: board.size)
                        
                        CellView(
                            position: position,
                            size: cellSize,
                            hasSnake: board.snakesAndLadders[position] ?? 0 < 0,
                            hasLadder: board.snakesAndLadders[position] ?? 0 > 0
                        )
                        .offset(x: CGFloat(column) * cellSize, y: CGFloat(row) * cellSize)
                    }
                }
                
                ForEach(players, id: \.id) { player in
                    PlayerPiece(
                        player: player,
                        isCurrent: player.id == currentPlayerId,
                        cellSize: cellSize,
                        boardSize: board.size
                    )
                }
            }
        }
    }
    
    private func calculatePosition(row: Int, column: Int, size: Int) -> Int {
        return (size - 1 - row) * size + column + 1
    }
}

struct CellView: View {
    let position: Int
    let size: CGFloat
    let hasSnake: Bool
    let hasLadder: Bool
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(hasSnake ? .red : hasLadder ? .green : .white)
                .frame(width: size, height: size)
                .overlay(
                    Rectangle()
                        .stroke(Color.gray, lineWidth: 0.5)
                )
            
            Text("\(position)")
                .font(.system(size: size * 0.2))
                .foregroundColor(.black)
        }
    }
}

struct PlayerPiece: View {
    let player: Player
    let isCurrent: Bool
    let cellSize: CGFloat
    let boardSize: Int
    
    var body: some View {
        let coordinates = calculateCoordinates(position: player.position, boardSize: boardSize)
        
        Circle()
            .fill(playerColor(for: player.id))
            .frame(width: cellSize * 0.4, height: cellSize * 0.4)
            .overlay(
                Circle()
                    .stroke(isCurrent ? Color.blue : Color.clear, lineWidth: 3)
            )
            .overlay(
                Text("\(player.id)")
                    .font(.system(size: cellSize * 0.2))
                    .foregroundColor(.white)
                    .bold()
            )
            .offset(
                x: coordinates.x * cellSize + cellSize * CGFloat.random(in: 0.1...0.4),
                y: coordinates.y * cellSize + cellSize * CGFloat.random(in: 0.3...0.4)
            )
    }
    
    private func playerColor(for playerId: Int) -> Color {
        let colors: [Color] = [.red, .green, .blue, .orange, .purple, .pink]
        return colors[(playerId - 1) % colors.count]
    }
    
    private func calculateCoordinates(position: Int, boardSize: Int) -> (x: CGFloat, y: CGFloat) {
        guard position > 0 && position <= boardSize * boardSize else {
            return (0, CGFloat(boardSize - 1))
        }
        
        let row = (position - 1) / boardSize
        let column = (position - 1) % boardSize
        
        return (CGFloat(column), CGFloat(boardSize - 1 - row))
    }
}
