import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceSubtask5_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask5_1Tests = [
        ("testRenameExistingUpdatesOnlyTitle", testRenameExistingUpdatesOnlyTitle),
        ("testRenameRejectsEmptyAndWhitespaceOnlyTitlesWithoutChangingStoredTitle", testRenameRejectsEmptyAndWhitespaceOnlyTitlesWithoutChangingStoredTitle),
        ("testRenameUnknownIDReportsFailureAndDoesNotChangeTasks", testRenameUnknownIDReportsFailureAndDoesNotChangeTasks)
    ]
}

fileprivate extension TaskServiceSubtask5_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask5_2Tests = [
        ("testRenameExistingTaskRetainsItsIDAndTaskCount", testRenameExistingTaskRetainsItsIDAndTaskCount),
        ("testRenameUnknownIDThrowsUnknownIDAndLeavesTasksUnchanged", testRenameUnknownIDThrowsUnknownIDAndLeavesTasksUnchanged)
    ]
}

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTests = [
        ("testAdd", testAdd)
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceSubtask5_1Tests.__allTests__TaskServiceSubtask5_1Tests),
        testCase(TaskServiceSubtask5_2Tests.__allTests__TaskServiceSubtask5_2Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests)
    ]
}