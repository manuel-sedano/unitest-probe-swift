import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask102Tests: XCTestCase {
    // GENERATED_TEST_CASE: task-10-2-01 | The XCTest suite is runnable from the Swift Package Manager test target and verifies task addition.
    func test_task_10_2_01_testAdd() {
        let service = TaskService()

        let item = service.add(title: "native runner task")

        XCTAssertEqual(item.title, "native runner task")
        XCTAssertEqual(service.list(), [item])
    }

    // GENERATED_TEST_CASE: task-10-2-02 | Creating a nonblank task generates an id, preserves its title, defaults it to incomplete, and lists it.
    func test_task_10_2_02_createNonblankTask() throws {
        let service = TaskService()

        let item = try service.create(title: "Buy groceries")

        XCTAssertFalse(item.id.isEmpty)
        XCTAssertEqual(item.title, "Buy groceries")
        XCTAssertFalse(item.completed)
        XCTAssertEqual(service.list(), [item])
    }

    // GENERATED_TEST_CASE: task-10-2-03 | Empty and whitespace-only creation titles fail explicitly without changing the list.
    func test_task_10_2_03_rejectBlankCreationTitles() {
        let service = TaskService()

        XCTAssertThrowsError(try service.create(title: ""))
        XCTAssertThrowsError(try service.create(title: " \n\t "))

        XCTAssertTrue(service.list().isEmpty)
    }

    // GENERATED_TEST_CASE: task-10-2-04 | Completing, renaming, and deleting a task affect only that task and preserve its identity and completion state through rename.
    func test_task_10_2_04_completeRenameAndDeleteExistingTask() throws {
        let service = TaskService()
        let target = try service.create(title: "Target")
        let other = try service.create(title: "Other")

        try service.complete(id: target.id)
        let completedTarget = try XCTUnwrap(service.list().first { $0.id == target.id })
        XCTAssertTrue(completedTarget.completed)
        XCTAssertEqual(service.list().first { $0.id == other.id }, other)

        try service.rename(id: target.id, title: "Renamed target")
        let renamedTarget = try XCTUnwrap(service.list().first { $0.id == target.id })
        XCTAssertEqual(renamedTarget.id, target.id)
        XCTAssertEqual(renamedTarget.title, "Renamed target")
        XCTAssertTrue(renamedTarget.completed)
        XCTAssertEqual(service.list().first { $0.id == other.id }, other)

        try service.delete(id: target.id)
        XCTAssertNil(service.list().first { $0.id == target.id })
        XCTAssertEqual(service.list(), [other])
    }

    // GENERATED_TEST_CASE: task-10-2-05 | Unknown ids fail explicitly, and a blank rename title fails without modifying the existing task.
    func test_task_10_2_05_rejectUnknownIdsAndBlankRename() throws {
        let service = TaskService()
        let task = try service.create(title: "Keep unchanged")
        let unknownID = "unknown-task-id"

        XCTAssertThrowsError(try service.complete(id: unknownID))
        XCTAssertThrowsError(try service.rename(id: unknownID, title: "New title"))
        XCTAssertThrowsError(try service.delete(id: unknownID))
        XCTAssertThrowsError(try service.rename(id: task.id, title: "  \n\t  "))

        XCTAssertEqual(service.list(), [task])
    }
}
