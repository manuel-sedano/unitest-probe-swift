import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceSubtask102Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask102Tests = [
        ("test_task_10_2_01_testAdd", test_task_10_2_01_testAdd),
        ("test_task_10_2_02_createNonblankTask", test_task_10_2_02_createNonblankTask),
        ("test_task_10_2_03_rejectBlankCreationTitles", test_task_10_2_03_rejectBlankCreationTitles),
        ("test_task_10_2_04_completeRenameAndDeleteExistingTask", test_task_10_2_04_completeRenameAndDeleteExistingTask),
        ("test_task_10_2_05_rejectUnknownIdsAndBlankRename", test_task_10_2_05_rejectUnknownIdsAndBlankRename),
    ]
}

fileprivate extension TaskServiceTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceTests = [
        ("test_subtask_10_1_TC_01_taskDomainTestsAccessLibraryFromTestTarget", test_subtask_10_1_TC_01_taskDomainTestsAccessLibraryFromTestTarget),
        ("test_subtask_10_1_TC_02_addReturnsItemAndListContainsIt", test_subtask_10_1_TC_02_addReturnsItemAndListContainsIt),
        ("test_subtask_10_1_TC_03_taskItemDefaultsToIncomplete", test_subtask_10_1_TC_03_taskItemDefaultsToIncomplete),
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
func __UnitestProbeSwiftTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(TaskServiceSubtask102Tests.__allTests__TaskServiceSubtask102Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
    ]
}