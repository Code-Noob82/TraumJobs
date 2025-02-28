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
    
    let job: Job
    
    var body: some View {
        ScrollView {
            VStack(spacing: 36) {
                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(job.title)
                            .font(.title)
                        Text(job.details)
                        if let salary = job.salary {
                            Text("Gehalt: \(salary, format: .currency(code: "EUR"))")
                            Divider()
                        }
                        Button(action: setFavorite) {
                            Image(systemName: job.isFavorite ? "star.fill" : "star")
                                .font(.headline)
                                .foregroundStyle(.purple)
                        }
                    }
                    HStack {
//                        ForEach(job.skill) { skill in
//                            Text(skill.name)
//                                .padding(8)
//                                .background(Color.gray.opacity(0.2))
//                                .cornerRadius(8)
//                        }
                    }
                    Button("Job löschen", systemImage: "trash", role: .destructive) {
                        modelContext.delete(job)
                        dismiss()
                    }
                }
                .padding()
            }
            .navigationTitle(job.title)
            .presentationDetents([.medium])
            .presentationDragIndicator(.visible)
            
        }
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Fertig") {
                    dismiss()
                }
            }
        }
    }
    private func setFavorite() {
        job.isFavorite.toggle()
    }
    private func deleteJob() {
        modelContext.delete(job)
        dismiss()
    }
}
    
#Preview {
    JobDetailView(job: Job(title: "Beispieljob", details: "Dies ist ein Beispieljob", salary: 3500.00, isFavorite: false, skill: [Skill(title: "Swift")])).modelContainer(for: Job.self)
}
