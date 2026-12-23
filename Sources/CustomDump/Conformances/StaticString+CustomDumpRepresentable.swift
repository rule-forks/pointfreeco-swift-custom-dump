extension StaticString: CustomDumpRepresentable {
    public var customDumpValue: Any {
        "\(self)"
    }
}
