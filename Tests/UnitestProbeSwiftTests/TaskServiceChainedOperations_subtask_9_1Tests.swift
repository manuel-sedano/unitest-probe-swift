import XCTest
@testable import UnitestProbeSwift

final class TaskServiceChainedOperations_subtask_9_1Tests: XCTestCase {
    // task-9-1-chain-lifecycle
    func testChainedAddCompleteRenameDelete() {
        let service = TaskService()

        let addedTask = service.add(title: "Draft proposal")
        XCTAssertFalse(addedTask.id.isEmpty)
        XCTAssertFalse(addedTask.completed)

        service.complete(id: addedTask.id)

        let completedTask = try! XCTUnwrap(service.list().first { $0.id == addedTask.id })
        XCTAssertTrue(completedTask.completed)

        service.rename(id: addedTask.id, title: "Final proposal")

        let renamedTask = try! XCTUnwrap(service.list().first { $0.id == addedTask.id })
        XCTAssertEqual(renamedTask.id, addedTask.id)
        XCTAssertEqual(renamedTask.title, "Final proposal")
        XCTAssertTrue(renamedTask.completed)

        service.delete(id: addedTask.id)

        XCTAssertTrue(service.list().isEmpty)
    }
}
