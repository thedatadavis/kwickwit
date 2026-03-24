import Foundation
import SwiftUI
import Observation

enum GameState {
    case start
    case playing
    case score
}

@Observable
class GameViewModel {
    var gameState: GameState = .start
    var score: Int = 0
    var timeLeft: Int = 30
    var currentQuestion: Question?
    var highScore: Int = UserDefaults.standard.integer(forKey: "kwickwit_high_score")

    private var questionBank: [Question] = []
    private var currentPool: [Question] = []
    private var timer: Timer?

    init() {
        self.questionBank = Question.loadQuestions()
    }

    func startGame() {
        score = 0
        timeLeft = 30
        currentPool = questionBank.shuffled()
        gameState = .playing
        loadNextQuestion()
        startTimer()
    }

    func loadNextQuestion() {
        if currentPool.isEmpty {
            currentPool = questionBank.shuffled()
        }
        currentQuestion = currentPool.removeFirst()
    }

    func handleAnswer(_ selected: String) {
        guard let currentQuestion = currentQuestion else { return }

        if selected == currentQuestion.answer {
            score += 10
        } else {
            score = max(0, score - 5)
        }

        loadNextQuestion()
    }

    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if self.timeLeft > 0 {
                self.timeLeft -= 1
            } else {
                self.endGame()
            }
        }
    }

    private func endGame() {
        timer?.invalidate()
        gameState = .score
        if score > highScore {
            highScore = score
            UserDefaults.standard.set(highScore, forKey: "kwickwit_high_score")
        }
    }

    func resetGame() {
        gameState = .start
        timer?.invalidate()
    }
}
