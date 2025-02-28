//
//  SkillsView.swift
//  TraumJobs
//
//  Created by Dominik Baki on 28.02.25.
//

import SwiftUI
import SwiftData

struct SkillsAddView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var newSkillTitle = ""
    @State private var newSkillDescription = ""
    @State  private var isShowingAddSkillPrompt: Bool = false
    @Query private var skills: [Skill]
    
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    Section("Skill-Titel") {
                        TextField("Neuen Skill hinzufügen...", text: $newSkillTitle)
                    }
                    Section("Skill Beschreibung") {
                        TextEditor(text: $newSkillDescription)
                    }
                    Section {
                        Button("Skill hinzufügen") {
                            saveSkill()
                        }
                    }
                }
                List {
                    ForEach(skills) { skill in
                        Text(skill.title)
                    }
                    .onDelete(perform: deleteSkills)
                }
            }
            .navigationTitle("Neues Skill")
            .toolbar {
                Button(action: saveSkill) {
                    Text("Speichern")
                }
            }
        }
    }
    private func saveSkill() {
        let newSkill = Skill(title: newSkillTitle)
        modelContext.insert(newSkill)
    }
    private func deleteSkills(offsets: IndexSet) {
        withAnimation {
            offsets.map { skills[$0]}.forEach(modelContext.delete)
        }
    }
}

#Preview {
    SkillsAddView().modelContainer(for: Skill.self)
}
