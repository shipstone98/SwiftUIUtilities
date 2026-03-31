// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "SwiftUIUtilities",
    products: [
        .library(name: "SwiftUIUtilities", targets: ["SwiftUIUtilities"])
    ],
    targets: [
        .target(name: "SwiftUIUtilities"),
        .testTarget(
            name: "SwiftUIUtilitiesTests",
            dependencies: ["SwiftUIUtilities"]
        )
    ],
    swiftLanguageModes: [.v6]
)
