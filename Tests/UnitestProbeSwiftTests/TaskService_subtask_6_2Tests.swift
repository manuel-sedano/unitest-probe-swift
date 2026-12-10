import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_6_2Tests: XCTestCase {
    // subtask-6-2-01
    func testDeleteExistingTaskShrinksListAndRetainsUndeletedTask() {
        let service = TaskService()
        let taskToDelete = service.add(title: "Delete me")
        let taskToKeep = service.add(title: "Keep me")

        XCTAssertTrue(service.remove(id: taskToDelete.id))

        let remainingTasks = service.list()
        XCTAssertEqual(remainingTasks.count, 1)
        XCTAssertEqual(remainingTasks.first, taskToKeep)
        XCTAssertFalse(remainingTasks.contains { $0.id == taskToDelete.id })
    }

    // subtask-6-2-02
    func testDeleteUnknownIDReturnsFailureAndLeavesListUnchanged() {
        let service = TaskService()
        let existingTask = service.add(title: "Existing task")

        XCTAssertFalse(service.remove(id: "unknown-task-id"))
        XCTAssertEqual(service.list(), [existingTask])
    }
}
