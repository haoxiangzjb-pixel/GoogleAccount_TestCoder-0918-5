// Enum representing different states in a game with associated values
enum GameState {
    case waitingForPlayers
    case playing(currentLevel: Int, score: Int)
    case gameOver(finalScore: Int, playerName: String)
    case paused(reason: String, timeRemaining: Double)
}

// Example usage:
let state1 = GameState.waitingForPlayers
let state2 = GameState.playing(currentLevel: 5, score: 1250)
let state3 = GameState.gameOver(finalScore: 10000, playerName: "Player1")
let state4 = GameState.paused(reason: "Power outage", timeRemaining: 30.5)

// Switch statement to handle different game states
func handleGameState(_ state: GameState) {
    switch state {
    case .waitingForPlayers:
        print("Waiting for other players to join...")
    case .playing(let level, let score):
        print("Playing level \(level) with score \(score)")
    case .gameOver(let finalScore, let playerName):
        print("Game over! \(playerName) scored \(finalScore) points")
    case .paused(let reason, let timeRemaining):
        print("Game paused due to \(reason). Time remaining: \(timeRemaining)s")
    }
}

// Example of using the function
handleGameState(state2)