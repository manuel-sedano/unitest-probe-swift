import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceCompleteToggleSubtask_4_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceCompleteToggleSubtask_4_1Tests = [
        ("testSubtask_4_1_01_completesExistingTaskByGeneratedID", testSubtask_4_1_01_completesExistingTaskByGeneratedID),
        ("testSubtask_4_1_02_completesOnlyRequestedTask", testSubtask_4_1_02_completesOnlyRequestedTask),
        ("testSubtask_4_1_03_failsForUnknownIDWithoutChangingList", testSubtask_4_1_03_failsForUnknownIDWithoutChangingList),
    ]
}

fileprivate extension TaskServiceCompleteToggleSubtask_4_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceCompleteToggleSubtask_4_2Tests = [
        ("testSubtask_4_2_TC_01_completesExistingTaskAndPreservesOtherTask", testSubtask_4_2_TC_01_completesExistingTaskAndPreservesOtherTask),
        ("testSubtask_4_2_TC_02_throwsForUnknownIDWithoutMutatingKnownTask", testSubtask_4_2_TC_02_throwsForUnknownIDWithoutMutatingKnownTask),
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
        testCase(TaskServiceCompleteToggleSubtask_4_1Tests.__allTests__TaskServiceCompleteToggleSubtask_4_1Tests),
        testCase(TaskServiceCompleteToggleSubtask_4_2Tests.__allTests__TaskServiceCompleteToggleSubtask_4_2Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
    ]
}