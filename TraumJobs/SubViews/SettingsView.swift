//
//  SettingsView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 24.02.25.
//

import SwiftUI

struct SettingsView: View {
    
    @AppStorage("userName") private var userName: String = ""
    @AppStorage("userEmail") private var userEmail: String = ""
    @AppStorage("birthDate") private var birthDate: Date = Date()
    @AppStorage("location") private var location: String = ""
    @AppStorage("notificationsEnabled") private var notificationsEnabled: Bool = true
    @AppStorage("appLanguage") private var appLanguage: String = "Deutsch"
    @AppStorage("darkModeEnabled") private var darkModeEnabled: Bool = false
    @AppStorage("fontSize") private var fontSize: Double = 1.0
    
    @State private var showingNotificationTypes = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Persönliche Einstellungen")) {
                    TextField("Benutzername", text: $userName)
                    TextField("E-Mail Adresse", text: $userEmail)
                    DatePicker("Geburtsdatum", selection: $birthDate)
                    TextField("Standort", text: $location)
                }
                
                Section(header: Text("App-Einstellungen")) {
                    Picker("Sprache", selection: $appLanguage) {
                        Text("Deutsch").tag("Deutsch")
                        Text("Englisch").tag("Englisch")
                        Text("Spanisch").tag("Spanisch")
                    }
                    Toggle("Dunkelmodus", isOn: $darkModeEnabled)
                    Slider(value: $fontSize, in: 0.5...2.0, step: 0.1) {
                        Text("Schriftgröße")
                    }
                    Text("Aktuelle Schriftgröße: \(fontSize, specifier: "%.1f")")
                        .font(.system(size: 14))
                }
                
                Section(header: Text("Benachrichtigungen")) {
                    Toggle("Benachrichtigungen aktivieren", isOn: $notificationsEnabled)
                    Button("Benachrichtigungsart auswählen") {
                        showingNotificationTypes = true
                    }
                }
            }
            .navigationTitle("Einstellungen")
            .sheet(isPresented: $showingNotificationTypes) {
                NotificationTypeSelectionView()
            }
            .preferredColorScheme(darkModeEnabled ? .dark : .light)
        }
    }
}
#Preview {
    SettingsView()
}
