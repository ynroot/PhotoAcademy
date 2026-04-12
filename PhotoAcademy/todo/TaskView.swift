//
//  ToDoView.swift
//  PhotoAcademy
//
//  Created by ynroot on 11/04/2026.
//

import SwiftUI

struct TaskView: View {
    @State private var taskCount: Int = 0
    @State private var tasks: [TaskModel] = [
        TaskModel(title: "Learn Swift 1", isCompleted: true),
        TaskModel(title: "Learn SwiftUI 2"),
        TaskModel(title: "Learn SwiftUI 3"),
    ]
    @State private var newTaskTitle = ""
    
    var body: some View {
        VStack{
            Text("Task Tracker")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom)
            HStack{
                TextField("New task",text: $newTaskTitle)
                    .textFieldStyle(.roundedBorder)
                Button("Add"){
                    addTask()
                }
                .buttonStyle(.borderedProminent)
                .disabled(newTaskTitle.isEmpty)
            }
            
            // LIST OF TASKS
//                List {
//                    ForEach(tasks.sorted { !$0.isCompleted && $1.isCompleted}) { task in
//                        HStack{
//                            /*@START_MENU_TOKEN@*/Text(task.title)/*@END_MENU_TOKEN@*/
//                                .strikethrough(task.isCompleted)
//                            Image(systemName: task.isCompleted ? "checkmark.seal.fill" : "circlebadge")
//                        }
//                        .onTapGesture {
//                            toggleTask(task)
//                            print("toggle task id: \(task.id)")
//                        }
//
//                    }
//                    .onDelete(perform: deleteTask)
//                }
            let orderedTasks = tasks.sorted { !$0.isCompleted && $1.isCompleted }

            List {
                if orderedTasks.isEmpty {
                    Text("No tasks available")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(orderedTasks) { task in
                        HStack {
                            Text(task.title)
                                .strikethrough(task.isCompleted)
                            Image(systemName: task.isCompleted ? "checkmark.seal.fill" : "circlebadge")
                        }
                        .onTapGesture {
                            toggleTask(task)
                        }
                    }
                    .onDelete(perform: deleteTask)
                }
            }

           
        }
        .padding()
    }
    
    private func addTask() {
        let newTask = TaskModel(title: newTaskTitle)
        tasks.append(newTask)
        newTaskTitle = ""
    }
    
    private func toggleTask(_ task: TaskModel){
        if let index = tasks.firstIndex(where: { $0.id == task.id} ){
            tasks[index].isCompleted.toggle()
        }
    }
    
    private func deleteTask(at offsets: IndexSet){
        tasks.remove(atOffsets: offsets)
    }
}

#Preview {
    TaskView()
}
