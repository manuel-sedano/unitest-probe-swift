import XCTest
@testable import UnitestProbeSwift
final class TaskServiceTests: XCTestCase {
    func testAdd() {
        let service = TaskService()
        let item = service.add(title: "demo")
        XCTAssertEqual(item.title, "demo")
        XCTAssertEqual(service.list().count, 1)
    }
}
