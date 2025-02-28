import SwiftUI

struct NavigationView: View {
    //    @AppStorage("username") private var userName: String = ""
    @State private var isLoggedIn = false
    @State private var selectedTabIndex: Int = 0
    
    var body: some View {
        TabView(selection: $selectedTabIndex) {
            Tab("Jobs", systemImage: "list.bullet", value: 0) {
                JobAddView()
            }
            
            Tab("Favoriten", systemImage: "star.fill", value: 1) {
                JobsFavoriteView()
            }
            
            Tab("Skills", systemImage: "graduationcap.fill", value: 2) {
                SkillsAddView()
            }
            
            Tab("Einstellungen", systemImage: "gear", value: 3) {
                SettingsView()
            }
        }
        .padding()
    }
}

#Preview {
    NavigationView()
}
