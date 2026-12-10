import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceChainedOperations_subtask_9_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskServiceChainedOperations_subtask_9_1Tests = [
        ("testChainedAddCompleteRenameDelete", testChainedAddCompleteRenameDelete)
    ]
}

fileprivate extension TaskServiceEdgeFlow_subtask_9_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskServiceEdgeFlow_subtask_9_2Tests = [
        ("testSubtask_9_2_01ChainedTaskLifecycleFlow", testSubtask_9_2_01ChainedTaskLifecycleFlow),
        ("testSubtask_9_2_02CollectionIntegrityAfterUnknownIDFailure", testSubtask_9_2_02CollectionIntegrityAfterUnknownIDFailure)
    ]
}

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskServiceTests = [
        ("testAdd", testAdd)
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceChainedOperations_subtask_9_1Tests.__allTests__TaskServiceChainedOperations_subtask_9_1Tests),
        testCase(TaskServiceEdgeFlow_subtask_9_2Tests.__allTests__TaskServiceEdgeFlow_subtask_9_2Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests)
    ]
}