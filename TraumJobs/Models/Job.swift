//
//  Job.swift
//  TraumJobs
//
//  Created by Dominik Baki on 24.02.25.
//

import Foundation
import SwiftData

@Model
class Job: Identifiable {
    var id = UUID()
    var title: String
    var details: String
    var salary: Double?
    var isFavorite: Bool
    @Relationship(deleteRule: .cascade) var skills: [Skill] = []
    
    init(title: String, details: String, salary: Double?, isFavorite: Bool = false, skills: [Skill] = []) {
        self.id = UUID()
        self.title = title
        self.details = details
        self.salary = salary
        self.isFavorite = isFavorite
        self.skills = skills
    }
}
