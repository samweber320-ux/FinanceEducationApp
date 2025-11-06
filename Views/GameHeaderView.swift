import SwiftUI

/// A header view that displays the user's current hearts (lives),
/// experience points (XP) and quiz progress. This view takes a
/// `QuizViewModel` to read its published properties and update
/// accordingly. Hearts are represented using SF Symbols hearts and
/// dimmed when lost. XP is shown as a simple counter. A progress bar
/// conveys how far through the question set the learner is.
struct GameHeaderView: View {
    /// The view model managing quiz state.
    @ObservedObject var viewModel: QuizViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Hearts row
            HStack(spacing: 4) {
                ForEach(0..<5, id: \ .self) { index in
                    Image(systemName: "heart.fill")
                        .foregroundColor(index < viewModel.hearts ? .red : Color(red: 1.0, green: 0.7, blue: 0.7))
                }
                Spacer()
                // XP counter
                Text("XP: \(viewModel.xp)")
                    .font(.headline)
                    .foregroundColor(.blue)
            }
            // Progress bar
            ProgressView(value: progress)
                .accentColor(.green)
        }
        .padding(.horizontal)
    }

    /// Calculates progress through the quiz as a fraction between 0 and 1.
    private var progress: Double {
        guard viewModel.questions.count > 0 else { return 0 }
        // When the quiz is complete, progress should be 1.
        if viewModel.isCompleted {
            return 1.0
        }
        return Double(viewModel.questionIndex) / Double(viewModel.questions.count)
    }
}

// MARK: - Preview
struct GameHeaderView_Previews: PreviewProvider {
    static var previews: some View {
        GameHeaderView(viewModel: QuizViewModel())
            .previewLayout(.sizeThatFits)
    }
}