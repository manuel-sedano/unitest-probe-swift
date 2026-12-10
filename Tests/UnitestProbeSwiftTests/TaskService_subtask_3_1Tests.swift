import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_3_1Tests: XCTestCase {
    // subtask-3-1-01
    func testSubtask_3_1_01_listReturnsAddedTasksInInsertionOrder() {
        let service = TaskService()
        let first = service.add(title: "first task")
        let second = service.add(title: "second task")
        let third = service.add(title: "third task")

        XCTAssertEqual(service.list(), [first, second, third])
    }

    // subtask-3-1-02
    func testSubtask_3_1_02_newServiceListsNoTasks() {
        let service = TaskService()

        XCTAssertTrue(service.list().isEmpty)
    }

    // subtask-3-1-03
    func testSubtask_3_1_03_listIsSnapshotOfTasksAtCallTime() {
        let service = TaskService()
        let first = service.add(title: "first task")
        let capturedList = service.list()
        let second = service.add(title: "second task")

        XCTAssertEqual(capturedList, [first])
        XCTAssertEqual(service.list(), [first, second])
    }

    // subtask-3-1-04
    func testSubtask_3_1_04_mutatingListedItemsDoesNotMutateStoredTasks() {
        let service = TaskService()
        let first = service.add(title: "first task")
        let second = service.add(title: "second task")
        var listedItems = service.list()

        listedItems[0].title = "changed locally"
        listedItems[0].completed = true
        listedItems.append(TaskItem(id: "local-only", title: "local task", completed: true))
        listedItems.removeLast()

        XCTAssertEqual(service.list(), [first, second])
    }
}
