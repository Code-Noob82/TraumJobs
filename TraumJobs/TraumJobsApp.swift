import SwiftUI

@main
struct TraumJobsApp: App {
    @State private var isLoggedIn = false
    
    var body: some Scene {
        WindowGroup {
           NavigationView().modelContainer(for: Job.self)
        }
    }
}
