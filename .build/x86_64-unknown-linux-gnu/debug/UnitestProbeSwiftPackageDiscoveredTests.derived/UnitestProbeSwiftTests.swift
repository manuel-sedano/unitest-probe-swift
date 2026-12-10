import XCTest
@testable import UnitestProbeSwiftTests

fileprivate extension TaskServiceSubtask8_1Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskServiceSubtask8_1Tests = [
        ("testDuplicateTitlesAreAllowedWithDistinctIDs", testDuplicateTitlesAreAllowedWithDistinctIDs)
    ]
}

fileprivate extension TaskServiceSubtask8_2Tests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    static nonisolated(unsafe) let __allTests__TaskServiceSubtask8_2Tests = [
        ("testAddingSameNonBlankTitleTwiceRetainsBothTitlesInInsertionOrder", testAddingSameNonBlankTitleTwiceRetainsBothTitlesInInsertionOrder),
        ("testDuplicateTitlesCreateSeparateRecordsWithDistinctNonEmptyIDs", testDuplicateTitlesCreateSeparateRecordsWithDistinctNonEmptyIDs),
        ("testTitlesDifferingOnlyBySurroundingWhitespaceAreRetainedIndependently", testTitlesDifferingOnlyBySurroundingWhitespaceAreRetainedIndependently)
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
        testCase(TaskServiceSubtask8_1Tests.__allTests__TaskServiceSubtask8_1Tests),
        testCase(TaskServiceSubtask8_2Tests.__allTests__TaskServiceSubtask8_2Tests),
        testCase(TaskServiceTests.__allTests__TaskServiceTests)
    ]
}