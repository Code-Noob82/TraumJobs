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
    var id: UUID
    var title: String
    var details: String
    var salary: Double?
    var isFavorite: Bool
    
    @Relationship(inverse: \Skill.job) var skill: [Skill]
    
    init(title: String, details: String, salary: Double?, isFavorite: Bool = false, skill: [Skill] = []) {
        self.id = UUID()
        self.title = title
        self.details = details
        self.salary = salary
        self.isFavorite = isFavorite
        self.skill = skill
    }
}
