////
////  ToDoView.swift
////  PhotoAcademy
////
////  Created by ynroot on 11/04/2026.
////
//
//import SwiftUI
//import SwiftData
//
//struct TaskView: View {
//    @State private var taskCount: Int = 0
//    @Query private var tasks:[TaskModel] // taskModel class
//    @Environment(\.modelContext) private var modelContext
//    @State private var newTaskTitle = ""
//    
//    var body: some View {
//        
//        VStack{
//            
//            // LIST OF TASKS
//            let orderedTasks = tasks.sorted { !$0.isCompleted && $1.isCompleted }
//            
//            NavigationStack{
//                HStack{
//                    TextField("New task",text: $newTaskTitle)
//                        .textFieldStyle(.roundedBorder)
//                    Button("Add"){
//                        addTask()
//                    }
//                    .buttonStyle(.borderedProminent)
//                    .disabled(newTaskTitle.isEmpty)
//                }
//                .padding()
//                List {
//                    
//                    if orderedTasks.isEmpty {
//                        Text("No tasks available")
//                            .foregroundStyle(.secondary)
//                    } else {
//                        ForEach(orderedTasks) { task in
//                            HStack {
//                                Text(task.title)
//                                    .strikethrough(task.isCompleted)
//                                Image(systemName: task.isCompleted ? "checkmark.seal.fill" : "circlebadge")
//                            }
//                            .onTapGesture {
//                                toggleTask(task)
//                            }
//                        }
//                        .onDelete(perform: deleteTask)
//                    }
//                }
//                .navigationTitle("Tasks Tracker")
//            }
//
//           
//        }
//        .onAppear {
//                print("Tasks count: \(tasks.count)")
//            }
//    }
//    
//    private func addTask() {
//        let newTask = TaskModel(title: newTaskTitle)
//        modelContext.insert(newTask) // save to database
//        newTaskTitle = ""
//    }
//    
//    private func toggleTask(_ task: TaskModel){
//        task.isCompleted.toggle() // autosave to database
//        }
//    
//    private func deleteTask(at offsets: IndexSet) {
//        for index in offsets {
//            modelContext.delete(tasks[index])
//        }
//    }
//}
//    
//    
//
//
//
//#Preview {
//    TaskView()
//        .modelContainer(for: TaskModel.self, inMemory: true)
//}
//


import SwiftUI
import SwiftData

struct TaskView: View {
    @Query private var tasks: [TaskModel]
    @Environment(\.modelContext) private var modelContext
    @State private var newTaskTitle = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {

                // INPUT BAR
                HStack {
                    TextField("New task", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)

                    Button("Add") {
                        addTask()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(newTaskTitle.isEmpty)
                }
                .padding(.horizontal)

                // SORTED TASKS
                let orderedTasks = tasks.sorted { !$0.isCompleted && $1.isCompleted }

                // LIST
                List {
                    if orderedTasks.isEmpty {
                        Text("No tasks available")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(orderedTasks) { task in
                            HStack {
                                Text(task.title)
                                    .strikethrough(task.isCompleted)

                                Spacer()

                                Image(systemName: task.isCompleted ? "checkmark.seal.fill" : "circlebadge")
                                    .foregroundStyle(task.isCompleted ? .green : .gray)
                            }
                            .contentShape(Rectangle()) // makes whole row tappable
                            .onTapGesture {
                                toggleTask(task)
                            }
                        }
                        .onDelete(perform: deleteTask)
                    }
                }
            }
            .navigationTitle("Task Tracker")
        }
        .onAppear {
            print("Tasks count: \(tasks.count)")
        }
    }

    // MARK: - CRUD

    private func addTask() {
        let newTask = TaskModel(title: newTaskTitle)
        modelContext.insert(newTask)
        newTaskTitle = ""
    }

    private func toggleTask(_ task: TaskModel) {
        task.isCompleted.toggle()
    }

    private func deleteTask(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(tasks[index])
        }
    }
}

#Preview {
    TaskView()
        .modelContainer(for: TaskModel.self, inMemory: true)
}
