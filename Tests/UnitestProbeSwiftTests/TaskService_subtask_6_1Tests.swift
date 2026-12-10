import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_6_1Tests: XCTestCase {
    // subtask-6-1-01
    func testRemoveExistingTaskRemovesOnlyMatchingTask() {
        let service = TaskService()
        let taskToRemove = service.add(title: "Remove me")
        let taskToKeep = service.add(title: "Keep me")

        XCTAssertTrue(service.remove(id: taskToRemove.id))

        XCTAssertEqual(service.list(), [taskToKeep])
    }

    // subtask-6-1-02
    func testRemoveUnknownIDFromPopulatedServiceReturnsFailureAndPreservesTasks() {
        let service = TaskService()
        let firstTask = service.add(title: "First task")
        let secondTask = service.add(title: "Second task")

        XCTAssertFalse(service.remove(id: "unknown-task-id"))

        XCTAssertEqual(service.list(), [firstTask, secondTask])
    }

    // subtask-6-1-03
    func testRemoveUnknownIDFromEmptyServiceReturnsFailureAndKeepsListEmpty() {
        let service = TaskService()

        XCTAssertFalse(service.remove(id: "unknown-task-id"))

        XCTAssertTrue(service.list().isEmpty)
    }
}
