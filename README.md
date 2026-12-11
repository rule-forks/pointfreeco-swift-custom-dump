# pointfreeco-swift-custom-dump

The API of Point-Free's [swift-custom-dump](https://github.com/pointfreeco/swift-custom-dump) 1.7.3, over rule.codes. This package and the rule.codes packages it links are under AGPL 3.0 only (`LICENSE.md`); a commercial licence is sold at https://rule.codes.

Code that is written against Point-Free's library builds against this one by changing the package it names. The module is still `CustomDump`, and Point-Free's own tests pass against it.

| Point-Free's name | What gives it here |
|---|---|
| Reporting a difference as an issue (`expectNoDifference`, `expectDifference`) | `reportIssue` of [pointfreeco-swift-issue-reporting](https://github.com/rule-forks/pointfreeco-swift-issue-reporting), over rule.codes' test |
| `customDump`, `diff`, `CustomDumpStringConvertible`, `CustomDumpReflectable`, `CustomDumpRepresentable` and the conformances of Apple's types | Point-Free's code: rule.codes has no package that describes a value by reflection, and the text it prints is Point-Free's own format |

```swift
.package(url: "https://github.com/rule-forks/pointfreeco-swift-custom-dump", branch: "main")

.product(name: "CustomDump", package: "pointfreeco-swift-custom-dump")
```

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for macOS, iOS, tvOS, watchOS and visionOS 27.

No rule.codes package depends on this one.

## License

The names, documentation and the code marked above as Point-Free's are Point-Free's, under the MIT licence in `LICENSE`. This package's own code is under AGPL 3.0 only, in `LICENSE.md`.
