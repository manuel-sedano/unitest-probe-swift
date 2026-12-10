import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceSubtask3_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask3_1Tests = [
        ("test_subtask_3_1_TC_01_listsEmptyNewService", test_subtask_3_1_TC_01_listsEmptyNewService),
        ("test_subtask_3_1_TC_02_listsAllAddedTasksInInsertionOrder", test_subtask_3_1_TC_02_listsAllAddedTasksInInsertionOrder),
        ("test_subtask_3_1_TC_03_keepsPreviouslyReturnedListAfterAdd", test_subtask_3_1_TC_03_keepsPreviouslyReturnedListAfterAdd),
        ("test_subtask_3_1_TC_04_doesNotPersistMutationToReturnedTask", test_subtask_3_1_TC_04_doesNotPersistMutationToReturnedTask),
    ]
}

fileprivate extension TaskServiceSubtask3_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask3_2Tests = [
        ("test_subtask_3_2_TC1_listsEmptyArrayForNewService", test_subtask_3_2_TC1_listsEmptyArrayForNewService),
        ("test_subtask_3_2_TC2_listsAllAddedTasksInInsertionOrder", test_subtask_3_2_TC2_listsAllAddedTasksInInsertionOrder),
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
        testCase(TaskServiceSubtask3_1Tests.__allTests__TaskServiceSubtask3_1Tests),
        testCase(TaskServiceSubtask3_2Tests.__allTests__TaskServiceSubtask3_2Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
    ]
}