//
//  Skill.swift
//  TraumJobs
//
//  Created by Dominik Baki on 25.02.25.
//

import Foundation
import SwiftData

enum SkillType: Int, CaseIterable {
    case programming = 0
    case design = 1
    case management = 2
    case swift = 3
    case other = 4
}

@Model
class Skill {
    var id: UUID
    var title: String
    var job: [Job]
    var type: Int
    
    init(title: String, type: SkillType = .other) {
        self.id = UUID()
        self.title = title
        self.job = []
        self.type = type.rawValue
    }
}
