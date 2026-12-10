import XCTest
@testable import UnitestProbeSwift

final class TaskServiceEdgeFlow_subtask_9_2Tests: XCTestCase {
    // subtask-9-2-01
    func testSubtask_9_2_01ChainedTaskLifecycleFlow() {
        let service = TaskService()
        let added = service.add(title: "Prepare release notes")

        let afterAdd = service.list()
        XCTAssertEqual(afterAdd.count, 1)
        XCTAssertEqual(afterAdd[0].id, added.id)
        XCTAssertEqual(afterAdd[0].title, "Prepare release notes")
        XCTAssertFalse(afterAdd[0].completed)

        XCTAssertTrue(service.complete(id: added.id))

        let afterComplete = service.list()
        XCTAssertEqual(afterComplete.count, 1)
        XCTAssertEqual(afterComplete[0].id, added.id)
        XCTAssertEqual(afterComplete[0].title, "Prepare release notes")
        XCTAssertTrue(afterComplete[0].completed)

        XCTAssertTrue(service.rename(id: added.id, title: "Publish release notes"))

        let afterRename = service.list()
        XCTAssertEqual(afterRename.count, 1)
        XCTAssertEqual(afterRename[0].id, added.id)
        XCTAssertEqual(afterRename[0].title, "Publish release notes")
        XCTAssertTrue(afterRename[0].completed)

        XCTAssertTrue(service.delete(id: added.id))
        XCTAssertTrue(service.list().isEmpty)
    }

    // subtask-9-2-02
    func testSubtask_9_2_02CollectionIntegrityAfterUnknownIDFailure() {
        let service = TaskService()
        let first = service.add(title: "Write documentation")
        let second = service.add(title: "Review pull request")
        let originalSnapshot = service.list()

        XCTAssertEqual(originalSnapshot.map(\.id), [first.id, second.id])
        XCTAssertTrue(service.complete(id: first.id))

        XCTAssertFalse(service.rename(id: "unknown-task-id", title: "Unexpected rename"))

        let afterFailure = service.list()
        XCTAssertEqual(afterFailure.count, originalSnapshot.count)
        XCTAssertEqual(afterFailure.map(\.id), originalSnapshot.map(\.id))
        XCTAssertEqual(afterFailure[0].id, first.id)
        XCTAssertEqual(afterFailure[0].title, first.title)
        XCTAssertTrue(afterFailure[0].completed)
        XCTAssertEqual(afterFailure[1], originalSnapshot[1])
    }
}
