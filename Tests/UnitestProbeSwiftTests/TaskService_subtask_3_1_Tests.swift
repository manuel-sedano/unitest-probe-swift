import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask3_1Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-3-1-TC-01 | List an empty newly created service
    func test_subtask_3_1_TC_01_listsEmptyNewService() {
        let service = TaskService()

        XCTAssertEqual(service.list(), [])
    }

    // GENERATED_TEST_CASE: subtask-3-1-TC-02 | List tasks after multiple additions
    func test_subtask_3_1_TC_02_listsAllAddedTasksInInsertionOrder() {
        let service = TaskService()
        let firstAdded = service.add(title: "Buy groceries")
        let secondAdded = service.add(title: "Schedule dentist")
        let thirdAdded = service.add(title: "Read book")

        let listedTasks = service.list()

        XCTAssertEqual(listedTasks.map(\.id), [firstAdded.id, secondAdded.id, thirdAdded.id])
        XCTAssertTrue(listedTasks.allSatisfy { !$0.id.isEmpty })
        XCTAssertEqual(listedTasks.map(\.title), ["Buy groceries", "Schedule dentist", "Read book"])
        XCTAssertTrue(listedTasks.allSatisfy { !$0.completed })
    }

    // GENERATED_TEST_CASE: subtask-3-1-TC-03 | Preserve a previously returned list after later storage mutation
    func test_subtask_3_1_TC_03_keepsPreviouslyReturnedListAfterAdd() {
        let service = TaskService()
        let firstAdded = service.add(title: "Original task")
        let snapshot = service.list()

        let secondAdded = service.add(title: "Later task")
        let currentList = service.list()

        XCTAssertEqual(snapshot, [firstAdded])
        XCTAssertEqual(currentList, [firstAdded, secondAdded])
        XCTAssertEqual(snapshot.count, 1)
        XCTAssertEqual(currentList.count, 2)
    }

    // GENERATED_TEST_CASE: subtask-3-1-TC-04 | Prevent mutation of returned list values from changing stored tasks
    func test_subtask_3_1_TC_04_doesNotPersistMutationToReturnedTask() {
        let service = TaskService()
        let added = service.add(title: "Stored task")
        var returnedTasks = service.list()

        returnedTasks[0].title = "Locally changed title"
        returnedTasks[0].completed = true
        let subsequentlyListedTask = service.list()[0]

        XCTAssertEqual(subsequentlyListedTask, added)
        XCTAssertEqual(subsequentlyListedTask.title, "Stored task")
        XCTAssertFalse(subsequentlyListedTask.completed)
    }
}
