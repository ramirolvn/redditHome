// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "FeaturesHome",
    platforms: [
        .iOS(.v15)
    ],
    products: [.library(name: "FeaturesHome", targets: ["FeaturesHome"])],
    dependencies: [
        .package(path: "../../Models"),
        .package(path: "../../NetworkPackage"),
        .package(path: "../../UIPackage")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(name: "FeaturesHome", dependencies: ["Models","NetworkPackage", "UIPackage"], path: "Sources/Home")

    ]
)
