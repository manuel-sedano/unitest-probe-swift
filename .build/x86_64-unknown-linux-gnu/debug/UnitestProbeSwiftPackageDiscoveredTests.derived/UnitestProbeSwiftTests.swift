import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTests = [
        ("testAdd", testAdd),
    ]
}

fileprivate extension TaskService_subtask_5_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskService_subtask_5_1Tests = [
        ("test_subtask_5_1_01_updatesSelectedTaskTitleOnly", test_subtask_5_1_01_updatesSelectedTaskTitleOnly),
        ("test_subtask_5_1_02_preservesIdentityAndCompletionState", test_subtask_5_1_02_preservesIdentityAndCompletionState),
        ("test_subtask_5_1_03_rejectsUnknownIdentifierWithoutMutatingTasks", test_subtask_5_1_03_rejectsUnknownIdentifierWithoutMutatingTasks),
        ("test_subtask_5_1_04_rejectsBlankTitlesWithoutMutatingTask", test_subtask_5_1_04_rejectsBlankTitlesWithoutMutatingTask),
    ]
}

fileprivate extension TaskService_subtask_5_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskService_subtask_5_2Tests = [
        ("test_subtask_5_2_1_renamesExistingTaskAndRetainsID", test_subtask_5_2_1_renamesExistingTaskAndRetainsID),
        ("test_subtask_5_2_2_renamePreservesCompletionState", test_subtask_5_2_2_renamePreservesCompletionState),
        ("test_subtask_5_2_3_renameUnknownIDFailsWithoutMutatingExistingTask", test_subtask_5_2_3_renameUnknownIDFailsWithoutMutatingExistingTask),
        ("test_subtask_5_2_4_renameBlankTitleFailsWithoutChangingTitle", test_subtask_5_2_4_renameBlankTitleFailsWithoutChangingTitle),
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
        testCase(TaskService_subtask_5_1Tests.__allTests__TaskService_subtask_5_1Tests),
        testCase(TaskService_subtask_5_2Tests.__allTests__TaskService_subtask_5_2Tests),
    ]
}