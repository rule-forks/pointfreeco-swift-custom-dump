extension SIMD {
    public var customDumpMirror: Mirror {
        Mirror(self, unlabeledChildren: indices.map { self[$0] })
    }
}
