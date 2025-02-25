import SwiftUI

@main
struct TraumJobsApp: App {
    @State private var isLoggedIn = false
    
    var body: some Scene {
        WindowGroup {
            if isLoggedIn {
                ContentView().modelContainer(for: Job.self)
            } else {
                LoginView(isLoggedIn: $isLoggedIn)
            }
        }
    }
}
