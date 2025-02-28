//
//  Skill.swift
//  TraumJobs
//
//  Created by Dominik Baki on 25.02.25.
//

import Foundation
import SwiftData

@Model
class Skill {
    var id: UUID
    var title: String
    var job: [Job]
    
    init(title: String) {
        self.id = UUID()
        self.title = title
        self.job = []
    }
}
