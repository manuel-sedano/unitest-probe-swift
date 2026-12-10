import XCTest
@testable import UnitestProbeSwift

final class TaskServiceCompleteToggleSubtask_4_1Tests: XCTestCase {
    // subtask-4-1-01
    func testSubtask_4_1_01_completesExistingTaskByGeneratedID() throws {
        let service = TaskService()
        let added = service.add(title: "Write tests")

        try service.complete(id: added.id)

        XCTAssertEqual(
            service.list(),
            [TaskItem(id: added.id, title: "Write tests", completed: true)]
        )
    }

    // subtask-4-1-02
    func testSubtask_4_1_02_completesOnlyRequestedTask() throws {
        let service = TaskService()
        let first = service.add(title: "First task")
        let second = service.add(title: "Second task")

        try service.complete(id: second.id)

        XCTAssertEqual(
            service.list(),
            [
                TaskItem(id: first.id, title: "First task", completed: false),
                TaskItem(id: second.id, title: "Second task", completed: true),
            ]
        )
    }

    // subtask-4-1-03
    func testSubtask_4_1_03_failsForUnknownIDWithoutChangingList() {
        let service = TaskService()
        _ = service.add(title: "Unchanged task")
        let originalItems = service.list()

        XCTAssertThrowsError(try service.complete(id: "unknown-id"))
        XCTAssertEqual(service.list(), originalItems)
    }
}
