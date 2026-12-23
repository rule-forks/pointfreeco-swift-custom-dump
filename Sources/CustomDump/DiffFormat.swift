import Foundation

public func diff<T>(_ lhs: T, _ rhs: T, format: DiffFormat = .default) -> String? {
    var tracker = ObjectTracker()

    func diffHelp(
        _ lhs: Any,
        _ rhs: Any,
        lhsName: String?,
        rhsName: String?,
        separator: String,
        indent: Int,
        isRoot: Bool
    ) -> String {
        let rhsName = rhsName ?? lhsName
        guard lhsName != rhsName || !isMirrorEqual(lhs, rhs) else {
            return _customDump(
                lhs,
                name: rhsName,
                indent: indent,
                isRoot: isRoot,
                maxDepth: 0,
                tracker: &tracker
            )
            .appending(separator)
            .indenting(with: format.both + " ")
        }

        let lhsMirror = Mirror(customDumpReflecting: lhs)
        let rhsMirror = Mirror(customDumpReflecting: rhs)
        var out = ""

        func diffEverything() {
            var lhs = _customDump(
                lhs,
                name: lhsName,
                indent: indent,
                isRoot: isRoot,
                maxDepth: .max,
                tracker: &tracker
            )
            var rhs = _customDump(
                rhs,
                name: rhsName,
                indent: indent,
                isRoot: isRoot,
                maxDepth: .max,
                tracker: &tracker
            )
            if lhs == rhs {
                if lhsMirror.subjectType != rhsMirror.subjectType {
                    lhs.append(" as \(typeName(lhsMirror.subjectType))")
                    rhs.append(" as \(typeName(rhsMirror.subjectType))")
                }
            }
            lhs.append(separator)
            rhs.append(separator)

            print(
                lhs.indenting(with: format.first + " "),
                to: &out
            )
            print(
                rhs.indenting(with: format.second + " "),
                terminator: "",
                to: &out
            )
        }

        guard lhsMirror.subjectType == rhsMirror.subjectType
        else {
            diffEverything()
            return out
        }

        func diffChildren(
            lhs: Any = lhs,
            rhs: Any = rhs,
            _ lhsMirror: Mirror,
            _ rhsMirror: Mirror,
            lhsName: String? = lhsName,
            rhsName: String? = rhsName,
            nameSuffix: String = ":",
            prefix: String,
            suffix: String,
            elementIndent: Int,
            elementSeparator: String,
            collapseUnchanged: Bool,
            filter isIncluded: (Mirror.Child) -> Bool = { _ in true },
            areEquivalent: (Mirror.Child, Mirror.Child) -> Bool = { $0.label == $1.label },
            areInIncreasingOrder: ((Mirror.Child, Mirror.Child) -> Bool)? = nil,
            map transform: (inout Mirror.Child, Int) -> Void = { _, _ in }
        ) {
            var lhsChildren = Array(lhsMirror.children)
            var rhsChildren = Array(rhsMirror.children)

            if isMirrorEqual(lhsChildren, rhsChildren),
                !(lhs is any _CustomDiffObject),
                !(rhs is any _CustomDiffObject)
            {
                let lhsDump =
                    _customDump(
                        lhs,
                        name: lhsName,
                        nameSuffix: nameSuffix,
                        indent: indent,
                        isRoot: false,
                        maxDepth: 0,
                        tracker: &tracker
                    ) + separator
                let rhsDump =
                    _customDump(
                        rhs,
                        name: rhsName,
                        nameSuffix: nameSuffix,
                        indent: indent,
                        isRoot: false,
                        maxDepth: 0,
                        tracker: &tracker
                    ) + separator
                if lhsDump == rhsDump {
                    print(
                        "// Not equal but no difference detected:"
                            .indenting(by: indent)
                            .indenting(with: format.both + " "),
                        to: &out
                    )
                }
                print(
                    lhsDump.indenting(with: format.first + " "),
                    to: &out
                )
                print(
                    rhsDump.indenting(with: format.second + " "),
                    terminator: "",
                    to: &out
                )
                return
            }

            guard
                (!lhsMirror.isSingleValueContainer && !rhsMirror.isSingleValueContainer)
                    || lhs is any _CustomDiffObject
                    || rhs is any _CustomDiffObject
            else {
                print(
                    _customDump(
                        lhs,
                        name: lhsName,
                        nameSuffix: nameSuffix,
                        indent: indent,
                        isRoot: isRoot,
                        maxDepth: .max,
                        tracker: &tracker
                    )
                    .indenting(with: format.first + " "),
                    to: &out
                )
                print(
                    _customDump(
                        rhs,
                        name: rhsName,
                        nameSuffix: nameSuffix,
                        indent: indent,
                        isRoot: isRoot,
                        maxDepth: .max,
                        tracker: &tracker
                    )
                    .indenting(with: format.second + " "),
                    terminator: "",
                    to: &out
                )
                return
            }

            lhsChildren.removeAll(where: { !isIncluded($0) })
            rhsChildren.removeAll(where: { !isIncluded($0) })

            let name = rhsName.map { "\($0)\(nameSuffix) " } ?? ""
            print(
                name
                    .appending(prefix)
                    .indenting(by: indent)
                    .indenting(with: format.both + " "),
                to: &out
            )

            if let areInIncreasingOrder {
                lhsChildren.sort(by: areInIncreasingOrder)
                rhsChildren.sort(by: areInIncreasingOrder)
            }

            let difference = rhsChildren.difference(from: lhsChildren, by: areEquivalent)

            var lhsOffset = 0
            var rhsOffset = 0
            var unchangedBuffer: [Mirror.Child] = []

            func flushUnchanged() {
                guard collapseUnchanged else { return }
                if areInIncreasingOrder == nil && unchangedBuffer.count == 1 {
                    let child = unchangedBuffer[0]
                    print(
                        _customDump(
                            child.value,
                            name: child.label,
                            indent: indent + elementIndent,
                            isRoot: false,
                            maxDepth: 0,
                            tracker: &tracker
                        )
                        .indenting(with: format.both + " "),
                        terminator: rhsOffset == rhsChildren.count ? "\n" : "\(elementSeparator)\n",
                        to: &out
                    )
                } else if areInIncreasingOrder != nil && unchangedBuffer.count == 1
                    || unchangedBuffer.count > 1
                {
                    print(
                        "… (\(unchangedBuffer.count) unchanged)"
                            .indenting(by: indent + elementIndent)
                            .indenting(with: format.both + " "),
                        terminator: rhsOffset == rhsChildren.count ? "\n" : "\(elementSeparator)\n",
                        to: &out
                    )
                }
                unchangedBuffer.removeAll()
            }

            let removedOffsets = Set(difference.removals.map(\.offset))
            let insertedOffsets = Set(difference.insertions.map(\.offset))

            while lhsOffset < lhsChildren.count || rhsOffset < rhsChildren.count {
                let isRemoval = removedOffsets.contains(lhsOffset)
                let isInsertion = insertedOffsets.contains(rhsOffset)

                if collapseUnchanged,
                    !isRemoval,
                    !isInsertion,
                    isMirrorEqual(lhsChildren[lhsOffset], rhsChildren[rhsOffset])
                {
                    var child = rhsChildren[rhsOffset]
                    transform(&child, rhsOffset)
                    unchangedBuffer.append(child)
                    lhsOffset += 1
                    rhsOffset += 1
                    continue
                }

                if areInIncreasingOrder == nil {
                    flushUnchanged()
                }

                switch (isRemoval, isInsertion) {
                case (true, true), (false, false):
                    var lhsChild = lhsChildren[lhsOffset]
                    var rhsChild = rhsChildren[rhsOffset]
                    transform(&lhsChild, isRemoval ? lhsOffset : rhsOffset)
                    transform(&rhsChild, rhsOffset)
                    print(
                        diffHelp(
                            lhsChild.value,
                            rhsChild.value,
                            lhsName: lhsChild.label,
                            rhsName: rhsChild.label,
                            separator: lhsOffset == lhsChildren.indices.last && rhsOffset == rhsChildren.indices.last
                                ? ""
                                : elementSeparator,
                            indent: indent + elementIndent,
                            isRoot: false
                        ),
                        to: &out
                    )
                    lhsOffset += 1
                    rhsOffset += 1
                    continue

                case (true, false):
                    var lhsChild = lhsChildren[lhsOffset]
                    transform(&lhsChild, lhsOffset)
                    print(
                        _customDump(
                            lhsChild.value,
                            name: lhsChild.label,
                            indent: indent + elementIndent,
                            isRoot: false,
                            maxDepth: .max,
                            tracker: &tracker
                        )
                        .indenting(with: format.first + " "),
                        terminator: lhsOffset == lhsChildren.indices.last ? "\n" : "\(elementSeparator)\n",
                        to: &out
                    )
                    lhsOffset += 1

                case (false, true):
                    var rhsChild = rhsChildren[rhsOffset]
                    transform(&rhsChild, rhsOffset)
                    print(
                        _customDump(
                            rhsChild.value,
                            name: rhsChild.label,
                            indent: indent + elementIndent,
                            isRoot: false,
                            maxDepth: .max,
                            tracker: &tracker
                        )
                        .indenting(with: format.second + " "),
                        terminator: rhsOffset == rhsChildren.indices.last && unchangedBuffer.isEmpty
                            ? "\n"
                            : "\(elementSeparator)\n",
                        to: &out
                    )
                    rhsOffset += 1
                }
            }

            flushUnchanged()

            print(
                suffix
                    .indenting(by: indent)
                    .indenting(with: format.both + " "),
                terminator: separator,
                to: &out
            )
        }

        switch (lhs, lhsMirror.displayStyle, rhs, rhsMirror.displayStyle) {
        case (is any CustomDumpStringConvertible, _, is any CustomDumpStringConvertible, _):
            diffEverything()

        case (let lhs as any _CustomDiffObject, _, let rhs as any _CustomDiffObject, _):
            let lhsItem = lhs._objectIdentifier
            let rhsItem = rhs._objectIdentifier
            if lhsItem == rhsItem {
                let customType = lhs._customDiffType
                let (lhs, rhs) = lhs._customDiffValues
                let lhsMirror = Mirror(customDumpReflecting: lhs)
                let rhsMirror = Mirror(customDumpReflecting: rhs)
                let subjectType =
                    customType.map { typeName($0) }
                    ?? typeName(lhsMirror.subjectType)
                var occurrence = tracker.occurrencePerType[subjectType, default: 0] {
                    didSet { tracker.occurrencePerType[subjectType] = occurrence }
                }
                var id: String {
                    let id = tracker.idPerItem[lhsItem, default: occurrence]
                    tracker.idPerItem[lhsItem] = id
                    return id > 0 ? "#\(id)" : ""
                }
                func label(_ name: String?) -> String? {
                    switch (name, id.isEmpty) {
                    case (let name?, false): return "\(name): \(id)"
                    case (let name?, true): return "\(name):"
                    case (nil, false): return id
                    case (nil, true): return nil
                    }
                }
                if tracker.visitedItems.contains(lhsItem) {
                    print(
                        "\(lhsName.map { "\($0): " } ?? "")\(id.isEmpty ? "" : "\(id) ")\(subjectType)(↩︎)\(separator)"
                            .indenting(by: indent)
                            .indenting(with: format.both + " "),
                        terminator: "",
                        to: &out
                    )
                } else {
                    let lhsLabel = label(lhsName)
                    let rhsLabel = label(rhsName)
                    tracker.visitedItems.insert(lhsItem)
                    occurrence += 1
                    diffChildren(
                        lhs: lhs,
                        rhs: rhs,
                        lhsMirror,
                        rhsMirror,
                        lhsName: lhsLabel,
                        rhsName: rhsLabel,
                        nameSuffix: "",
                        prefix: "\(subjectType)(",
                        suffix: ")",
                        elementIndent: 2,
                        elementSeparator: ",",
                        collapseUnchanged: false,
                        filter: macroPropertyFilter(for: lhs)
                    )
                }
            } else {
                diffEverything()
            }

        case (let lhs as any CustomDumpRepresentable, _, let rhs as any CustomDumpRepresentable, _):
            out.write(
                diffHelp(
                    lhs.customDumpValue,
                    rhs.customDumpValue,
                    lhsName: lhsName,
                    rhsName: rhsName,
                    separator: separator,
                    indent: indent,
                    isRoot: isRoot
                )
            )

        case (let lhs as AnyObject, .class?, let rhs as AnyObject, .class?):
            let lhsItem = ObjectIdentifier(lhs)
            let rhsItem = ObjectIdentifier(rhs)
            let subjectType = typeName(lhsMirror.subjectType)
            if !tracker.visitedItems.contains(lhsItem) && !tracker.visitedItems.contains(rhsItem) {
                if lhsItem == rhsItem {
                    diffChildren(
                        lhsMirror,
                        rhsMirror,
                        prefix: "\(subjectType)(",
                        suffix: ")",
                        elementIndent: 2,
                        elementSeparator: ",",
                        collapseUnchanged: false,
                        filter: macroPropertyFilter(for: lhs)
                    )
                } else {
                    diffEverything()
                }
            } else {
                var occurrence: UInt { tracker.occurrencePerType[subjectType, default: 0] }
                if tracker.visitedItems.contains(lhsItem) {
                    var lhsID: String {
                        let id = tracker.idPerItem[lhsItem, default: occurrence]
                        tracker.idPerItem[lhsItem] = id
                        return id > 0 ? "#\(id) " : ""
                    }
                    print(
                        "\(lhsName.map { "\($0): " } ?? "")\(lhsID)\(subjectType)(↩︎)"
                            .indenting(by: indent)
                            .indenting(with: format.first + " "),
                        to: &out
                    )
                } else {
                    print(
                        _customDump(
                            lhs,
                            name: lhsName,
                            indent: indent,
                            isRoot: isRoot,
                            maxDepth: .max,
                            tracker: &tracker
                        )
                        .indenting(with: format.first + " "),
                        terminator: "",
                        to: &out
                    )
                }
                if tracker.visitedItems.contains(rhsItem) {
                    var rhsID: String {
                        let id = tracker.idPerItem[rhsItem, default: occurrence]
                        tracker.idPerItem[rhsItem] = id
                        return id > 0 ? "#\(id) " : ""
                    }
                    print(
                        "\(rhsName.map { "\($0): " } ?? "")\(rhsID)\(subjectType)(↩︎)"
                            .indenting(by: indent)
                            .indenting(with: format.second + " "),
                        terminator: "",
                        to: &out
                    )
                } else {
                    print(
                        _customDump(
                            rhs,
                            name: rhsName,
                            indent: indent,
                            isRoot: isRoot,
                            maxDepth: .max,
                            tracker: &tracker
                        )
                        .indenting(with: format.second + " "),
                        terminator: "",
                        to: &out
                    )
                }
            }

        case (_, .collection?, _, .collection?):
            diffChildren(
                lhsMirror,
                rhsMirror,
                prefix: "[",
                suffix: "]",
                elementIndent: 2,
                elementSeparator: ",",
                collapseUnchanged: true,
                areEquivalent: {
                    isIdentityEqual($0.value, $1.value) || isMirrorEqual($0.value, $1.value)
                },
                map: { $0.label = "[\($1)]" }
            )

        case (_, .dictionary?, _, .dictionary?):
            diffChildren(
                lhsMirror,
                rhsMirror,
                prefix: "[",
                suffix: "]",
                elementIndent: 2,
                elementSeparator: ",",
                collapseUnchanged: true,
                areEquivalent: {
                    guard
                        let lhs = $0.value as? (key: AnyHashable, value: Any),
                        let rhs = $1.value as? (key: AnyHashable, value: Any)
                    else {
                        return isMirrorEqual($0.value, $1.value)
                    }
                    return lhs.key == rhs.key
                },
                areInIncreasingOrder: lhsMirror.subjectType is any _UnorderedCollection.Type
                    ? {
                        let (lhsValue, rhsValue): (Any, Any)
                        if let lhs = $0.value as? (key: AnyHashable, value: Any),
                            let rhs = $1.value as? (key: AnyHashable, value: Any)
                        {
                            lhsValue = lhs.key.base
                            rhsValue = rhs.key.base
                        } else {
                            lhsValue = $0.value
                            rhsValue = $1.value
                        }
                        let lhsDump = _customDump(
                            lhsValue,
                            name: nil,
                            indent: 0,
                            isRoot: false,
                            maxDepth: 1,
                            tracker: &tracker
                        )
                        let rhsDump = _customDump(
                            rhsValue,
                            name: nil,
                            indent: 0,
                            isRoot: false,
                            maxDepth: 1,
                            tracker: &tracker
                        )
                        return lhsDump < rhsDump
                    }
                    : nil,
                map: { child, _ in
                    guard let pair = child.value as? (key: AnyHashable, value: Any) else { return }
                    child = (
                        _customDump(
                            pair.key.base,
                            name: nil,
                            indent: 0,
                            isRoot: false,
                            maxDepth: 1,
                            tracker: &tracker
                        ),
                        pair.value
                    )
                }
            )

        case (_, .enum?, _, .enum?):
            guard
                let lhsChild = lhsMirror.children.first,
                let rhsChild = rhsMirror.children.first,
                let caseName = lhsChild.label,
                caseName == rhsChild.label
            else {
                diffEverything()
                break
            }
            let lhsChildMirror = Mirror(customDumpReflecting: lhsChild.value)
            let rhsChildMirror = Mirror(customDumpReflecting: rhsChild.value)
            let lhsAssociatedValuesMirror =
                lhsChildMirror.displayStyle == .tuple
                ? lhsChildMirror
                : Mirror(lhs, unlabeledChildren: [lhsChild.value], displayStyle: .tuple)
            let rhsAssociatedValuesMirror =
                rhsChildMirror.displayStyle == .tuple
                ? rhsChildMirror
                : Mirror(rhs, unlabeledChildren: [rhsChild.value], displayStyle: .tuple)

            let subjectType = isRoot ? typeName(lhsMirror.subjectType) : ""
            diffChildren(
                lhsAssociatedValuesMirror,
                rhsAssociatedValuesMirror,
                prefix: "\(subjectType).\(caseName)(",
                suffix: ")",
                elementIndent: 2,
                elementSeparator: ",",
                collapseUnchanged: false,
                map: { child, _ in
                    if child.label?.first == "." {
                        child.label = nil
                    }
                }
            )

        case (_, .optional?, _, .optional?):
            guard
                let lhsValue = lhsMirror.children.first?.value,
                let rhsValue = rhsMirror.children.first?.value
            else {
                diffEverything()
                break
            }

            out.write(
                diffHelp(
                    lhsValue,
                    rhsValue,
                    lhsName: lhsName,
                    rhsName: rhsName,
                    separator: separator,
                    indent: indent,
                    isRoot: isRoot
                )
            )

        case (_, .set?, _, .set?):
            diffChildren(
                lhsMirror,
                rhsMirror,
                prefix: "Set([",
                suffix: "])",
                elementIndent: 2,
                elementSeparator: ",",
                collapseUnchanged: true,
                areEquivalent: {
                    isIdentityEqual($0.value, $1.value) || isMirrorEqual($0.value, $1.value)
                },
                areInIncreasingOrder: lhsMirror.subjectType is any _UnorderedCollection.Type
                    ? {
                        let lhsDump = _customDump(
                            $0.value,
                            name: nil,
                            indent: 0,
                            isRoot: false,
                            maxDepth: 1,
                            tracker: &tracker
                        )
                        let rhsDump = _customDump(
                            $1.value,
                            name: nil,
                            indent: 0,
                            isRoot: false,
                            maxDepth: 1,
                            tracker: &tracker
                        )
                        return lhsDump < rhsDump
                    }
                    : nil
            )

        case (_, .struct?, _, .struct?):
            diffChildren(
                lhsMirror,
                rhsMirror,
                prefix: "\(typeName(lhsMirror.subjectType))(",
                suffix: ")",
                elementIndent: 2,
                elementSeparator: ",",
                collapseUnchanged: false,
                filter: macroPropertyFilter(for: lhs)
            )

        case (_, .tuple?, _, .tuple?):
            diffChildren(
                lhsMirror,
                rhsMirror,
                prefix: "(",
                suffix: ")",
                elementIndent: 2,
                elementSeparator: ",",
                collapseUnchanged: false,
                map: { child, _ in
                    if child.label?.first == "." {
                        child.label = nil
                    }
                }
            )

        default:
            if let lhs = String(stringProtocol: lhs),
                let rhs = String(stringProtocol: rhs),
                lhs.contains(where: \.isNewline) || rhs.contains(where: \.isNewline)
            {
                let lhsMirror = Mirror(
                    customDumpReflecting:
                        lhs.isEmpty
                        ? []
                        : lhs
                            .split(separator: "\n", omittingEmptySubsequences: false)
                            .map(Line.init(rawValue:))
                )
                let rhsMirror = Mirror(
                    customDumpReflecting:
                        rhs.isEmpty
                        ? []
                        : rhs
                            .split(separator: "\n", omittingEmptySubsequences: false)
                            .map(Line.init(rawValue:))
                )
                let hashes = String(
                    repeating: "#",
                    count: max(lhs.hashCount(isMultiline: true), rhs.hashCount(isMultiline: true))
                )
                diffChildren(
                    lhsMirror,
                    rhsMirror,
                    prefix: "\(hashes)\"\"\"",
                    suffix: rhsName != nil ? "  \"\"\"\(hashes)" : "\"\"\"\(hashes)",
                    elementIndent: rhsName != nil ? 2 : 0,
                    elementSeparator: "",
                    collapseUnchanged: false,
                    areEquivalent: {
                        isIdentityEqual($0.value, $1.value) || isMirrorEqual($0.value, $1.value)
                    }
                )
            } else {
                diffEverything()
            }
        }

        return out
    }

    guard !isMirrorEqual(lhs, rhs) else { return nil }

    var diff = diffHelp(lhs, rhs, lhsName: nil, rhsName: nil, separator: "", indent: 0, isRoot: true)
    if diff.last == "\n" { diff.removeLast() }
    return diff
}

public struct DiffFormat: Sendable {
    public var first: String

    public var second: String

    public var both: String

    public init(
        first: String,
        second: String,
        both: String
    ) {
        self.first = first
        self.second = second
        self.both = both
    }
}

private struct Line: CustomDumpStringConvertible, Identifiable {
    var rawValue: Substring
}

public protocol _CustomDiffObject {
    var _customDiffValues: (Any, Any) { get }
    var _customDiffType: Any.Type? { get }
    var _objectIdentifier: ObjectIdentifier { get }
}

extension _CustomDiffObject {
    public var _customDiffType: Any.Type? { nil }
}

extension _CustomDiffObject where Self: AnyObject {
    public var _objectIdentifier: ObjectIdentifier {
        ObjectIdentifier(self)
    }
}

extension DiffFormat {

    public static let `default` = Self(first: "-", second: "+", both: " ")

    public static let proportional = Self(first: "\u{2212}", second: "+", both: "\u{2007}")
}

extension Line {

    var id: Substring {
        self.rawValue
    }

    var customDumpDescription: String {
        .init(self.rawValue)
    }
}
