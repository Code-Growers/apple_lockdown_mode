// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "apple_lockdown_mode",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "apple-lockdown-mode", targets: ["apple_lockdown_mode"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "apple_lockdown_mode",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: []
        )
    ]
)
