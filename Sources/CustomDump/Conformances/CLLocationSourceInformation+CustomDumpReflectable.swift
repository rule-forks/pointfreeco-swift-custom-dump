#if canImport(CoreLocation)
    public import CoreLocation

    @available(iOS 15, macOS 12, tvOS 15, watchOS 8, *)
    extension CLLocationSourceInformation: CustomDumpReflectable {
        public var customDumpMirror: Mirror {
            Mirror(
                self,
                children: [
                    "isProducedByAccessory": isProducedByAccessory,
                    "isSimulatedBySoftware": isSimulatedBySoftware,
                ],
                displayStyle: .class
            )
        }
    }
#endif
