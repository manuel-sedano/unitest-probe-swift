import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskServiceTests = [
        ("testAdd", testAdd)
    ]
}

fileprivate extension TaskService_subtask_7_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskService_subtask_7_1Tests = [
        ("testRejectsBlankTitlesOnCreate", testRejectsBlankTitlesOnCreate)
    ]
}

fileprivate extension TaskService_subtask_7_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskService_subtask_7_2Tests = [
        ("testRejectsEmptyAndWhitespaceOnlyTitlesDuringCreation", testRejectsEmptyAndWhitespaceOnlyTitlesDuringCreation),
        ("testRejectsEmptyAndWhitespaceOnlyTitlesDuringRename", testRejectsEmptyAndWhitespaceOnlyTitlesDuringRename)
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
        testCase(TaskService_subtask_7_1Tests.__allTests__TaskService_subtask_7_1Tests),
        testCase(TaskService_subtask_7_2Tests.__allTests__TaskService_subtask_7_2Tests)
    ]
}