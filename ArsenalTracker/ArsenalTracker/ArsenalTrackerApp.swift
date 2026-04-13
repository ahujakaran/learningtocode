import SwiftUI

@main
struct ArsenalTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                FixturesView()
                    .tabItem {
                        Label("Fixtures", systemImage: "calendar")
                    }

                ChatterView()
                    .tabItem {
                        Label("Chatter", systemImage: "bubble.left.and.bubble.right")
                    }
            }
            // Tinting the TabView applies the Arsenal red to the active
            // tab and the pull-to-refresh spinner. One line, whole-app
            // consistency — this is why we picked system TabView over
            // a custom one.
            .tint(DS.Palette.accent)
        }
    }
}
