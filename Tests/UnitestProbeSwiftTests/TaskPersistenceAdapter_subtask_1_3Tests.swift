import XCTest
@testable import UnitestProbeSwift

final class TaskPersistenceAdapterSubtask13Tests: XCTestCase {
    // subtask-1-3-01
    func testSubtask1301_persistsAndReloadsEveryTaskRecordField() throws {
        let boundary = FakeTaskPersistenceBoundary()
        let adapter = TaskPersistenceAdapter(boundary: boundary)
        let saved = TaskRecord(
            id: "task-17",
            title: "Book dentist",
            completed: false,
            sortOrder: 17,
            version: 0
        )

        try adapter.save(saved)

        XCTAssertEqual(try adapter.list(), [saved])
    }

    // subtask-1-3-02
    func testSubtask1302_listsRecordsByStableOrderingMetadataAfterAdapterRecreation() throws {
        let boundary = FakeTaskPersistenceBoundary()
        let firstAdapter = TaskPersistenceAdapter(boundary: boundary)
        let laterOrder = TaskRecord(id: "later", title: "Later", completed: false, sortOrder: 20, version: 0)
        let earlierOrder = TaskRecord(id: "earlier", title: "Earlier", completed: false, sortOrder: 10, version: 0)

        try firstAdapter.save(laterOrder)
        try firstAdapter.save(earlierOrder)

        let reloadedAdapter = TaskPersistenceAdapter(boundary: boundary)
        XCTAssertEqual(try reloadedAdapter.list().map(\.id), [earlierOrder.id, laterOrder.id])
    }

    // subtask-1-3-03
    func testSubtask1303_persistsCompletionChangesWithoutChangingIdentityTitleOrOrder() throws {
        let adapter = TaskPersistenceAdapter(boundary: FakeTaskPersistenceBoundary())
        let original = TaskRecord(id: "task-1", title: "Submit report", completed: false, sortOrder: 4, version: 0)
        try adapter.save(original)

        let updated = try adapter.updateCompletion(id: original.id, completed: true, expectedVersion: original.version)

        XCTAssertEqual(updated.id, original.id)
        XCTAssertEqual(updated.title, original.title)
        XCTAssertEqual(updated.sortOrder, original.sortOrder)
        XCTAssertTrue(updated.completed)
        XCTAssertEqual(try adapter.list(), [updated])
    }

    // subtask-1-3-04
    func testSubtask1304_rejectsStaleVersionWithoutOverwritingPersistedRecord() throws {
        let adapter = TaskPersistenceAdapter(boundary: FakeTaskPersistenceBoundary())
        let original = TaskRecord(id: "task-2", title: "Pay bill", completed: false, sortOrder: 8, version: 0)
        try adapter.save(original)

        let currentUpdate = try adapter.updateCompletion(id: original.id, completed: true, expectedVersion: 0)
        XCTAssertEqual(currentUpdate.version, 1)

        XCTAssertThrowsError(
            try adapter.updateCompletion(id: original.id, completed: false, expectedVersion: original.version)
        )
        XCTAssertEqual(try adapter.list(), [currentUpdate])
    }

    // subtask-1-3-05
    func testSubtask1305_returnsEmptyListForNewPersistenceBoundary() throws {
        let adapter = TaskPersistenceAdapter(boundary: FakeTaskPersistenceBoundary())

        XCTAssertEqual(try adapter.list(), [])
    }
}

/// A deliberately unordered, process-local stand-in for the database boundary.
/// The adapter, rather than this fake, must supply ordering and update semantics.
private final class FakeTaskPersistenceBoundary: TaskPersistenceBoundary {
    private var records: [TaskRecord] = []

    func save(_ record: TaskRecord) throws {
        records.append(record)
    }

    func load() throws -> [TaskRecord] {
        Array(records.reversed())
    }

    func update(_ record: TaskRecord, expectedVersion: Int) throws -> TaskRecord {
        guard let index = records.firstIndex(where: { $0.id == record.id }) else {
            throw FakeBoundaryError.missingRecord
        }
        guard records[index].version == expectedVersion else {
            throw FakeBoundaryError.staleVersion
        }
        records[index] = record
        return record
    }

    private enum FakeBoundaryError: Error {
        case missingRecord
        case staleVersion
    }
}
