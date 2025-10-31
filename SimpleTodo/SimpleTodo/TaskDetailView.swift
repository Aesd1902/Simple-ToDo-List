import SwiftUI
import CoreData


struct TaskDetailView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var taskCopy: Task
    @ObservedObject var store: TaskStore

    init(task: Task, store: TaskStore) {
        self._taskCopy = State(initialValue: task)
        self.store = store
    }

    var body: some View {
        Form {
            Section {
                TextField("Title", text: $taskCopy.title)
            }
            Section {
                Toggle(isOn: $taskCopy.isDone) {
                    Text("Completed")
                }
            }
            Section(header: Text("Notes")) {
                TextEditor(text: Binding(get: { taskCopy.notes ?? "" },
                                       set: { taskCopy.notes = $0 }))
                    .frame(minHeight: 120)
            }
            Section {
                Button(role: .destructive) {
                    if let idx = store.tasks.firstIndex(where: { $0.id == taskCopy.id }) {
                        store.tasks.remove(at: idx)
                        presentationMode.wrappedValue.dismiss()
                    }
                } label: {
                    Text("Delete Task")
                }
            }
        }
        .navigationTitle("Task Details")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    taskCopy.title = taskCopy.title.trimmingCharacters(in: .whitespacesAndNewlines)
                    store.update(taskCopy)
                    presentationMode.wrappedValue.dismiss()
                }
                .disabled(taskCopy.title.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
    }
}
