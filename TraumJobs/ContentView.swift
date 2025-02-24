import SwiftUI

struct ContentView: View {
    @AppStorage("username") private var userName: String = ""
    
    var body: some View {
        VStack {
            TextField("Benutzernamen eingeben", text: $userName)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            Text("Hallo, \(userName)")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
