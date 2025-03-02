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
    @State private var newSkillType: SkillType = .other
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
                    Section("Skill-Type") {
                        Picker("Type auswählen", selection: $newSkillType) {
                            ForEach(SkillType.allCases, id: \.self) { type in
                                Text(type.rawValueString).tag(type)
                            }
                        }
                        .pickerStyle(.navigationLink)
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
        let newSkill = Skill(title: newSkillTitle, type: newSkillType)
        modelContext.insert(newSkill)
        newSkillTitle = ""
    }
    private func deleteSkills(offsets: IndexSet) {
        withAnimation {
            offsets.map { skills[$0]}.forEach(modelContext.delete)
        }
    }
}

extension SkillType {
    var rawValueString: String {
        switch self {
        case .programming:
            return "Programming"
        case .design:
            return "Design"
        case .management:
            return "Management"
        case .swift:
            return "Swift"
        case .other:
            return "Other"
        }
    }
}

#Preview {
    SkillsAddView().modelContainer(for: Skill.self)
}
