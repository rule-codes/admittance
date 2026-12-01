// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "admittance",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Admittance", targets: ["Admittance"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/force", branch: "main"),
        .package(url: "https://github.com/rule-codes/velocity", branch: "main"),
        .package(url: "https://github.com/rule-codes/impedance", branch: "main"),
    ],
    targets: [
        .target(
            name: "Admittance",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Force", package: "force"),
                .product(name: "Velocity", package: "velocity"),
                .product(name: "Impedance", package: "impedance"),
            ]
        ),
        .testTarget(
            name: "Admittance Tests",
            dependencies: [
                .target(name: "Admittance")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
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
        ]
}
