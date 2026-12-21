// swift-tools-version:6.0

import PackageDescription

let package = Package(
    name: "Utils",
    platforms: [
        .iOS(.v15),
        .watchOS(.v9),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "PocketUtils",
            type: .static,
            targets: ["PocketUtils"]
        ),
        .library(
            name: "PocketUtilsDynamic",
            type: .dynamic,
            targets: ["PocketUtils"]
        ),
        .library(
            name: "PocketSharing",
            type: .static,
            targets: ["PocketSharing"]
        ),
        .library(
            name: "PocketVector",
            type: .static,
            targets: ["PocketVector"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/pointfreeco/swift-snapshot-testing.git", from: "1.10.0"),
        .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.2.0"),
    ],
    targets: [
        .target(
            name: "PocketUtils",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
            ],
            path: "Utils/Core/Sources"
        ),
        .target(
            name: "PocketSharing",
            dependencies: [],
            path: "Utils/Sharing/Sources"
        ),
        .target(
            name: "PocketVector",
            dependencies: ["PocketUtils"],
            path: "Utils/Vector/Sources"
        ),
        .testTarget(
            name: "UtilsTests",
            dependencies: [
                "PocketUtils",
                "PocketVector",
                .product(name: "SnapshotTesting", package: "swift-snapshot-testing"),
            ],
            path: "UtilsTests/Sources"
        ),
    ],
    swiftLanguageModes: [
        .v5
    ]
)
