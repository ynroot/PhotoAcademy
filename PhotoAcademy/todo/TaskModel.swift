//
//  ToDoModel.swift
//  PhotoAcademy
//
//  Created by ynroot on 11/04/2026.
//

import Foundation
import SwiftData

@Model
class TaskModel {
    var id = UUID()
    var title: String
    var isCompleted: Bool
    
    init(title: String, isCompleted: Bool = false) {
        self.title = title
        self.isCompleted = isCompleted
    }
}
