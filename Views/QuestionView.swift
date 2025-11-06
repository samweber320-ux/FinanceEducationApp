import SwiftUI

/// Displays a quiz question along with multiple choice answers.
/// Handles user interaction by invoking methods on the provided
/// `QuizViewModel`. It locally stores the index of the selected
/// answer to determine highlighting after submission.
struct QuestionView: View {
    /// View model providing questions and handling answer logic.
    @ObservedObject var viewModel: QuizViewModel
    /// The index of the selected option before evaluating. This state
    /// allows us to highlight the chosen answer when results are shown.
    @State private var selectedIndex: Int? = nil

    var body: some View {
        let question = viewModel.questions[viewModel.questionIndex]
        VStack(alignment: .leading, spacing: 16) {
            Text(question.prompt)
                .font(.title2)
                .bold()
                .fixedSize(horizontal: false, vertical: true)
            ForEach(0..<question.options.count, id: \ .self) { index in
                Button(action: {
                    // Only allow answering when a question hasn't been evaluated yet
                    guard !viewModel.showResult else { return }
                    selectedIndex = index
                    viewModel.answer(selectedIndex: index)
                }) {
                    Text(question.options[index])
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(buttonColor(for: index, correctIndex: question.correctIndex))
                        .cornerRadius(8)
                }
                .disabled(viewModel.showResult)
            }
            if viewModel.showResult {
                // Feedback label
                Text(viewModel.isCorrect ? "Correct!" : "Incorrect")
                    .font(.headline)
                    .foregroundColor(viewModel.isCorrect ? .green : .red)
                    .padding(.top, 8)
                // Next question button
                Button(action: {
                    // Clear selection and move forward
                    selectedIndex = nil
                    viewModel.nextQuestion()
                }) {
                    Text(viewModel.isCompleted ? "Finish" : "Next")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .animation(.default, value: viewModel.showResult)
    }

    /// Determines the button background colour based on quiz state.
    /// - Parameters:
    ///   - index: The index of the option being rendered.
    ///   - correctIndex: The index of the correct answer.
    /// - Returns: The appropriate `Color` for the button background.
    private func buttonColor(for index: Int, correctIndex: Int) -> Color {
        if viewModel.showResult {
            if index == correctIndex {
                return .green
            } else if index == selectedIndex {
                return .red
            } else {
                return Color.gray.opacity(0.4)
            }
        } else {
            return .blue
        }
    }
}

// MARK: - Preview
struct QuestionView_Previews: PreviewProvider {
    static var previews: some View {
        QuestionView(viewModel: QuizViewModel())
            .previewLayout(.sizeThatFits)
    }
}