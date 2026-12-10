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
    case unknownID
}

public final class TaskService {
    private var items: [TaskItem] = []

    public init() {}

    /// Legacy convenience API retained for existing clients using valid titles.
    public func add(title: String) -> TaskItem {
        precondition(!title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "Task title must not be blank")
        let item = TaskItem(id: UUID().uuidString, title: title)
        items.append(item)
        return item
    }

    /// Adds a task while reporting validation failures to the caller.
    public func create(title: String) throws -> TaskItem {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw TaskServiceError.blankTitle
        }
        return add(title: title)
    }

    public func list() -> [TaskItem] {
        items
    }

    public func complete(id: String) throws {
        let index = try index(of: id)
        items[index].completed = true
    }

    public func rename(id: String, title: String) throws {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw TaskServiceError.blankTitle
        }
        let index = try index(of: id)
        items[index].title = title
    }

    public func delete(id: String) throws {
        let index = try index(of: id)
        items.remove(at: index)
    }

    private func index(of id: String) throws -> Int {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            throw TaskServiceError.unknownID
        }
        return index
    }
}
