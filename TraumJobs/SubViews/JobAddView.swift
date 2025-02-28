//
//  JobListView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 24.02.25.
//

import SwiftUI
import SwiftData

struct JobAddView: View {

    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \Job.title, order: .forward) private var job: [Job]
    
    @State private var newJobAddSheet = false
    @State private var newJobTitle = ""
    @State private var newJobDetails = ""
    @State private var newJobSalary: Double? = nil
    
    var body: some View {
        NavigationStack {
            VStack {
                JobsView()
                Spacer()
            }
            .toolbar {
                Button("Hinzufügen", systemImage: "plus") {
                    newJobAddSheet = true
                }
            }
            .sheet(isPresented: $newJobAddSheet) {
                Form {
                    Section(header: Text("Jobinformationen")) {
                        TextField("Jobtitel", text: $newJobTitle)
                        TextField("Beschreibung", text: $newJobDetails)
                        TextField("Gehalt", value: $newJobSalary, formatter: NumberFormatter())
                            .keyboardType(.decimalPad)
                    }
                    
                    Section {
                        Button("Speichern") {
                            if !newJobTitle.isEmpty {
                                withAnimation(.easeIn) {
                                    let newJob = Job(title: newJobTitle, details: newJobDetails, salary: newJobSalary ?? 0.0)
                                    modelContext.insert(newJob)
                                    newJobAddSheet = false
                                    newJobTitle = ""
                                    newJobDetails = ""
                                    newJobSalary = nil
                                }
                            }
                        }
                    }
                }
                .navigationTitle("Neuen Job hinzufügen")
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            }
        }
    }
}

#Preview {
    JobAddView()
        .modelContainer(for: [Job.self], inMemory: true)
}
