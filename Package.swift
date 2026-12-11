// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "tension",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Tension", targets: ["Tension"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/force", branch: "main"),
        .package(url: "https://github.com/rule-codes/space", branch: "main"),
        .package(url: "https://github.com/rule-codes/stiffness", branch: "main"),
    ],
    targets: [
        .target(
            name: "Tension",
            dependencies: [
                .product(name: "Quantity", package: "quantity")
            ]
        ),
        .testTarget(
            name: "Tension Tests",
            dependencies: [
                .target(name: "Tension"),
                .product(name: "Force", package: "force"),
                .product(name: "Space", package: "space"),
                .product(name: "Stiffness", package: "stiffness"),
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
