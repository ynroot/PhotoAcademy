//
//  ToDoModel.swift
//  PhotoAcademy
//
//  Created by ynroot on 11/04/2026.
//

import Foundation
import SwiftData

let defaultTaskIcon = "list.bullet.clipboard"

@Model
class TaskModel {
    var id = UUID()
    var title: String
    var iconName: String = defaultTaskIcon   // ← default here
    //var uri: String?
    var isCompleted: Bool
    
    init(title: String, iconName: String, isCompleted: Bool = false) {
        self.title = title
        self.iconName = iconName
        //self.uri = uri!
        self.isCompleted = isCompleted
    }
}
