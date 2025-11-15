import SwiftUI

struct ResultsView: View {
    @StateObject private var resultsManager = ResultsManager.shared
    @State private var showingClearAlert = false
    
    private var reversedResults: [GameResult] {
        Array(resultsManager.results.reversed())
    }
    
    var body: some View {
        List {
            if reversedResults.isEmpty {
                Text(LocalizedStrings.noGamesPlayed)
                    .foregroundColor(.gray)
                    .italic()
            } else {
                ForEach(reversedResults) { result in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(LocalizedStrings.winner.replacingOccurrences(of: "%@", with: ""))\(result.winner)")
                            .font(.headline)
                            .foregroundColor(.green)
                        
                        Text("\(LocalizedStrings.date): \(formattedDate(result.date))")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        HStack {
                            Text("\(LocalizedStrings.board): \(result.boardSize)x\(result.boardSize)")
                            Text("\(LocalizedStrings.players): \(result.numberOfPlayers)")
                            Text("\(LocalizedStrings.moves): \(result.moves)")
                        }
                        .font(.caption)
                        .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle(LocalizedStrings.gameResults)
        .toolbar {
            if !resultsManager.results.isEmpty {
                Button(LocalizedStrings.clear) {
                    showingClearAlert = true
                }
                .foregroundColor(.red)
            }
        }
        .alert(LocalizedStrings.clearAllResults, isPresented: $showingClearAlert) {
            Button(LocalizedStrings.cancel, role: .cancel) { }
            Button(LocalizedStrings.clear, role: .destructive) {
                resultsManager.clearResults()
            }
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}
