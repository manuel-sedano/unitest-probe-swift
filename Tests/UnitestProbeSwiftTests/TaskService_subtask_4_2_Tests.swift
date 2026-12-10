import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask4_2Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-4-2-1 | Complete/toggle an existing task created through add(title:)
    func test_subtask_4_2_1_completesAddedTaskAndPreservesItsIdentityAndTitle() {
        let service = TaskService()
        let addedTask = service.add(title: "Finish report")

        XCTAssertNoThrow(try service.complete(id: addedTask.id))

        let completedTask = service.list().first(where: { $0.id == addedTask.id })
        XCTAssertEqual(completedTask?.id, addedTask.id)
        XCTAssertEqual(completedTask?.title, "Finish report")
        XCTAssertEqual(completedTask?.completed, true)
    }

    // GENERATED_TEST_CASE: subtask-4-2-2 | Complete/toggle an unknown task ID
    func test_subtask_4_2_2_throwsNotFoundAndLeavesServiceEmptyForUnknownID() {
        let service = TaskService()
        let unknownID = "never-added-task-id"

        XCTAssertThrowsError(try service.complete(id: unknownID)) { error in
            XCTAssertEqual(error as? TaskService.CompletionError, .taskNotFound(id: unknownID))
        }

        XCTAssertEqual(service.list(), [])
    }
}
