import XCTest
@testable import UnitestProbeSwift

final class TaskServiceTests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-10-1-TC-01 | Task-domain tests execute from the UnitestProbeSwiftTests SwiftPM target.
    func test_subtask_10_1_TC_01_taskDomainTestsAccessLibraryFromTestTarget() {
        let service = TaskService()

        XCTAssertNotNil(service)
    }

    // GENERATED_TEST_CASE: subtask-10-1-TC-02 | Adding a task returns it and list contains the added task.
    func test_subtask_10_1_TC_02_addReturnsItemAndListContainsIt() {
        let service = TaskService()

        let item = service.add(title: "demo")

        XCTAssertEqual(item.title, "demo")
        XCTAssertEqual(service.list().count, 1)
    }

    // GENERATED_TEST_CASE: subtask-10-1-TC-03 | A newly initialized task defaults to incomplete.
    func test_subtask_10_1_TC_03_taskItemDefaultsToIncomplete() {
        let item = TaskItem(id: "task-1", title: "demo")

        XCTAssertFalse(item.completed)
    }
}
