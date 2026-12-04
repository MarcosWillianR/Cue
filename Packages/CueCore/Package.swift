// swift-tools-version: 6.2
// The domain of Cue: FSRS scheduling, the daily study queue and CSV parsing.
// No UI and no storage here, so everything runs and is tested on the Mac with
// `swift test`, without a simulator.

import PackageDescription

let package = Package(
    name: "CueCore",
    platforms: [
        .iOS(.v26),
        // macOS is listed so `swift test` runs natively on the Mac.
        .macOS(.v26),
    ],
    products: [
        .library(name: "CueCore", targets: ["CueCore"]),
    ],
    targets: [
        // Swift 6 language mode is the default for tools-version 6.x:
        // complete data-race checking is on. Unlike the app target, the
        // default actor isolation here is nonisolated: pure values, no MainActor.
        .target(name: "CueCore"),
        .testTarget(name: "CueCoreTests", dependencies: ["CueCore"]),
    ]
)
