import SwiftUI
import CoreData


struct EditTaskView: View {
    @ObservedObject var task: TaskEntity
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.presentationMode) private var presentationMode

    var body: some View {
        Form {
            Section(header: Text("Title")) {
                TextField("Task title", text: Binding(
                    get: { task.title ?? "" },
                    set: { task.title = $0 }
                ))
            }

            Section(header: Text("Notes")) {
                TextEditor(text: Binding(
                    get: { task.note ?? "" },
                    set: { task.note = $0 }
                ))
                .frame(height: 100)
            }

            Section {
                Toggle("Completed", isOn: Binding(
                    get: { task.isCompleted },
                    set: { task.isCompleted = $0 }
                ))
            }

            Section {
                Button(role: .destructive) {
                    deleteTask()
                } label: {
                    Label("Delete Task", systemImage: "trash")
                }
            }
        }
        .navigationTitle("Edit Task")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    saveChanges()
                    presentationMode.wrappedValue.dismiss()
                }
            }
        }
    }

    private func saveChanges() {
        do {
            try viewContext.save()
        } catch {
            print("Save failed: \(error.localizedDescription)")
        }
    }

    private func deleteTask() {
        viewContext.delete(task)
        saveChanges()
        presentationMode.wrappedValue.dismiss()
    }
}
