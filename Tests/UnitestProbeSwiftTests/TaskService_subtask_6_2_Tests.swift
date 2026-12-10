import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask62Tests: XCTestCase {
    func test_subtask_6_2_1_deletingExistingTaskShrinksListAndPreservesOtherTask() {
        // GENERATED_TEST_CASE: subtask-6-2-1 | Delete an existing task after adding multiple tasks.
        let service = TaskService()
        let taskToDelete = service.add(title: "task to delete")
        let retainedTask = service.add(title: "task to retain")

        let removed = service.remove(id: taskToDelete.id)
        let remainingTasks = service.list()

        XCTAssertTrue(removed)
        XCTAssertEqual(remainingTasks.count, 1)
        XCTAssertFalse(remainingTasks.contains(where: { $0.id == taskToDelete.id }))
        XCTAssertEqual(remainingTasks, [retainedTask])
    }

    func test_subtask_6_2_2_deletingUnknownTaskReportsFailureAndLeavesListUnchanged() {
        // GENERATED_TEST_CASE: subtask-6-2-2 | Delete an unknown task ID.
        let service = TaskService()
        let existingTask = service.add(title: "existing task")
        let initialTasks = service.list()

        let removed = service.remove(id: "unknown-task-id")

        XCTAssertFalse(removed)
        XCTAssertEqual(service.list(), initialTasks)
        XCTAssertEqual(service.list(), [existingTask])
    }
}
