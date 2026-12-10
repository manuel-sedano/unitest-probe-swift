import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTests = [
        ("testAdd", testAdd),
    ]
}

fileprivate extension TaskServiceTestsSubtask101 {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTestsSubtask101 = [
        ("testAddedTaskHasGeneratedIDPreservedTitleIncompleteStateAndIsListed", testAddedTaskHasGeneratedIDPreservedTitleIncompleteStateAndIsListed),
        ("testTaskDomainSuiteIsLinkedToTaskServiceModule", testTaskDomainSuiteIsLinkedToTaskServiceModule),
    ]
}

fileprivate extension TaskServiceTestsSubtask102 {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTestsSubtask102 = [
        ("testAddPreservesTitleAndListsCreatedItem", testAddPreservesTitleAndListsCreatedItem),
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
        testCase(TaskServiceTestsSubtask101.__allTests__TaskServiceTestsSubtask101),
        testCase(TaskServiceTestsSubtask102.__allTests__TaskServiceTestsSubtask102),
    ]
}