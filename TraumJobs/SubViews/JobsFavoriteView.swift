//
//  JobsFavoriteView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 26.02.25.
//

import SwiftUI
import SwiftData

struct JobsFavoriteView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Job> { $0.isFavorite }) private var favoriteJobs: [Job]

    var body: some View {
            List {
                ForEach(favoriteJobs) { job in
                    NavigationLink(destination: JobDetailView(job: job)) { // NavigationLink zur Detailansicht
                        VStack(alignment: .leading) {
                            Text(job.title)
                                .font(.headline)
                            Text(job.details)
                            Text("\(String(format: "%.2f", job.salary ?? 0.0) + " €")")
                        }
                    }
                    .swipeActions(edge: .trailing) {
                        Button(action: {
                            toggleFavorite(for: job)
                        }) {
                            Label("Entfernen", systemImage: "star.slash.fill")
                        }
                        .tint(.red)
                    }
                }
            }
            .navigationTitle("Favoriten")
    }

    private func toggleFavorite(for job: Job) {
        job.isFavorite.toggle()
        do {
            try modelContext.save()
        } catch {
            print("Fehler beim Speichern des Favoritenstatus: \(error)")
        }
    }
}

#Preview {
    JobsFavoriteView()
        .modelContainer(for: Job.self, inMemory: true)
}
