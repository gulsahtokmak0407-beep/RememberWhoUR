import SwiftUI

@main
struct RememberWhoURApp: App {
    @StateObject private var langManager = LanguageManager()
    @StateObject private var storage = StorageManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(langManager)
                .environmentObject(storage)
                .preferredColorScheme(.dark)
        }
    }
}