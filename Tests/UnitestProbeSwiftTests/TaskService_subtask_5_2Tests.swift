import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_5_2Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-5-2-1 | Rename an existing task updates its title while retaining its ID.
    func test_subtask_5_2_1_renamesExistingTaskAndRetainsID() throws {
        let service = TaskService()
        let task = service.add(title: "Draft proposal")

        _ = try service.updateTitle(id: task.id, title: "Send proposal")

        let renamedTask = try XCTUnwrap(service.list().first(where: { $0.id == task.id }))
        XCTAssertEqual(renamedTask.id, task.id)
        XCTAssertEqual(renamedTask.title, "Send proposal")
    }

    // GENERATED_TEST_CASE: subtask-5-2-2 | Rename preserves a task's completed state.
    func test_subtask_5_2_2_renamePreservesCompletionState() throws {
        let service = TaskService()
        let task = service.add(title: "Review contract")
        _ = try service.complete(id: task.id)

        _ = try service.updateTitle(id: task.id, title: "Review signed contract")

        let renamedTask = try XCTUnwrap(service.list().first(where: { $0.id == task.id }))
        XCTAssertTrue(renamedTask.completed)
    }

    // GENERATED_TEST_CASE: subtask-5-2-3 | Rename with an unknown ID fails explicitly and leaves existing tasks unchanged.
    func test_subtask_5_2_3_renameUnknownIDFailsWithoutMutatingExistingTask() {
        let service = TaskService()
        let existingTask = service.add(title: "Keep unchanged")

        XCTAssertThrowsError(try service.updateTitle(id: "unknown-task-id", title: "New title")) { error in
            XCTAssertEqual(error as? TaskServiceError, .taskNotFound)
        }

        XCTAssertEqual(service.list(), [existingTask])
    }

    // GENERATED_TEST_CASE: subtask-5-2-4 | Rename rejects a blank title and retains the original title.
    func test_subtask_5_2_4_renameBlankTitleFailsWithoutChangingTitle() {
        let service = TaskService()
        let task = service.add(title: "Original title")

        XCTAssertThrowsError(try service.updateTitle(id: task.id, title: "  \n\t  ")) { error in
            XCTAssertEqual(error as? TaskServiceError, .invalidTitle)
        }

        XCTAssertEqual(service.list().first(where: { $0.id == task.id })?.title, "Original title")
    }
}
