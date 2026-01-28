// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "dough-core",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "DoughCore",
            targets: ["DoughCore"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/apple/swift-collections.git",
            .upToNextMinor(from: "1.1.4")
        )
    ],
    targets: [
        .target(
            name: "DoughCore",
            dependencies: [
                .product(name: "Collections", package: "swift-collections")
            ]
        ),
        .testTarget(
            name: "DoughCoreTests",
            dependencies: [
                "DoughCore",
                .product(name: "Collections", package: "swift-collections")
            ]
        ),
    ]
)
