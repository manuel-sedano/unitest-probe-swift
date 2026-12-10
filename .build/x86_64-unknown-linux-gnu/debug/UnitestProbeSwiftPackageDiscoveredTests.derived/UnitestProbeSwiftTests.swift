import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTests = [
        ("testAdd", testAdd),
    ]
}

fileprivate extension TaskService_subtask_3_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskService_subtask_3_1Tests = [
        ("testSubtask_3_1_01_listReturnsAddedTasksInInsertionOrder", testSubtask_3_1_01_listReturnsAddedTasksInInsertionOrder),
        ("testSubtask_3_1_02_newServiceListsNoTasks", testSubtask_3_1_02_newServiceListsNoTasks),
        ("testSubtask_3_1_03_listIsSnapshotOfTasksAtCallTime", testSubtask_3_1_03_listIsSnapshotOfTasksAtCallTime),
        ("testSubtask_3_1_04_mutatingListedItemsDoesNotMutateStoredTasks", testSubtask_3_1_04_mutatingListedItemsDoesNotMutateStoredTasks),
    ]
}

fileprivate extension TaskService_subtask_3_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskService_subtask_3_2Tests = [
        ("testSubtask_3_2_TC_01_newServiceListsAnEmptyArray", testSubtask_3_2_TC_01_newServiceListsAnEmptyArray),
        ("testSubtask_3_2_TC_02_listPreservesAllAddedTasksInInsertionOrder", testSubtask_3_2_TC_02_listPreservesAllAddedTasksInInsertionOrder),
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
        testCase(TaskService_subtask_3_1Tests.__allTests__TaskService_subtask_3_1Tests),
        testCase(TaskService_subtask_3_2Tests.__allTests__TaskService_subtask_3_2Tests),
    ]
}