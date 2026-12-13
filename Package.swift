// swift-tools-version: 6.3

import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .swiftLanguageMode(.v6),
    .enableExperimentalFeature("StrictConcurrency"),
]

let package = Package(
    name: "AccessibilityKit",
    platforms: [
        .macOS(.v15),
        .iOS(.v18),
        .visionOS(.v2),
        .watchOS(.v11),
        .tvOS(.v26),
    ],
    products: [
        .library(name: "AccessibilityKit", targets: ["AccessibilityKit"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ajmcclary/DesignKit.git", from: "4.0.0"),
        .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.5.0"),
    ],
    targets: [
        .target(
            name: "AccessibilityKit",
            dependencies: [.product(name: "DesignTokens", package: "DesignKit")],
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "AccessibilityKitTests",
            dependencies: ["AccessibilityKit"],
            swiftSettings: swiftSettings
        ),
    ]
)
