

import SwiftUI
import SwiftData

struct TaskView: View {
    @Query private var tasks: [TaskModel]
    @Environment(\.modelContext) private var modelContext
    @State private var newTaskTitle = ""
    @State private var showToast = false
    @State private var toastMessage = ""

    
    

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
                                Image(systemName: task.iconName)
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
            .overlay(alignment: .bottom) {
                if showToast {
                    ToastView(message: toastMessage)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .padding(.bottom, 20)
                }
            }


            
        }
        .onAppear {
            print("Tasks count: \(tasks.count)")
        }
        
    }

    // MARK: - CRUD

    private func addTask() {
        let newTask = TaskModel(title: newTaskTitle, iconName: defaultTaskIcon)
        modelContext.insert(newTask)
        newTaskTitle = ""
        
        showToastMessage("Task added")
        
    }

    private func toggleTask(_ task: TaskModel) {
        task.isCompleted.toggle()
        
        showToastMessage("Task finished")
    }

    private func deleteTask(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(tasks[index])
        }
        showToastMessage("Task deleted")
    }
    
    private func showToastMessage(_ message: String) {
        toastMessage = message

        withAnimation {
            showToast = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                showToast = false
            }
        }
    }

}

#Preview {
    TaskView()
        .modelContainer(for: TaskModel.self, inMemory: true)
}
