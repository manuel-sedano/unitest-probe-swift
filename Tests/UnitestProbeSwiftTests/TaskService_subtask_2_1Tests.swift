import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_2_1Tests: XCTestCase {
    // subtask-2-1-TC-01
    func testAddReturnsTaskWithProvidedTitleNonEmptyIDAndIncompleteStatus() {
        let service = TaskService()

        let created = service.add(title: "Buy groceries")

        XCTAssertEqual(created.title, "Buy groceries")
        XCTAssertFalse(created.id.isEmpty)
        XCTAssertFalse(created.completed)
    }

    // subtask-2-1-TC-02
    func testAddMultipleTasksAssignsDistinctIDsAndListsThemInInsertionOrder() {
        let service = TaskService()

        let first = service.add(title: "First task")
        let second = service.add(title: "Second task")

        XCTAssertFalse(first.id.isEmpty)
        XCTAssertFalse(second.id.isEmpty)
        XCTAssertNotEqual(first.id, second.id)
        XCTAssertEqual(service.list(), [first, second])
    }
}
