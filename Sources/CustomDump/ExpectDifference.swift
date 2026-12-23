import Foundation
import IssueReporting

public func expectDifference<T: Equatable>(
    _ expression: @autoclosure () throws -> T,
    _ message: @autoclosure () -> String? = nil,
    operation: (() throws -> Void)? = nil,
    changes updateExpectingResult: (inout T) throws -> Void,
    fileID: StaticString = #fileID,
    filePath: StaticString = #filePath,
    line: UInt = #line,
    column: UInt = #column
) {
    do throws(any Swift.Error) {
        let original = try expression()
        try operation?()
        var expected = original
        try updateExpectingResult(&expected)
        let actual = try expression()
        expectDifferenceHelp(
            original: original,
            expected: expected,
            actual: actual,
            isExhaustive: operation != nil,
            message: expected != actual || operation != nil ? message() : nil,
            fileID: fileID,
            filePath: filePath,
            line: line,
            column: column
        )
    } catch {
        reportIssue(error, fileID: fileID, filePath: filePath, line: line, column: column)
    }
}

#if compiler(>=6.2)
    nonisolated(nonsending) public func expectDifference<T: Equatable>(
        _ expression: @autoclosure () throws -> T,
        _ message: @autoclosure () -> String? = nil,
        operation: () async throws -> Void,
        changes updateExpectingResult: (inout T) throws -> Void,
        fileID: StaticString = #fileID,
        filePath: StaticString = #filePath,
        line: UInt = #line,
        column: UInt = #column
    ) async {
        do throws(any Swift.Error) {
            let original = try expression()
            try await operation()
            var expected = original
            try updateExpectingResult(&expected)
            let actual = try expression()
            expectDifferenceHelp(
                original: original,
                expected: expected,
                actual: actual,
                isExhaustive: true,
                message: expected != actual ? message() : nil,
                fileID: fileID,
                filePath: filePath,
                line: line,
                column: column
            )
        } catch {
            reportIssue(error, fileID: fileID, filePath: filePath, line: line, column: column)
        }
    }
#else
    public func expectDifference<T: Equatable & Sendable>(
        _ expression: @autoclosure @Sendable () throws -> T,
        _ message: @autoclosure @Sendable () -> String? = nil,
        operation: @Sendable () async throws -> Void,
        changes updateExpectingResult: @Sendable (inout T) throws -> Void,
        fileID: StaticString = #fileID,
        filePath: StaticString = #filePath,
        line: UInt = #line,
        column: UInt = #column
    ) async {
        do throws(any Swift.Error) {
            let original = try expression()
            try await operation()
            var expected = original
            try updateExpectingResult(&expected)
            let actual = try expression()
            expectDifferenceHelp(
                original: original,
                expected: expected,
                actual: actual,
                isExhaustive: true,
                message: expected != actual ? message() : nil,
                fileID: fileID,
                filePath: filePath,
                line: line,
                column: column
            )
        } catch {
            reportIssue(error, fileID: fileID, filePath: filePath, line: line, column: column)
        }
    }
#endif

private func expectDifferenceHelp<T: Equatable>(
    original: T,
    expected: T,
    actual: T,
    isExhaustive: Bool,
    message: String?,
    fileID: StaticString = #fileID,
    filePath: StaticString = #filePath,
    line: UInt = #line,
    column: UInt = #column
) {
    guard expected != actual else {
        if isExhaustive, original == actual {
            reportIssue(
                """
                \(message?.appending(" - ") ?? "")No difference detected after applying changes.
                """,
                fileID: fileID,
                filePath: filePath,
                line: line,
                column: column
            )
        }
        return
    }
    let format = DiffFormat.proportional
    guard let difference = diff(expected, actual, format: format)
    else {
        reportIssue(
            """
            \(message?.appending(" - ") ?? "")\
            ("\(expected)" is not equal to ("\(actual)"), but no difference was detected.
            """,
            fileID: fileID,
            filePath: filePath,
            line: line,
            column: column
        )
        return
    }
    reportIssue(
        """
        \(message?.appending(" - ") ?? "")Difference: …

        \(difference.indenting(by: 2))

        (Expected: \(format.first), Actual: \(format.second))
        """,
        fileID: fileID,
        filePath: filePath,
        line: line,
        column: column
    )
}
