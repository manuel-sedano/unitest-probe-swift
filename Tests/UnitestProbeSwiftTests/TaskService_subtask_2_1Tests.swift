import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask_2_1Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-2-1-01 | Create a task with a normal title
    func testSubtask_2_1_01_addReturnsTaskWithTitleNonEmptyIDAndIncompleteStatus() {
        let service = TaskService()

        let item = service.add(title: "Buy groceries")

        XCTAssertEqual(item.title, "Buy groceries")
        XCTAssertFalse(item.id.isEmpty)
        XCTAssertFalse(item.completed)
    }

    // GENERATED_TEST_CASE: subtask-2-1-02 | Verify created task persistence and returned-value consistency
    func testSubtask_2_1_02_addStoresAndReturnsTheSameTask() {
        let service = TaskService()

        let created = service.add(title: "Schedule appointment")

        let storedItems = service.list()
        XCTAssertEqual(storedItems.count, 1)
        XCTAssertEqual(storedItems.first, created)
        XCTAssertEqual(storedItems.first?.id, created.id)
        XCTAssertEqual(storedItems.first?.title, "Schedule appointment")
        XCTAssertEqual(storedItems.first?.completed, false)
    }

    // GENERATED_TEST_CASE: subtask-2-1-03 | Create multiple tasks
    func testSubtask_2_1_03_addGeneratesDistinctIDsAndRetainsBothTasks() {
        let service = TaskService()

        let first = service.add(title: "Write report")
        let second = service.add(title: "Review pull request")

        XCTAssertFalse(first.id.isEmpty)
        XCTAssertFalse(second.id.isEmpty)
        XCTAssertNotEqual(first.id, second.id)
        XCTAssertEqual(service.list(), [first, second])
        XCTAssertEqual(service.list().map(\.title), ["Write report", "Review pull request"])
    }

    // GENERATED_TEST_CASE: subtask-2-1-04 | Reject blank titles on creation
    func testSubtask_2_1_04_addRejectsEmptyAndWhitespaceOnlyTitlesWithoutStoringTasks() {
        let emptyTitleService = TaskService()
        _ = emptyTitleService.add(title: "")
        XCTAssertTrue(emptyTitleService.list().isEmpty)

        let whitespaceTitleService = TaskService()
        _ = whitespaceTitleService.add(title: "   \t\n")
        XCTAssertTrue(whitespaceTitleService.list().isEmpty)
    }
}
