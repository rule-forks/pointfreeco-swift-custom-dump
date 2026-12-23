import Foundation
import IssueReporting

public func expectNoDifference<T: Equatable>(
    _ expression1: @autoclosure () throws -> T,
    _ expression2: @autoclosure () throws -> T,
    _ message: @autoclosure () -> String? = nil,
    fileID: StaticString = #fileID,
    filePath: StaticString = #filePath,
    line: UInt = #line,
    column: UInt = #column
) {
    do throws(any Swift.Error) {
        let expression1 = try expression1()
        let expression2 = try expression2()
        let message = message()
        guard expression1 != expression2 else { return }
        let format = DiffFormat.proportional
        guard let difference = diff(expression1, expression2, format: format)
        else {
            reportIssue(
                """
                ("\(expression1)" is not equal to ("\(expression2)"), but no difference was detected.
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

            (First: \(format.first), Second: \(format.second))
            """,
            fileID: fileID,
            filePath: filePath,
            line: line,
            column: column
        )
    } catch {
        reportIssue(
            error,
            fileID: fileID,
            filePath: filePath,
            line: line,
            column: column
        )
    }
}
