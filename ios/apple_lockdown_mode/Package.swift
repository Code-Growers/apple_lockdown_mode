// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "apple_lockdown_mode",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "apple-lockdown-mode", targets: ["apple_lockdown_mode"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "apple_lockdown_mode",
            dependencies: [],
            resources: []
        )
    ]
)
