//
//  JobsView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 25.02.25.
//

import SwiftUI
import SwiftData

struct JobsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Job.title, order: .forward) private var jobs: [Job]
    @State private var selectedJob: Job?
    
    var body: some View {
            List(jobs) { job in
                Button(action: {
                    selectedJob = job
                }) {
                    VStack(alignment: .leading) {
                        HStack() {
                            Image(systemName: (job.isFavorite ? "star.fill" : "star"))
                                .foregroundStyle(.yellow)
                            Text(job.title)
                                .font(.headline)
                            Spacer()
                            Text("\(String(format: "%.2f", job.salary ?? 0.0) + " €")")
                                .foregroundStyle(.blue)
                        }
                        Text(job.details)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 8)
                    .background(Color.white)
                    .cornerRadius(8)
                    .shadow(color: Color.gray.opacity(0.3), radius: 3, x: 0, y: 2)
                }
                .swipeActions(edge: .leading) {
                    Button("Favorit", systemImage: "star.fill") {
                        if job.isFavorite == false {
                            job.isFavorite = true
                        } else {
                            job.isFavorite = false
                        }
                    }
                }
                .swipeActions(edge: .trailing) {
                    Button("Löschen", role: .destructive) {
                        modelContext.delete(job)
                    }
                }
            }
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
            .navigationTitle("Jobs")
            .sheet(item: $selectedJob) { job in
                JobDetailView(job: job)
            }
    }
}

#Preview {
    JobsView()
        .modelContainer(for: [Job.self], inMemory: true)
}
