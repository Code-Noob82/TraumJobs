//
//  LoginView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 24.02.25.
//

import SwiftUI

struct LoginView: View {
    @AppStorage("userName") private var userName = ""
    @State private var passWord = ""
    @Binding var isLoggedIn: Bool

    var body: some View {
        VStack {
            Text("Hallo, \(userName)")
                .padding()
            
            TextField("Benutzername", text: $userName)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Passwort", text: $passWord)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button("Anmelden") {
                // Hier Logik für die Anmeldung einfügen
                if userName == "Test" && passWord == "password" { // Ersetze mit deiner Anmelde-Logik
                    isLoggedIn = true
                } else {
                    // Fehlerbehandlung
                    print("Anmeldung fehlgeschlagen")
                }
            }
            .padding()
        }
        .padding()
    }
}

#Preview {
    LoginView(isLoggedIn: .constant(false))
}
