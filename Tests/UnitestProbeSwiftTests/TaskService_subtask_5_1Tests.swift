import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_5_1Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-5-1-01 | updateTitle updates the selected task and leaves other tasks unchanged.
    func test_subtask_5_1_01_updatesSelectedTaskTitleOnly() throws {
        let service = TaskService()
        let taskToRename = service.add(title: "Buy groceries")
        let untouchedTask = service.add(title: "Walk the dog")

        let updatedTask = try service.updateTitle(id: taskToRename.id, title: "Buy vegetables")

        XCTAssertEqual(updatedTask.title, "Buy vegetables")
        let tasks = service.list()
        XCTAssertEqual(tasks.first(where: { $0.id == taskToRename.id })?.title, "Buy vegetables")
        XCTAssertEqual(tasks.first(where: { $0.id == untouchedTask.id })?.title, "Walk the dog")
    }

    // GENERATED_TEST_CASE: subtask-5-1-02 | updateTitle retains an existing task's id and completion state.
    func test_subtask_5_1_02_preservesIdentityAndCompletionState() throws {
        let service = TaskService()
        let task = service.add(title: "Submit report")
        let completedTask = try service.complete(id: task.id)

        let updatedTask = try service.updateTitle(id: task.id, title: "Submit final report")

        XCTAssertEqual(updatedTask.id, task.id)
        XCTAssertTrue(updatedTask.completed)
        XCTAssertEqual(completedTask.id, updatedTask.id)
        XCTAssertTrue(service.list().first(where: { $0.id == task.id })?.completed ?? false)
    }

    // GENERATED_TEST_CASE: subtask-5-1-03 | updateTitle reports an unknown id and does not alter stored tasks.
    func test_subtask_5_1_03_rejectsUnknownIdentifierWithoutMutatingTasks() {
        let service = TaskService()
        let existingTask = service.add(title: "Keep this title")

        XCTAssertThrowsError(try service.updateTitle(id: "missing-id", title: "Replacement")) { error in
            XCTAssertEqual(error as? TaskServiceError, .taskNotFound)
        }

        XCTAssertEqual(service.list(), [existingTask])
    }

    // GENERATED_TEST_CASE: subtask-5-1-04 | updateTitle rejects empty and whitespace-only titles without changing the stored title.
    func test_subtask_5_1_04_rejectsBlankTitlesWithoutMutatingTask() {
        let service = TaskService()
        let task = service.add(title: "Original title")

        XCTAssertThrowsError(try service.updateTitle(id: task.id, title: "")) { error in
            XCTAssertEqual(error as? TaskServiceError, .invalidTitle)
        }
        XCTAssertThrowsError(try service.updateTitle(id: task.id, title: " \n\t ")) { error in
            XCTAssertEqual(error as? TaskServiceError, .invalidTitle)
        }

        XCTAssertEqual(service.list().first(where: { $0.id == task.id })?.title, "Original title")
    }
}
