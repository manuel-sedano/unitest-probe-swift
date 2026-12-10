import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTests = [
        ("testAdd", testAdd)
    ]
}

fileprivate extension TaskService_subtask_6_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskService_subtask_6_1Tests = [
        ("testRemoveExistingTaskRemovesOnlyMatchingTask", testRemoveExistingTaskRemovesOnlyMatchingTask),
        ("testRemoveUnknownIDFromEmptyServiceReturnsFailureAndKeepsListEmpty", testRemoveUnknownIDFromEmptyServiceReturnsFailureAndKeepsListEmpty),
        ("testRemoveUnknownIDFromPopulatedServiceReturnsFailureAndPreservesTasks", testRemoveUnknownIDFromPopulatedServiceReturnsFailureAndPreservesTasks)
    ]
}

fileprivate extension TaskService_subtask_6_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskService_subtask_6_2Tests = [
        ("testDeleteExistingTaskShrinksListAndRetainsUndeletedTask", testDeleteExistingTaskShrinksListAndRetainsUndeletedTask),
        ("testDeleteUnknownIDReturnsFailureAndLeavesListUnchanged", testDeleteUnknownIDReturnsFailureAndLeavesListUnchanged)
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
        testCase(TaskService_subtask_6_1Tests.__allTests__TaskService_subtask_6_1Tests),
        testCase(TaskService_subtask_6_2Tests.__allTests__TaskService_subtask_6_2Tests)
    ]
}