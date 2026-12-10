import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_7_1Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-7-1-create | Reject empty and whitespace-only titles passed to task creation.
    func testRejectsBlankTitlesOnCreate() {
        let service = TaskService()

        for title in ["", " \t\n "] {
            XCTAssertThrowsError(
                try { () throws -> TaskItem in
                    try service.addValidated(title: title)
                }()
            )
            XCTAssertTrue(service.list().isEmpty)
        }
    }
}
