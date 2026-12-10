import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask5_1Tests: XCTestCase {
    // Test ID: subtask-5-1-rename-existing
    func testRenameExistingUpdatesOnlyTitle() throws {
        let service = TaskService()
        let added = service.add(title: "Original title")

        XCTAssertNoThrow(try service.updateTitle(id: added.id, title: "Replacement title"))

        let items = service.list()
        XCTAssertEqual(items.count, 1)
        XCTAssertEqual(items[0].title, "Replacement title")
        XCTAssertEqual(items[0].id, added.id)
        XCTAssertFalse(items[0].completed)
    }

    // Test ID: subtask-5-1-reject-blank-title
    func testRenameRejectsEmptyAndWhitespaceOnlyTitlesWithoutChangingStoredTitle() {
        let service = TaskService()
        let added = service.add(title: "Original title")

        XCTAssertThrowsError(try service.updateTitle(id: added.id, title: ""))
        XCTAssertEqual(service.list().first?.title, "Original title")

        XCTAssertThrowsError(try service.updateTitle(id: added.id, title: "   \n\t  "))
        XCTAssertEqual(service.list().first?.title, "Original title")
    }

    // Test ID: subtask-5-1-unknown-id
    func testRenameUnknownIDReportsFailureAndDoesNotChangeTasks() {
        let service = TaskService()
        let added = service.add(title: "Existing title")
        let absentID = "9A0A6418-7947-4396-815C-4FB0D22F7D06"

        XCTAssertThrowsError(try service.updateTitle(id: absentID, title: "Replacement title"))

        XCTAssertEqual(service.list(), [added])
    }
}
