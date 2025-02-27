//
//  JobDetailView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 25.02.25.
//

import SwiftUI
import SwiftData

struct JobDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    @Bindable var job: Job

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text(job.title)
                    .font(.title)
                Text(job.details)
                if let salary = job.salary {
                    Text("Gehalt: \(salary, format: .currency(code: "EUR"))")
                }
                Toggle("Favorit", isOn: $job.isFavorite)
                
                Text("Skills:")
                    .font(.headline)
                ForEach(job.skills) { skill in
                    Text(skill.name)
                }
                Button("Job löschen", systemImage: "trash", role: .destructive) {
                    modelContext.delete(job)
                    dismiss()
                }
                .padding(.top)
                Spacer()
            }
            .padding()
            .navigationTitle(job.title)
            .presentationDetents([.medium])
            .presentationDragIndicator(.visible)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fertig") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    JobDetailView(job: Job(title: "Beispieljob", details: "Dies ist ein Beispieljob", salary: 3500.00, isFavorite: false, skills: [Skill(name: "Swift"), Skill(name: "UI-Design")]))
}
