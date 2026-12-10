import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceSubtask61Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask61Tests = [
        ("test_subtask_6_1_TC_01_removesOnlyTheTaskMatchingItsID", test_subtask_6_1_TC_01_removesOnlyTheTaskMatchingItsID),
        ("test_subtask_6_1_TC_02_reportsFailureAndPreservesEmptyServiceForUnknownID", test_subtask_6_1_TC_02_reportsFailureAndPreservesEmptyServiceForUnknownID),
    ]
}

fileprivate extension TaskServiceSubtask62Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask62Tests = [
        ("test_subtask_6_2_1_deletingExistingTaskShrinksListAndPreservesOtherTask", test_subtask_6_2_1_deletingExistingTaskShrinksListAndPreservesOtherTask),
        ("test_subtask_6_2_2_deletingUnknownTaskReportsFailureAndLeavesListUnchanged", test_subtask_6_2_2_deletingUnknownTaskReportsFailureAndLeavesListUnchanged),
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
        testCase(TaskServiceSubtask61Tests.__allTests__TaskServiceSubtask61Tests),
        testCase(TaskServiceSubtask62Tests.__allTests__TaskServiceSubtask62Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
    ]
}