import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask61Tests: XCTestCase {
    func test_subtask_6_1_TC_01_removesOnlyTheTaskMatchingItsID() {
        // GENERATED_TEST_CASE: subtask-6-1-TC-01 | Delete an existing task by its generated id after adding multiple tasks.
        let service = TaskService()
        let first = service.add(title: "first task")
        let target = service.add(title: "task to delete")
        let last = service.add(title: "last task")

        let removed = service.remove(id: target.id)

        XCTAssertTrue(removed)
        XCTAssertEqual(service.list(), [first, last])
        XCTAssertFalse(service.list().contains(target))
    }

    func test_subtask_6_1_TC_02_reportsFailureAndPreservesEmptyServiceForUnknownID() {
        // GENERATED_TEST_CASE: subtask-6-1-TC-02 | Attempt deletion with an unknown id when the service is empty.
        let service = TaskService()
        let unknownID = "unknown-task-id"

        let removed = service.remove(id: unknownID)

        XCTAssertFalse(removed)
        XCTAssertEqual(service.list(), [])
    }
}
