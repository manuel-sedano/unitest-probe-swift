import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask8_1Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-8-1-TC-01 | Allows duplicate non-blank titles when generated IDs differ.
    func testDuplicateTitlesAreAllowedWithDistinctIDs() {
        let service = TaskService()
        let title = "weekly review"

        let first = service.add(title: title)
        let second = service.add(title: title)
        let items = service.list()

        XCTAssertEqual(first.title, title)
        XCTAssertEqual(second.title, title)
        XCTAssertFalse(first.id.isEmpty)
        XCTAssertFalse(second.id.isEmpty)
        XCTAssertNotEqual(first.id, second.id)
        XCTAssertEqual(items, [first, second])
    }
}
