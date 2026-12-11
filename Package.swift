// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "pointfreeco-swift-custom-dump",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "CustomDump", targets: ["CustomDump"])
    ],
    traits: [
        "FoundationNetworking",
        .default(enabledTraits: ["FoundationNetworking"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-forks/pointfreeco-swift-issue-reporting", branch: "main")
    ],
    targets: [
        .target(
            name: "CustomDump",
            dependencies: [
                .product(name: "IssueReporting", package: "pointfreeco-swift-issue-reporting")
            ]
        ),
        .testTarget(
            name: "CustomDumpTests",
            dependencies: [
                .target(name: "CustomDump"),
                .product(name: "IssueReportingTestSupport", package: "pointfreeco-swift-issue-reporting"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro, .test].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
            .treatWarning("DeprecatedDeclaration", as: .warning),
        ]
}

for target in package.targets where target.type == .test {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("ImmutableWeakCaptures"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        ]
}
