import SwiftUI

/// The entry point for the finance education app.
///
/// This struct defines the main App responsible for launching
/// the initial view hierarchy. Using the `@main` attribute
/// ensures that Xcode recognises this file as the application's
/// entry point when compiling for iOS. The app relies on
/// `ContentView` as the root of its UI tree.
@main
struct FinanceEducationApp: App {
    /// The body of the app returns a scene describing the UI's root.
    /// Here we provide a single window containing our `ContentView`.
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}