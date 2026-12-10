import XCTest
@testable import UnitestProbeSwift

final class TaskServiceSubtask11Tests: XCTestCase {
    // subtask-1-1-identity
    func testCreatedTasksHaveDistinctStableNonBlankIdentities() {
        let service = TaskService()

        let firstCreated = service.add(title: "First task")
        let secondCreated = service.add(title: "Second task")
        let listedTasks = service.list()

        XCTAssertFalse(firstCreated.id.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        XCTAssertFalse(secondCreated.id.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        XCTAssertNotEqual(firstCreated.id, secondCreated.id)
        XCTAssertEqual(listedTasks.map(\.id), [firstCreated.id, secondCreated.id])
    }
}
