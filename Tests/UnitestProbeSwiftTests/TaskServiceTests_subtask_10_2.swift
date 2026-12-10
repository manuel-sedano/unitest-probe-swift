import XCTest
@testable import UnitestProbeSwift

final class TaskServiceTestsSubtask102: XCTestCase {
    // subtask-10-2-TC01
    func testAddPreservesTitleAndListsCreatedItem() {
        let service = TaskService()

        let added = service.add(title: "native runner task")

        XCTAssertEqual(added.title, "native runner task")
        XCTAssertTrue(service.list().contains(added))
    }
}
