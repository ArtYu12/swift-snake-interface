import SwiftUI

struct SettingsView: View {
    @State private var boardSize = 4
    @State private var numberOfPlayers = 2
    @State private var playerNames: [String] = ["Player 1", "Player 2"]
    @AppStorage("selectedLanguage") private var selectedLanguage = "en"
    @StateObject private var languageManager = LanguageManager()
    
    var body: some View {
        Form {
            Section(header: Text(LocalizedStrings.language)) {
                Picker(LocalizedStrings.selectLanguage, selection: $languageManager.currentLanguage) {
                    Text(LocalizedStrings.english).tag("en")
                    Text(LocalizedStrings.russian).tag("ru")
                }
                .pickerStyle(SegmentedPickerStyle())
            }
            
            Section(header: Text(LocalizedStrings.boardSize)) {
                Stepper("\(boardSize)x\(boardSize)", value: $boardSize, in: 4...8)
            }
            
            Section(header: Text(LocalizedStrings.numberOfPlayers)) {
                Stepper("\(numberOfPlayers)", value: $numberOfPlayers, in: 2...6)
            }
            
            Section(header: Text(LocalizedStrings.playerNames)) {
                ForEach(0..<numberOfPlayers, id: \.self) { index in
                    TextField("\(LocalizedStrings.player) \(index + 1)", text: Binding(
                        get: { playerNames.indices.contains(index) ? playerNames[index] : "" },
                        set: { newValue in
                            if playerNames.indices.contains(index) {
                                playerNames[index] = newValue
                            } else {
                                playerNames.append(newValue)
                            }
                        }
                    ))
                }
            }
            
            Section {
                NavigationLink(LocalizedStrings.startGame) {
                    GameView(settings: GameSettings(
                        boardSize: boardSize,
                        numberOfPlayers: numberOfPlayers,
                        playerNames: Array(playerNames.prefix(numberOfPlayers))
                    ))
                }
            }
        }
        .navigationTitle(LocalizedStrings.gameSettings)
        .onChange(of: numberOfPlayers) { newValue in
            while playerNames.count < newValue {
                playerNames.append("\(LocalizedStrings.player) \(playerNames.count + 1)")
            }
            playerNames = Array(playerNames.prefix(newValue))
        }
    }
}
