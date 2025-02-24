import SwiftUI

struct ContentView: View {
    //    @AppStorage("username") private var userName: String = ""
    @State private var isLoggedIn = false
    @State private var selectedTabIndex: Int = 0
    
    var body: some View {
        if isLoggedIn {
            TabView(selection: $selectedTabIndex) {
                Tab("Jobs", systemImage: "list.bullet", value: 0) {
                    JobListView() //PlatzhalterView
                }
                
                Tab("Einstellungen", systemImage: "gear", value: 1) {
                    SettingsView()
                }
            }
            .padding()
        } else {
            LoginView(isLoggedIn: $isLoggedIn)
        }
    }
}

#Preview {
    ContentView()
}
