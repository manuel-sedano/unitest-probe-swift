import Foundation

/// A persistence-independent representation of a task.
public struct TaskItem: Equatable, Identifiable {
    public var id: String
    public var title: String
    public var completed: Bool

    public init(id: String, title: String, completed: Bool = false) {
        self.id = id
        self.title = title
        self.completed = completed
    }

    /// A title is meaningful only when it contains at least one non-whitespace character.
    public static func isValidTitle(_ title: String) -> Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}

/// The database representation of a task.
///
/// `sortOrder` is persisted rather than inferred from retrieval order, and `version`
/// is incremented on every mutable-record update for optimistic concurrency control.
public struct TaskRecord: Equatable, Identifiable {
    public let id: String
    public let title: String
    public let completed: Bool
    public let sortOrder: Int
    public let version: Int

    public init(id: String, title: String, completed: Bool, sortOrder: Int, version: Int) {
        self.id = id
        self.title = title
        self.completed = completed
        self.sortOrder = sortOrder
        self.version = version
    }
}

/// The storage operations supplied by a durable task persistence implementation.
/// Database implementations should map `save`, `load`, and `update` to a transaction
/// and enforce the supplied version in the update predicate.
public protocol TaskPersistenceBoundary {
    func save(_ record: TaskRecord) throws
    func load() throws -> [TaskRecord]
    func update(_ record: TaskRecord, expectedVersion: Int) throws -> TaskRecord
}

public enum TaskPersistenceError: Error, Equatable {
    case recordNotFound(id: String)
}

/// Applies task persistence rules independently of a particular database driver.
public final class TaskPersistenceAdapter {
    private let boundary: TaskPersistenceBoundary

    public init(boundary: TaskPersistenceBoundary) {
        self.boundary = boundary
    }

    public func save(_ record: TaskRecord) throws {
        try boundary.save(record)
    }

    /// Lists records by their persisted ordering metadata.  Identity breaks ties so
    /// the result remains deterministic even if corrupt or legacy data shares an order.
    public func list() throws -> [TaskRecord] {
        try boundary.load().sorted {
            if $0.sortOrder == $1.sortOrder {
                return $0.id < $1.id
            }
            return $0.sortOrder < $1.sortOrder
        }
    }

    /// Persists a completion change only when the caller holds the current record version.
    @discardableResult
    public func updateCompletion(id: String, completed: Bool, expectedVersion: Int) throws -> TaskRecord {
        guard let current = try boundary.load().first(where: { $0.id == id }) else {
            throw TaskPersistenceError.recordNotFound(id: id)
        }

        let updated = TaskRecord(
            id: current.id,
            title: current.title,
            completed: completed,
            sortOrder: current.sortOrder,
            version: expectedVersion + 1
        )
        return try boundary.update(updated, expectedVersion: expectedVersion)
    }
}

public enum TaskValidationError: Error, Equatable {
    case blankTitle
}

public final class TaskService {
    private var items: [TaskItem] = []

    public init() {}

    /// Adds a task using the original convenience API.
    ///
    /// Call `create(title:)` when input can be invalid so callers can handle the
    /// validation error instead of violating the task invariant.
    public func add(title: String) -> TaskItem {
        do {
            return try create(title: title)
        } catch {
            preconditionFailure("A task title must not be blank")
        }
    }

    /// Creates a new incomplete task after validating its title.
    @discardableResult
    public func create(title: String) throws -> TaskItem {
        try validate(title: title)
        let item = TaskItem(id: UUID().uuidString, title: title)
        items.append(item)
        return item
    }

    /// Returns tasks in their insertion order.
    public func list() -> [TaskItem] {
        items
    }

    /// Switches a task between its only two completion states.
    @discardableResult
    public func toggleCompletion(id: String) -> TaskItem? {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return nil
        }
        items[index].completed.toggle()
        return items[index]
    }

    /// Replaces a task title without changing its completion state.
    @discardableResult
    public func updateTitle(id: String, title: String) throws -> TaskItem? {
        try validate(title: title)
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return nil
        }
        items[index].title = title
        return items[index]
    }

    /// Removes a task by its persistence-independent identity.
    @discardableResult
    public func delete(id: String) -> Bool {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return false
        }
        items.remove(at: index)
        return true
    }

    private func validate(title: String) throws {
        guard TaskItem.isValidTitle(title) else {
            throw TaskValidationError.blankTitle
        }
    }
}
