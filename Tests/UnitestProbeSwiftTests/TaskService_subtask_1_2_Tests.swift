import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_1_2_Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-1-2-TC-01 | Add a task to a new in-memory service
    func test_subtask_1_2_TC_01_addReturnsIncompleteTaskAndListsItImmediately() {
        let service = TaskService()

        let added = service.add(title: "Buy groceries")

        XCTAssertFalse(added.id.isEmpty)
        XCTAssertEqual(added.title, "Buy groceries")
        XCTAssertFalse(added.completed)
        XCTAssertEqual(service.list(), [added])
    }

    // GENERATED_TEST_CASE: subtask-1-2-TC-02 | List multiple created tasks
    func test_subtask_1_2_TC_02_listReturnsAllAddedTasksInInsertionOrder() {
        let service = TaskService()

        let first = service.add(title: "First task")
        let second = service.add(title: "Second task")

        XCTAssertEqual(service.list(), [first, second])
    }

    // GENERATED_TEST_CASE: subtask-1-2-TC-03 | Reject blank task titles on creation
    func test_subtask_1_2_TC_03_addRejectsEmptyAndWhitespaceOnlyTitlesWithoutMutation() {
        let emptyTitleService = TaskService()
        let whitespaceTitleService = TaskService()

        _ = emptyTitleService.add(title: "")
        _ = whitespaceTitleService.add(title: " \n\t ")

        XCTAssertTrue(emptyTitleService.list().isEmpty)
        XCTAssertTrue(whitespaceTitleService.list().isEmpty)
    }
}
