import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_9_2Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-9-2-1 | Chained in-memory creation preserves task defaults and insertion order.
    func testChainedCreationAndCollectionObservation() {
        let service = TaskService()

        let first = service.add(title: "Plan release")
        let second = service.add(title: "Review pull request")
        let third = service.add(title: "Send summary")

        XCTAssertFalse(first.id.isEmpty)
        XCTAssertFalse(second.id.isEmpty)
        XCTAssertFalse(third.id.isEmpty)
        XCTAssertEqual(Set([first.id, second.id, third.id]).count, 3)
        XCTAssertEqual(first.title, "Plan release")
        XCTAssertEqual(second.title, "Review pull request")
        XCTAssertEqual(third.title, "Send summary")
        XCTAssertFalse(first.completed)
        XCTAssertFalse(second.completed)
        XCTAssertFalse(third.completed)
        XCTAssertEqual(service.list(), [first, second, third])
    }

    // GENERATED_TEST_CASE: subtask-9-2-2 | A rejected blank-title rename does not change the collection.
    func testCollectionIntegrityAfterMidFlowRejectedBlankTitleRename() {
        let service = TaskService()
        let first = service.add(title: "Keep completed state")
        let second = service.add(title: "Keep original title")
        XCTAssertTrue(service.complete(id: first.id))
        let stateBeforeRejectedRename = service.list()

        let renameSucceeded = service.rename(id: second.id, title: " \n\t ")

        XCTAssertFalse(renameSucceeded)
        XCTAssertEqual(service.list(), stateBeforeRejectedRename)
        XCTAssertEqual(service.list().count, 2)
        XCTAssertEqual(service.list().map(\.id), [first.id, second.id])
        XCTAssertEqual(service.list().map(\.title), ["Keep completed state", "Keep original title"])
        XCTAssertEqual(service.list().map(\.completed), [true, false])
    }

    // GENERATED_TEST_CASE: subtask-9-2-3 | An unknown-ID mutation fails without altering prior chained mutations.
    func testChainedMutationFlowPreservesCollectionAfterUnknownIDFailure() {
        let service = TaskService()
        let first = service.add(title: "Complete me")
        let second = service.add(title: "Rename me")
        let third = service.add(title: "Delete me")

        XCTAssertTrue(service.complete(id: first.id))
        XCTAssertTrue(service.rename(id: second.id, title: "Renamed task"))
        XCTAssertTrue(service.delete(id: third.id))
        let stateBeforeUnknownIDMutation = service.list()

        let mutationSucceeded = service.complete(id: "unknown-task-id")

        XCTAssertFalse(mutationSucceeded)
        XCTAssertEqual(service.list(), stateBeforeUnknownIDMutation)
        XCTAssertEqual(service.list().map(\.id), [first.id, second.id])
        XCTAssertEqual(service.list().map(\.title), ["Complete me", "Renamed task"])
        XCTAssertEqual(service.list().map(\.completed), [true, false])
    }
}
