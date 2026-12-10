import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask3_2Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-3-2-TC1 | A newly initialized TaskService lists no tasks.
    func test_subtask_3_2_TC1_listsEmptyArrayForNewService() {
        let service = TaskService()

        let listedTasks = service.list()

        XCTAssertEqual(listedTasks, [])
        XCTAssertEqual(listedTasks.count, 0)
    }

    // GENERATED_TEST_CASE: subtask-3-2-TC2 | Listing after distinct additions preserves the returned task values and insertion order.
    func test_subtask_3_2_TC2_listsAllAddedTasksInInsertionOrder() {
        let service = TaskService()
        let firstAdded = service.add(title: "Plan sprint")
        let secondAdded = service.add(title: "Review pull request")
        let thirdAdded = service.add(title: "Publish release notes")

        let listedTasks = service.list()

        XCTAssertEqual(listedTasks.count, 3)
        XCTAssertEqual(listedTasks, [firstAdded, secondAdded, thirdAdded])
        XCTAssertEqual(listedTasks.map(\.id), [firstAdded.id, secondAdded.id, thirdAdded.id])
        XCTAssertEqual(listedTasks.map(\.title), ["Plan sprint", "Review pull request", "Publish release notes"])
    }
}
