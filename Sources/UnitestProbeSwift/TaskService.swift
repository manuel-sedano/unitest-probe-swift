import Foundation

public struct TaskItem: Equatable {
    public var id: String
    public var title: String
    public var completed: Bool

    public init(id: String, title: String, completed: Bool = false) {
        self.id = id
        self.title = title
        self.completed = completed
    }
}

public final class TaskService {
    private var items: [TaskItem] = []

    public init() {}

    public func add(title: String) -> TaskItem {
        let item = TaskItem(id: UUID().uuidString, title: title)
        items.append(item)
        return item
    }

    public func list() -> [TaskItem] {
        items
    }

    @discardableResult
    public func complete(id: String) -> Bool {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return false
        }
        items[index].completed = true
        return true
    }

    @discardableResult
    public func rename(id: String, title: String) -> Bool {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              let index = items.firstIndex(where: { $0.id == id }) else {
            return false
        }
        items[index].title = title
        return true
    }

    @discardableResult
    public func delete(id: String) -> Bool {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return false
        }
        items.remove(at: index)
        return true
    }
}
