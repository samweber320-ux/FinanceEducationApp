import SwiftUI

/// The root view for the finance education app. This view orchestrates
/// the header, quiz questions and summary screen based on the quiz
/// state managed by `QuizViewModel`. It keeps a single source of
/// truth for the view model using `@StateObject`, ensuring the state
/// persists across view reloads.
struct ContentView: View {
    /// State object providing quiz functionality.
    @StateObject private var viewModel = QuizViewModel()

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                GameHeaderView(viewModel: viewModel)
                Spacer()
                if viewModel.isCompleted {
                    SummaryView(viewModel: viewModel)
                } else {
                    QuestionView(viewModel: viewModel)
                }
                Spacer()
            }
            .padding()
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .previewDevice("iPhone 13")
    }
}