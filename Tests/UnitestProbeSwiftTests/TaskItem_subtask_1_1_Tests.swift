import Foundation
import XCTest
@testable import UnitestProbeSwift

final class TaskItem_subtask_1_1_Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-1-1-TC-01 | Initialize TaskItem with a deterministic non-empty id and title
    func test_subtask_1_1_TC_01_retainsSuppliedIdentityAndTitleAndDefaultsToIncomplete() {
        let item = TaskItem(id: "task-123", title: "Buy groceries")

        XCTAssertEqual(item.id, "task-123")
        XCTAssertEqual(item.title, "Buy groceries")
        XCTAssertFalse(item.completed)
    }

    // GENERATED_TEST_CASE: subtask-1-1-TC-02 | Initialize TaskItem with an explicit completed value
    func test_subtask_1_1_TC_02_retainsExplicitCompletedValue() {
        let item = TaskItem(id: "task-456", title: "Finished task", completed: true)

        XCTAssertTrue(item.completed)
    }

    // GENERATED_TEST_CASE: subtask-1-1-TC-03 | Create a task through TaskService.add(title:)
    func test_subtask_1_1_TC_03_addCreatesIncompleteTaskWithGeneratedUUIDIdentity() {
        let service = TaskService()

        let item = service.add(title: "Schedule appointment")

        XCTAssertEqual(item.title, "Schedule appointment")
        XCTAssertFalse(item.completed)
        XCTAssertFalse(item.id.isEmpty)
        XCTAssertNotNil(UUID(uuidString: item.id))
    }
}
