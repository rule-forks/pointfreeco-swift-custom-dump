extension String {
    init?(stringProtocol value: Any) {
        guard let value = value as? any StringProtocol else { return nil }
        self.init(value)
    }

    func indenting(by count: Int) -> String {
        self.indenting(with: String(repeating: " ", count: count))
    }

    func indenting(with prefix: String) -> String {
        guard !prefix.isEmpty else { return self }
        var indented = Array(prefix.utf8)
        for byte in self.utf8 {
            indented.append(byte)
            if byte == UInt8(ascii: "\n") { indented.append(contentsOf: prefix.utf8) }
        }
        return String(decoding: indented, as: UTF8.self)
    }

    func hashCount(isMultiline: Bool) -> Int {
        let (pattern, offset) = isMultiline ? (/"""#*/, 2) : (/"#*/, 0)
        return self.matches(of: pattern).reduce(0) { max($0, $1.output.utf8.count - offset) }
    }
}
