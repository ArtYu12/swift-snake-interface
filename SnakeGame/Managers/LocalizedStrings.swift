import Foundation
import SwiftUI

class LanguageManager: ObservableObject {
    @AppStorage("selectedLanguage") var currentLanguage = "en"
    
    private let enStrings: [String: String] = [
        "language": "Language",
        "select_language": "Select Language",
        "english": "English",
        "russian": "Russian",
        "game_settings": "Game Settings",
        "board_size": "Board Size",
        "number_of_players": "Number of Players",
        "player_names": "Player Names",
        "player": "Player",
        "start_game": "Start Game",
        "current_player": "Current Player",
        "roll_dice": "Roll Dice",
        "moves_history": "Moves History",
        "game_over": "Game Over",
        "winner": "Winner: %@",
        "play_again": "Play Again",
        "main_menu": "Main Menu",
        "game_results": "Game Results",
        "no_games_played": "No games played yet",
        "clear": "Clear",
        "clear_all_results": "Clear All Results?",
        "game_tab": "Game",
        "results_tab": "Results",
        "date": "Date",
        "board": "Board",
        "players": "Players",
        "moves": "Moves",
        "cancel": "Cancel",
    ]
    
    private let ruStrings: [String: String] = [
        "language": "Язык",
        "select_language": "Выберите язык",
        "english": "Английский",
        "russian": "Русский",
        "game_settings": "Настройки игры",
        "board_size": "Размер поля",
        "number_of_players": "Количество игроков",
        "player_names": "Имена игроков",
        "player": "Игрок",
        "start_game": "Начать игру",
        "current_player": "Текущий игрок",
        "roll_dice": "Бросить кубик",
        "moves_history": "История ходов",
        "game_over": "Игра окончена",
        "winner": "Победитель: %@",
        "play_again": "Играть снова",
        "main_menu": "Главное меню",
        "game_results": "Результаты игр",
        "no_games_played": "Игры еще не сыграны",
        "clear": "Очистить",
        "clear_all_results": "Очистить все результаты?",
        "game_tab": "Игра",
        "results_tab": "Результаты",
        "date": "Дата",
        "board": "Поле",
        "players": "Игроки",
        "moves": "Ходы",
        "cancel": "Отмена",
    ]
    
    func string(_ key: String) -> String {
        let strings = currentLanguage == "ru" ? ruStrings : enStrings
        return strings[key] ?? key
    }
}

let languageManager = LanguageManager()

struct LocalizedStrings {
    static var language: String { languageManager.string("language") }
    static var selectLanguage: String { languageManager.string("select_language") }
    static var english: String { languageManager.string("english") }
    static var russian: String { languageManager.string("russian") }
    static var gameSettings: String { languageManager.string("game_settings") }
    static var boardSize: String { languageManager.string("board_size") }
    static var numberOfPlayers: String { languageManager.string("number_of_players") }
    static var playerNames: String { languageManager.string("player_names") }
    static var player: String { languageManager.string("player") }
    static var startGame: String { languageManager.string("start_game") }
    static var currentPlayer: String { languageManager.string("current_player") }
    static var rollDice: String { languageManager.string("roll_dice") }
    static var movesHistory: String { languageManager.string("moves_history") }
    static var gameOver: String { languageManager.string("game_over") }
    static var winner: String { languageManager.string("winner") }
    static var playAgain: String { languageManager.string("play_again") }
    static var mainMenu: String { languageManager.string("main_menu") }
    static var gameResults: String { languageManager.string("game_results") }
    static var noGamesPlayed: String { languageManager.string("no_games_played") }
    static var clear: String { languageManager.string("clear") }
    static var clearAllResults: String { languageManager.string("clear_all_results") }
    static var gameTab: String { languageManager.string("game_tab") }
    static var resultsTab: String { languageManager.string("results_tab") }
    static var date: String { languageManager.string("date") }
    static var board: String { languageManager.string("board") }
    static var players: String { languageManager.string("players") }
    static var moves: String { languageManager.string("moves") }
    static var cancel: String { languageManager.string("cancel") }
}
