// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "SwiftUIUtilities",
    products: [
        .library(name: "SwiftUIUtilities", targets: ["SwiftUIUtilities"])
    ],
    dependencies: [
        .package(name: "Chess", path: "../chess"),
        .package(name: "Sudoku", path: "../sudoku")
    ],
    targets: [
        .target(
            name: "SwiftUIUtilities",
            dependencies: [
                .product(name: "Chess", package: "Chess"),
                .product(name: "Sudoku", package: "Sudoku")
            ]
        ),
        .testTarget(
            name: "SwiftUIUtilitiesTests",
            dependencies: ["SwiftUIUtilities"]
        )
    ],
    swiftLanguageModes: [.v6]
)
