import SwiftUI

/// A summary screen presented when the learner completes all questions.
/// Displays the final XP, remaining hearts and offers an option to
/// restart the quiz. In a real application this screen could also
/// unlock the next skill, display badges or suggest further reading.
struct SummaryView: View {
    /// The view model from which to read quiz results and reset state.
    @ObservedObject var viewModel: QuizViewModel

    var body: some View {
        VStack(spacing: 24) {
            Text("Great job!")
                .font(.largeTitle)
                .bold()
            Text("You answered all questions.")
                .font(.title3)
                .foregroundColor(.secondary)
            VStack(spacing: 12) {
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text("XP earned: \(viewModel.xp)")
                        .font(.headline)
                }
                HStack {
                    Image(systemName: "heart.fill")
                        .foregroundColor(.red)
                    Text("Hearts remaining: \(viewModel.hearts)")
                        .font(.headline)
                }
            }
            Button(action: {
                viewModel.reset()
            }) {
                Text("Play Again")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
        .multilineTextAlignment(.center)
    }
}

// MARK: - Preview
struct SummaryView_Previews: PreviewProvider {
    static var previews: some View {
        SummaryView(viewModel: QuizViewModel())
            .previewLayout(.sizeThatFits)
    }
}