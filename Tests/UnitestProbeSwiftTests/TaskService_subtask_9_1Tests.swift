import XCTest
@testable import UnitestProbeSwift

final class TaskService_subtask_9_1Tests: XCTestCase {
    // GENERATED_TEST_CASE: subtask-9-1-chain | Chained add, complete, rename, and delete flow retains the same task identity.
    func testChainedAddCompleteRenameDelete() throws {
        let service = TaskService()
        let added = service.add(title: "Original task")

        XCTAssertFalse(added.id.isEmpty)
        XCTAssertEqual(added.title, "Original task")
        XCTAssertFalse(added.completed)

        service.complete(id: added.id)

        let completed = try XCTUnwrap(service.list().first { $0.id == added.id })
        XCTAssertTrue(completed.completed)

        service.rename(id: added.id, title: "Renamed task")

        let renamed = try XCTUnwrap(service.list().first { $0.id == added.id })
        XCTAssertEqual(renamed.title, "Renamed task")
        XCTAssertTrue(renamed.completed)

        service.delete(id: added.id)

        XCTAssertFalse(service.list().contains { $0.id == added.id })
        XCTAssertTrue(service.list().isEmpty)
    }
}
