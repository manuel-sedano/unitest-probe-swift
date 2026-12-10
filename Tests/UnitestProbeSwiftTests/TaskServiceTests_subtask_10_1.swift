import XCTest
@testable import UnitestProbeSwift

final class TaskServiceTestsSubtask101: XCTestCase {
    // subtask-10-1-TC-01: This suite is compiled in the UnitestProbeSwiftTests
    // SwiftPM test target and imports the corresponding production module.
    func testTaskDomainSuiteIsLinkedToTaskServiceModule() {
        let service = TaskService()

        XCTAssertTrue(service.list().isEmpty)
    }

    // subtask-10-1-TC-02
    func testAddedTaskHasGeneratedIDPreservedTitleIncompleteStateAndIsListed() {
        let service = TaskService()

        let added = service.add(title: "Buy groceries")

        XCTAssertFalse(added.id.isEmpty)
        XCTAssertEqual(added.title, "Buy groceries")
        XCTAssertFalse(added.completed)
        XCTAssertEqual(service.list(), [added])
    }
}
