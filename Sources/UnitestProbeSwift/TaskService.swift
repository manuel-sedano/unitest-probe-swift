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
        items.append(item); return item
    }
    public func list() -> [TaskItem] { items }

    /// Removes the task with the supplied identifier.
    /// - Returns: `true` when a matching task was removed; otherwise, `false`.
    @discardableResult
    public func remove(id: String) -> Bool {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return false
        }

        items.remove(at: index)
        return true
    }
}
