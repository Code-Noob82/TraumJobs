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
    var salary: Double
    
    init(title: String, details: String, salary: Double) {
        self.id = UUID()
        self.title = title
        self.details = details
        self.salary = 0
    }
}
