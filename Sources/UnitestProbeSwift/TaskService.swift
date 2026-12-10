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

public enum TaskServiceError: Error, Equatable {
    case taskNotFound
    case invalidTitle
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

    public func complete(id: String) throws -> TaskItem {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            throw TaskServiceError.taskNotFound
        }
        items[index].completed = true
        return items[index]
    }

    public func updateTitle(id: String, title: String) throws -> TaskItem {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw TaskServiceError.invalidTitle
        }
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            throw TaskServiceError.taskNotFound
        }
        items[index].title = title
        return items[index]
    }
}
