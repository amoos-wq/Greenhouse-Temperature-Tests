
 // swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GreenhouseApp",
    products: [
        .library(
            name: "GreenhouseApp",
            targets: ["GreenhouseApp"]
        )
    ],
    targets: [
        .target(
            name: "GreenhouseApp"
        ),
        .testTarget(
            name: "GreenhouseAppTests",
            dependencies: ["GreenhouseApp"]
        )
    ]
)
