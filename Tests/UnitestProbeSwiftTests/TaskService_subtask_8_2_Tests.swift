import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask8_2Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-8-2-1 | Adds the same non-blank title twice without rejecting or replacing either item.
    func testAddingSameNonBlankTitleTwiceRetainsBothTitlesInInsertionOrder() {
        let service = TaskService()
        let title = "weekly review"

        let first = service.add(title: title)
        let second = service.add(title: title)
        let items = service.list()

        XCTAssertEqual(first.title, title)
        XCTAssertEqual(second.title, title)
        XCTAssertEqual(items.map(\.title), [title, title])
    }

    // GENERATED_TEST_CASE: subtask-8-2-2 | Creates separate task records for duplicate titles with non-empty distinct IDs.
    func testDuplicateTitlesCreateSeparateRecordsWithDistinctNonEmptyIDs() {
        let service = TaskService()

        let first = service.add(title: "inbox")
        let second = service.add(title: "inbox")
        let items = service.list()

        XCTAssertFalse(first.id.isEmpty)
        XCTAssertFalse(second.id.isEmpty)
        XCTAssertNotEqual(first.id, second.id)
        XCTAssertTrue(items.contains(first))
        XCTAssertTrue(items.contains(second))
    }

    // GENERATED_TEST_CASE: subtask-8-2-3 | Retains titles that differ only by surrounding whitespace as supplied.
    func testTitlesDifferingOnlyBySurroundingWhitespaceAreRetainedIndependently() {
        let service = TaskService()

        let unpadded = service.add(title: "task")
        let padded = service.add(title: " task ")
        let items = service.list()

        XCTAssertEqual(unpadded.title, "task")
        XCTAssertEqual(padded.title, " task ")
        XCTAssertEqual(items.map(\.title), ["task", " task "])
    }
}
