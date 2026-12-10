import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceSubtask4_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask4_1Tests = [
        ("test_subtask_4_1_TC_01_completesOnlyTheSelectedTask", test_subtask_4_1_TC_01_completesOnlyTheSelectedTask),
        ("test_subtask_4_1_TC_02_completingAnAlreadyCompletedTaskIsIdempotent", test_subtask_4_1_TC_02_completingAnAlreadyCompletedTaskIsIdempotent),
        ("test_subtask_4_1_TC_03_rejectsUnknownIDWithoutChangingExistingTasks", test_subtask_4_1_TC_03_rejectsUnknownIDWithoutChangingExistingTasks),
    ]
}

fileprivate extension TaskServiceSubtask4_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask4_2Tests = [
        ("test_subtask_4_2_1_completesAddedTaskAndPreservesItsIdentityAndTitle", test_subtask_4_2_1_completesAddedTaskAndPreservesItsIdentityAndTitle),
        ("test_subtask_4_2_2_throwsNotFoundAndLeavesServiceEmptyForUnknownID", test_subtask_4_2_2_throwsNotFoundAndLeavesServiceEmptyForUnknownID),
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
        testCase(TaskServiceSubtask4_1Tests.__allTests__TaskServiceSubtask4_1Tests),
        testCase(TaskServiceSubtask4_2Tests.__allTests__TaskServiceSubtask4_2Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
    ]
}