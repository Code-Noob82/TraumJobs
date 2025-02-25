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
    @Query private var jobs: [Job]
    
    var body: some View {
        NavigationStack {
            List(jobs) { job in
                VStack(alignment: .leading) {
                    Text(job.title)
                        .font(.headline)
                    Text(job.details)
                    Text("\(String(format: "%.2f", job.salary) + " €")")
                }
            }
            .navigationTitle("Jobs")
        }
    }
}

#Preview {
    JobsView()
        .modelContainer(for: [Job.self], inMemory: true)
}
