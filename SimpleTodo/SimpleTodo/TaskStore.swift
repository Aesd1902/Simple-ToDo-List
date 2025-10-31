import Foundation
import Combine
import SwiftUI

final class TaskStore: ObservableObject {
    @Published var tasks: [Task] = []
    private let saveKey = "SimpleTodo.tasks.v1"
    private var cancellables = Set<AnyCancellable>()

    init() {
        load()
        // Save automatically when tasks change
        $tasks
            .sink { [weak self] _ in
                self?.save()
            }
            .store(in: &cancellables)
    }

    // MARK: - CRUD
    func add(_ task: Task) {
        tasks.insert(task, at: 0) // newest at top
    }

    func update(_ task: Task) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx] = task
    }

    func remove(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

    func move(from: IndexSet, to: Int) {
        tasks.move(fromOffsets: from, toOffset: to)
    }

    func toggleDone(_ task: Task) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx].isDone.toggle()
    }

    // MARK: - Persistence
    private func save() {
        do {
            let data = try JSONEncoder().encode(tasks)
            UserDefaults.standard.set(data, forKey: saveKey)
        } catch {
            print("Save failed:", error)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: saveKey) else {
            // seed with example tasks
            tasks = [
                Task(title: "Welcome to SimpleTodo", notes: "This is a sample task. Swipe to delete or tap to edit."),
            ]
            return
        }
        do {
            tasks = try JSONDecoder().decode([Task].self, from: data)
        } catch {
            print("Load failed:", error)
            tasks = []
        }
    }
}
