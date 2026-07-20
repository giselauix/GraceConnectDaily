import SwiftUI
import SwiftData

// MARK: - Application Entry Point

/// Main entry point for GraceConnect Daily.
///
/// The shared SwiftData model container is provided to every view
/// so the app can query and update persistent data.
@main
struct GraceConnectDailyApp: App {

    private let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(persistenceController.container)
    }
}
