//
//  Job.swift
//  TraumJobs
//
//  Created by Dominik Baki on 24.02.25.
//

import Foundation
import SwiftData

@Model
class Jop: Identifiable {
    var id: UUID = UUID()
    var title: String
    var details: String
    var salary: String
    
    init(id: UUID, title: String, details: String, salary: String) {
        self.id = id
        self.title = title
        self.details = details
        self.salary = salary
    }
}
