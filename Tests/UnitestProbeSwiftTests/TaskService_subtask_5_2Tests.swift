import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask5_2Tests: XCTestCase {
    // Test ID: subtask-5-2-1
    func testRenameExistingTaskRetainsItsIDAndTaskCount() throws {
        let service = TaskService()
        let task = service.add(title: "Original title")
        let otherTask = service.add(title: "Unchanged title")

        try service.updateTitle(id: task.id, title: "Replacement title")

        let tasks = service.list()
        XCTAssertEqual(tasks.count, 2)
        XCTAssertEqual(tasks.first(where: { $0.id == task.id })?.id, task.id)
        XCTAssertEqual(tasks.first(where: { $0.id == task.id })?.title, "Replacement title")
        XCTAssertEqual(tasks.first(where: { $0.id == otherTask.id }), otherTask)
    }

    // Test ID: subtask-5-2-3
    func testRenameUnknownIDThrowsUnknownIDAndLeavesTasksUnchanged() {
        let service = TaskService()
        let task = service.add(title: "Existing title")
        let initialTasks = service.list()

        XCTAssertThrowsError(try service.updateTitle(id: "missing-task-id", title: "Replacement title")) { error in
            XCTAssertEqual(error as? TaskServiceError, .unknownID)
        }

        XCTAssertEqual(service.list(), initialTasks)
        XCTAssertEqual(service.list(), [task])
    }
}
