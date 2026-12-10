import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_7_2Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-7-2-1 | Reject empty and whitespace-only titles during task creation.
    func testRejectsEmptyAndWhitespaceOnlyTitlesDuringCreation() {
        let service = TaskService()

        for title in ["", " \t\n "] {
            XCTAssertThrowsError(try service.addValidated(title: title)) { error in
                XCTAssertEqual(error as? TaskServiceError, .blankTitle)
            }
            XCTAssertTrue(service.list().isEmpty)
        }
    }

    // GENERATED_TEST_CASE: subtask-7-2-2 | Reject empty and whitespace-only titles during rename.
    func testRejectsEmptyAndWhitespaceOnlyTitlesDuringRename() throws {
        let service = TaskService()
        let task = try service.addValidated(title: "Original title")

        for title in ["", " \t\n "] {
            XCTAssertThrowsError(try service.rename(id: task.id, title: title)) { error in
                XCTAssertEqual(error as? TaskServiceError, .blankTitle)
            }
            XCTAssertEqual(service.list(), [task])
        }
    }
}
