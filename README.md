# pointfreeco-swift-custom-dump

Building this package gives a work under the AGPL 3.0 (`LICENSE`) or under rule.codes' commercial licence, sold at https://rule.codes.

A fork of `pointfreeco/swift-custom-dump`. Not affiliated with `pointfreeco`.

The API of Point-Free's [swift-custom-dump](https://github.com/pointfreeco/swift-custom-dump) 1.7.3, over rule.codes.

Code that is written against Point-Free's library builds against this one when its manifest changes the lines below. The module is still `CustomDump`, and Point-Free's own tests pass against it.

| Point-Free's name | What gives it here |
|---|---|
| Reporting a difference as an issue (`expectNoDifference`, `expectDifference`) | `reportIssue` of [pointfreeco-swift-issue-reporting](https://github.com/rule-forks/pointfreeco-swift-issue-reporting), over rule.codes' test |
| `customDump`, `diff`, `CustomDumpStringConvertible`, `CustomDumpReflectable`, `CustomDumpRepresentable` and the conformances of Apple's types | Point-Free's code: rule.codes has no package that describes a value by reflection, and the text it prints is Point-Free's own format |

```swift
// Point-Free's package
.package(url: "https://github.com/pointfreeco/swift-custom-dump", from: "1.7.3")
.product(name: "CustomDump", package: "swift-custom-dump")

// This fork
.package(url: "https://github.com/rule-forks/pointfreeco-swift-custom-dump", branch: "main")
.product(name: "CustomDump", package: "pointfreeco-swift-custom-dump")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. Where another dependency still takes `https://github.com/pointfreeco/swift-custom-dump`, the root package also sets a mirror, and SwiftPM fetches this fork in its place. SwiftPM reads the address with `.git` at its end as another one, so write the address as the other dependency writes it: set the line that fits, or both:

```sh
swift package config set-mirror --original https://github.com/pointfreeco/swift-custom-dump --mirror https://github.com/rule-forks/pointfreeco-swift-custom-dump
swift package config set-mirror --original https://github.com/pointfreeco/swift-custom-dump.git --mirror https://github.com/rule-forks/pointfreeco-swift-custom-dump
```

A dependency that names a version of the upstream then takes this fork's `main` as well, because the root package names that branch. A scratch package on Linux with Swift 6.4.2 proved these lines on 14 December 2026: with the mirror it builds, and without it SwiftPM refuses two packages with the same modules.

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27.

No rule.codes package depends on this one.

## License

This package's own code is under AGPL 3.0 only, in `LICENSE`. rule.codes sells a commercial licence for it at https://rule.codes. The names, documentation and the code marked above as Point-Free's are Point-Free's, under the MIT licence in `LICENSE-MIT`. Each file that comes from the upstream keeps its header.
