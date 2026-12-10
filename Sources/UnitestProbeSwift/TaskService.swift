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
    case invalidTitle
    case taskNotFound
}

public final class TaskService {
    private var items: [TaskItem] = []

    public init() {}

    /// Adds a task when its title contains non-whitespace characters.
    /// Invalid titles are not persisted.
    @discardableResult
    public func add(title: String) -> TaskItem {
        let item = TaskItem(id: UUID().uuidString, title: title)
        guard isValid(title: title) else { return item }

        items.append(item)
        return item
    }

    public func list() -> [TaskItem] {
        items
    }

    @discardableResult
    public func complete(id: String) throws -> TaskItem {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            throw TaskServiceError.taskNotFound
        }

        items[index].completed = true
        return items[index]
    }

    @discardableResult
    public func rename(id: String, title: String) throws -> TaskItem {
        guard isValid(title: title) else {
            throw TaskServiceError.invalidTitle
        }
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            throw TaskServiceError.taskNotFound
        }

        items[index].title = title
        return items[index]
    }

    @discardableResult
    public func delete(id: String) throws -> TaskItem {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            throw TaskServiceError.taskNotFound
        }

        return items.remove(at: index)
    }

    private func isValid(title: String) -> Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
