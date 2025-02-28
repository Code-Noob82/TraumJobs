//
//  NotificationTypeSelectionView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 24.02.25.
//

import SwiftUI

struct NotificationTypeSelectionView: View {
    @Environment(\.dismiss) var dismiss
    @State private var appUpdatesEnabled = true
    @State private var remindersEnabled = true
    @State private var personalRecommendationsEnabled = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Benachrichtigungseinstellungen")) {
                    Toggle("App-Updates", isOn: $appUpdatesEnabled)
                    Toggle("Erinnerungen", isOn: $remindersEnabled)
                    Toggle("Personalisierte Empfehlungen", isOn: $personalRecommendationsEnabled)
                }
            }
            .navigationTitle("Benachrichtigungsarten")
            .toolbar {
                Button("Fertig") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    NotificationTypeSelectionView()
}
