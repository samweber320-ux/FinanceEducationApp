import Foundation
import Combine

/// View model that manages the state for quiz questions.
/// This class is marked as `ObservableObject` so views can react to changes.
final class QuizViewModel: ObservableObject {
    /// The index of the currently displayed question.
    @Published var questionIndex: Int = 0
    /// The user’s accumulated experience points (XP).
    @Published var xp: Int = 0
    /// The number of hearts (lives) remaining.
    @Published var hearts: Int = 5
    /// Whether the result alert should be shown.
    @Published var showResult: Bool = false
    /// Whether the most recently answered question was correct.
    @Published var isCorrect: Bool = false

    /// Indicates that the user has completed all questions in the current quiz.
    /// When `true` the UI can transition to a summary screen. This property
    /// is toggled in `nextQuestion()` once the final question has been answered.
    @Published var isCompleted: Bool = false

    /// An array of questions used for the quiz.
    let questions: [Question]

    init() {
        // Define the sample questions. In a real app these could be loaded from
        // JSON or a database. Keeping the definitions inline makes it easier
        // to copy and paste this entire project into Xcode.
        self.questions = [
            Question(
                prompt: "According to the 50/30/20 rule, what percentage of take‑home pay should go toward essentials (rent, utilities, groceries)?",
                options: ["20%", "50%", "30%", "10%"],
                correctIndex: 1
            ),
            Question(
                prompt: "What is compound interest?",
                options: [
                    "Interest earned only on the initial principal",
                    "Interest earned on both the principal and previously accumulated interest",
                    "A fee charged by banks for maintaining your account",
                    "The same as simple interest"
                ],
                correctIndex: 1
            ),
            Question(
                prompt: "Which of these is NOT part of the core areas of personal finance?",
                options: ["Income", "Saving", "Gambling", "Spending"],
                correctIndex: 2
            ),
            Question(
                prompt: "What does the Rule of 72 help you estimate?",
                options: [
                    "The minimum credit score you need to buy a house",
                    "How many months of emergency savings you need",
                    "How long it takes for an investment to double given its rate of return",
                    "The percentage of your income you should save"
                ],
                correctIndex: 2
            )
        ]
    }

    /// Handles answering a question at a given index.
    /// - Parameter selectedIndex: The index of the selected option.
    func answer(selectedIndex: Int) {
        let current = questions[questionIndex]
        isCorrect = (selectedIndex == current.correctIndex)
        showResult = true
        if isCorrect {
            xp += 10
        } else {
            hearts -= 1
        }
    }

    /// Advances to the next question or resets the quiz when completed.
    func nextQuestion() {
        showResult = false
        if questionIndex + 1 < questions.count {
            questionIndex += 1
        } else {
            // The quiz has reached its end. Mark completion so the UI
            // can present a summary or next skill. Do not reset state
            // here; call `reset()` explicitly when starting over.
            isCompleted = true
        }
    }

    /// Resets the quiz state back to the beginning. This method can be
    /// invoked from the summary screen when the learner chooses to try
    /// again. Hearts, XP and question index are all returned to their
    /// initial values and completion is cleared.
    func reset() {
        questionIndex = 0
        xp = 0
        hearts = 5
        isCompleted = false
        showResult = false
    }
}