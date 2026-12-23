#if canImport(CoreLocation)
    public import CoreLocation

    extension CLFloor: CustomDumpReflectable {
        public var customDumpMirror: Mirror {
            Mirror(self, children: ["level": level], displayStyle: .class)
        }
    }
#endif
