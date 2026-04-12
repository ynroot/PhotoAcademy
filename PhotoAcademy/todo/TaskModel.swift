//
//  ToDoModel.swift
//  PhotoAcademy
//
//  Created by ynroot on 11/04/2026.
//

import Foundation

struct TaskModel: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}
