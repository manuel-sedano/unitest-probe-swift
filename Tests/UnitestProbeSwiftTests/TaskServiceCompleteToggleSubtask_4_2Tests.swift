import XCTest
@testable import UnitestProbeSwift

final class TaskServiceCompleteToggleSubtask_4_2Tests: XCTestCase {
    // subtask-4-2-TC-01
    func testSubtask_4_2_TC_01_completesExistingTaskAndPreservesOtherTask() throws {
        let service = TaskService()
        let taskToComplete = service.add(title: "Write unit tests")
        let unrelatedTask = service.add(title: "Review pull request")

        try service.complete(id: taskToComplete.id)

        XCTAssertEqual(
            service.list(),
            [
                TaskItem(id: taskToComplete.id, title: "Write unit tests", completed: true),
                TaskItem(id: unrelatedTask.id, title: "Review pull request", completed: false),
            ]
        )
    }

    // subtask-4-2-TC-02
    func testSubtask_4_2_TC_02_throwsForUnknownIDWithoutMutatingKnownTask() {
        let service = TaskService()
        let knownTask = service.add(title: "Keep unchanged")

        XCTAssertThrowsError(try service.complete(id: "unknown-task-id"))
        XCTAssertEqual(
            service.list(),
            [TaskItem(id: knownTask.id, title: "Keep unchanged", completed: false)]
        )
    }
}
