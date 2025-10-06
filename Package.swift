// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "thinkingorb",
    platforms: [.macOS(.v15), .iOS(.v18), .watchOS(.v10), .visionOS(.v1)],
    products: [
        .library(
            name: "thinkingorb",
            targets: ["thinkingorb"]
        ),
    ],
    targets: [
        .target(name: "thinkingorb"),
        .executableTarget(name: "thinkingapp", dependencies: ["thinkingorb"])

    ]
)
