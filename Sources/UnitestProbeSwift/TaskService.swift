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
    case blankTitle
    case taskNotFound
}

public final class TaskService {
    private var items: [TaskItem] = []

    public init() {}

    /// Adds a task while preserving the original non-throwing API for existing clients.
    public func add(title: String) -> TaskItem {
        let item = TaskItem(id: UUID().uuidString, title: title)
        items.append(item)
        return item
    }

    /// Adds a task after rejecting empty or whitespace-only titles.
    public func addValidated(title: String) throws -> TaskItem {
        try validate(title: title)
        return add(title: title)
    }

    public func rename(id: String, title: String) throws -> TaskItem {
        try validate(title: title)

        guard let index = items.firstIndex(where: { $0.id == id }) else {
            throw TaskServiceError.taskNotFound
        }
        items[index].title = title
        return items[index]
    }

    public func list() -> [TaskItem] { items }

    private func validate(title: String) throws {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw TaskServiceError.blankTitle
        }
    }
}
