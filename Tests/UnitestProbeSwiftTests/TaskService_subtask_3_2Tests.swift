import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_3_2Tests: XCTestCase {
    // subtask-3-2-TC-01
    func testSubtask_3_2_TC_01_newServiceListsAnEmptyArray() {
        let service = TaskService()

        let tasks = service.list()

        XCTAssertEqual(tasks.count, 0)
        XCTAssertEqual(tasks, [])
    }

    // subtask-3-2-TC-02
    func testSubtask_3_2_TC_02_listPreservesAllAddedTasksInInsertionOrder() {
        let service = TaskService()
        let first = service.add(title: "Buy groceries")
        let second = service.add(title: "Schedule dentist appointment")
        let third = service.add(title: "Submit expense report")

        let tasks = service.list()

        XCTAssertEqual(tasks.count, 3)
        XCTAssertEqual(tasks, [first, second, third])
        XCTAssertFalse(tasks[0].completed)
        XCTAssertFalse(tasks[1].completed)
        XCTAssertFalse(tasks[2].completed)
    }
}
