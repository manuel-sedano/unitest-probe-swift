import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskPersistenceAdapterSubtask13Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskPersistenceAdapterSubtask13Tests = [
        ("testSubtask1301_persistsAndReloadsEveryTaskRecordField", testSubtask1301_persistsAndReloadsEveryTaskRecordField),
        ("testSubtask1302_listsRecordsByStableOrderingMetadataAfterAdapterRecreation", testSubtask1302_listsRecordsByStableOrderingMetadataAfterAdapterRecreation),
        ("testSubtask1303_persistsCompletionChangesWithoutChangingIdentityTitleOrOrder", testSubtask1303_persistsCompletionChangesWithoutChangingIdentityTitleOrOrder),
        ("testSubtask1304_rejectsStaleVersionWithoutOverwritingPersistedRecord", testSubtask1304_rejectsStaleVersionWithoutOverwritingPersistedRecord),
        ("testSubtask1305_returnsEmptyListForNewPersistenceBoundary", testSubtask1305_returnsEmptyListForNewPersistenceBoundary),
    ]
}

fileprivate extension TaskServiceSubtask11Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static let __allTests__TaskServiceSubtask11Tests = [
        ("testCreatedTasksHaveDistinctStableNonBlankIdentities", testCreatedTasksHaveDistinctStableNonBlankIdentities),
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
        testCase(TaskPersistenceAdapterSubtask13Tests.__allTests__TaskPersistenceAdapterSubtask13Tests),
        testCase(TaskServiceSubtask11Tests.__allTests__TaskServiceSubtask11Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests),
    ]
}