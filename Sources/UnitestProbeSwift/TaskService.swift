import Foundation
public struct TaskItem: Equatable {
    public var id: String
    public var title: String
    public var completed: Bool
    public init(id: String, title: String, completed: Bool = false) {
        self.id = id; self.title = title; self.completed = completed
    }
}
public final class TaskService {
    private var items: [TaskItem] = []
    public init() {}
    public func add(title: String) -> TaskItem {
        let item = TaskItem(id: UUID().uuidString, title: title)
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return item
        }
        items.append(item)
        return item
    }
    public func list() -> [TaskItem] { items }
}
