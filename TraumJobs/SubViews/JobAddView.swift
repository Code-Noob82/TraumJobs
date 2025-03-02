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
    @Query private var skills: [Skill]
    
    @State private var newJobAddSheet = false
    @State private var newJobTitle = ""
    @State private var newJobDetails = ""
    @State private var newJobSalary: Double? = nil
    @State private var selectedSkills: [Skill] = []
    
    var body: some View {
        NavigationStack {
            VStack {
                JobsView()
                Spacer()
            }
            .sheet(isPresented: $newJobAddSheet) {
                Form {
                    Section(header: Text("Jobinformationen")) {
                        TextField("Jobtitel", text: $newJobTitle)
                        TextField("Beschreibung", text: $newJobDetails)
                        TextField("Gehalt", value: $newJobSalary, formatter: NumberFormatter())
                            .keyboardType(.decimalPad)
                    }
                    Section("Skill(s) auswählen") {
                        List(skills, selection: $selectedSkills) { skill in
                            Text(skill.title)
                        }
                        .listStyle(.insetGrouped)
                        .environment(\.editMode, .constant(.active))
                    }
                    .navigationTitle("Neuen Job hinzufügen")
                    .toolbar{
                        Button(action: saveJob) {
                            Label("Speichern", systemImage: "square.and.arrow.up")
                                newJobAddSheet = true
                            }
                        
                    }
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
                }
            }
        }
    }
    private func saveJob() {
        if !newJobTitle.isEmpty {
            withAnimation(.easeIn) {
                let newJob = Job(title: newJobTitle, details: newJobDetails, salary: newJobSalary ?? 0.0, skill: selectedSkills)
                modelContext.insert(newJob)
                newJobAddSheet = false
                newJobTitle = ""
                newJobDetails = ""
                newJobSalary = nil
                selectedSkills = []
            }
        }
    }
}
#Preview {
    JobAddView()
        .modelContainer(for: [Job.self], inMemory: true)
}
