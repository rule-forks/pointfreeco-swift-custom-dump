public import Foundation

extension TimeZone: CustomDumpReflectable {
    public var customDumpMirror: Mirror {
        .init(
            self,
            children: [
                "identifier": self.identifier,
                "abbreviation": self.abbreviation() as Any,
                "secondsFromGMT": self.secondsFromGMT(),
                "isDaylightSavingTime": self.isDaylightSavingTime(),
            ],
            displayStyle: .struct
        )
    }
}
