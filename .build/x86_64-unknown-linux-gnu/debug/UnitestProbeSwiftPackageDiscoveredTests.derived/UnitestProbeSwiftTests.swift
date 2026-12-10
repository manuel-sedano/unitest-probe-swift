import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskItem_subtask_1_1_Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskItem_subtask_1_1_Tests = [
        ("test_subtask_1_1_TC_01_retainsSuppliedIdentityAndTitleAndDefaultsToIncomplete", test_subtask_1_1_TC_01_retainsSuppliedIdentityAndTitleAndDefaultsToIncomplete),
        ("test_subtask_1_1_TC_02_retainsExplicitCompletedValue", test_subtask_1_1_TC_02_retainsExplicitCompletedValue),
        ("test_subtask_1_1_TC_03_addCreatesIncompleteTaskWithGeneratedUUIDIdentity", test_subtask_1_1_TC_03_addCreatesIncompleteTaskWithGeneratedUUIDIdentity)
    ]
}

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskServiceTests = [
        ("testAdd", testAdd)
    ]
}

fileprivate extension TaskService_subtask_1_2_Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskService_subtask_1_2_Tests = [
        ("test_subtask_1_2_TC_01_addReturnsIncompleteTaskAndListsItImmediately", test_subtask_1_2_TC_01_addReturnsIncompleteTaskAndListsItImmediately),
        ("test_subtask_1_2_TC_02_listReturnsAllAddedTasksInInsertionOrder", test_subtask_1_2_TC_02_listReturnsAllAddedTasksInInsertionOrder),
        ("test_subtask_1_2_TC_03_addRejectsEmptyAndWhitespaceOnlyTitlesWithoutMutation", test_subtask_1_2_TC_03_addRejectsEmptyAndWhitespaceOnlyTitlesWithoutMutation)
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskItem_subtask_1_1_Tests.__allTests__TaskItem_subtask_1_1_Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
        testCase(TaskService_subtask_1_2_Tests.__allTests__TaskService_subtask_1_2_Tests)
    ]
}