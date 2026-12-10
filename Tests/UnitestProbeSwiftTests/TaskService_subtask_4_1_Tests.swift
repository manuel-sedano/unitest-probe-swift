import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask4_1Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-4-1-TC-01 | Complete an existing task by ID
    func test_subtask_4_1_TC_01_completesOnlyTheSelectedTask() {
        let service = TaskService()
        let selectedTask = service.add(title: "selected")
        let otherTask = service.add(title: "other")

        XCTAssertNoThrow(try service.complete(id: selectedTask.id))

        let tasksByID = Dictionary(uniqueKeysWithValues: service.list().map { ($0.id, $0) })
        XCTAssertEqual(tasksByID[selectedTask.id]?.completed, true)
        XCTAssertEqual(tasksByID[otherTask.id]?.completed, false)
    }

    // GENERATED_TEST_CASE: subtask-4-1-TC-02 | Expose the selected completion semantics
    func test_subtask_4_1_TC_02_completingAnAlreadyCompletedTaskIsIdempotent() {
        let service = TaskService()
        let task = service.add(title: "repeatable")

        XCTAssertNoThrow(try service.complete(id: task.id))
        XCTAssertNoThrow(try service.complete(id: task.id))

        XCTAssertEqual(service.list().first(where: { $0.id == task.id })?.completed, true)
    }

    // GENERATED_TEST_CASE: subtask-4-1-TC-03 | Reject an unknown task ID explicitly
    func test_subtask_4_1_TC_03_rejectsUnknownIDWithoutChangingExistingTasks() {
        let service = TaskService()
        let task = service.add(title: "preserved")

        XCTAssertThrowsError(try service.complete(id: "unknown-task-id"))

        XCTAssertEqual(service.list(), [task])
    }
}
