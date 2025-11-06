import Foundation

/// Represents a question used in quizzes and games.
/// A `Question` has a prompt, a list of options, and the index of the correct answer.
struct Question: Identifiable {
    let id = UUID()
    let prompt: String
    let options: [String]
    let correctIndex: Int
}