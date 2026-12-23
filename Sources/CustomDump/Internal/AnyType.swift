func typeName(
    _ type: Any.Type,
    qualified: Bool = true,
    genericsAbbreviated: Bool = true
) -> String {
    var name = _typeName(type, qualified: qualified)
        .replacing(/\(unknown context at \$[[:xdigit:]]+\)\./, with: "")
    for _ in 1...10 {
        let abbreviated =
            name
            .replacing(/\bSwift.Optional<([^><]+)>/.wordBoundaryKind(.simple)) { "\($0.1)?" }
            .replacing(/\bSwift.Array<([^><]+)>/.wordBoundaryKind(.simple)) { "[\($0.1)]" }
            .replacing(/\bSwift.Dictionary<([^,<]+), ([^><]+)>/.wordBoundaryKind(.simple)) {
                "[\($0.1): \($0.2)]"
            }
        if abbreviated == name { break }
        name = abbreviated
    }
    name = name.replacing(/\w+\.([\w.]+)/) { $0.1 }
    if genericsAbbreviated {
        name = name.replacing(/<.+>/, with: "")
    }
    return name
}
