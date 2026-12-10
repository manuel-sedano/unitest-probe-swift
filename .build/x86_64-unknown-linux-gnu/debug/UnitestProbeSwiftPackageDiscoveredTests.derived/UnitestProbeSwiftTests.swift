import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceSubtask_2_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask_2_1Tests = [
        ("testSubtask_2_1_01_addReturnsTaskWithTitleNonEmptyIDAndIncompleteStatus", testSubtask_2_1_01_addReturnsTaskWithTitleNonEmptyIDAndIncompleteStatus),
        ("testSubtask_2_1_02_addStoresAndReturnsTheSameTask", testSubtask_2_1_02_addStoresAndReturnsTheSameTask),
        ("testSubtask_2_1_03_addGeneratesDistinctIDsAndRetainsBothTasks", testSubtask_2_1_03_addGeneratesDistinctIDsAndRetainsBothTasks),
        ("testSubtask_2_1_04_addRejectsEmptyAndWhitespaceOnlyTitlesWithoutStoringTasks", testSubtask_2_1_04_addRejectsEmptyAndWhitespaceOnlyTitlesWithoutStoringTasks),
    ]
}

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTests = [
        ("testAdd", testAdd),
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceSubtask_2_1Tests.__allTests__TaskServiceSubtask_2_1Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
    ]
}