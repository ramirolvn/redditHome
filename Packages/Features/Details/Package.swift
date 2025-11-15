// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "FeaturesDetails",
    platforms: [
        .iOS(.v15)
    ],
    products: [.library(name: "FeaturesDetails", targets: ["FeaturesDetails"])],
    dependencies: [
        .package(path: "../../Models"),
        .package(path: "../../UIPackage")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(name: "FeaturesDetails", dependencies: ["Models", "UIPackage"], path: "Sources/Details")

    ]
)
