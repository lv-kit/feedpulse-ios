// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Feedpulse",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        .library(name: "Feedpulse", targets: ["Feedpulse"]),
    ],
    targets: [
        .target(name: "Feedpulse"),
        .testTarget(
            name: "FeedpulseTests",
            dependencies: ["Feedpulse"],
            resources: [.copy("Fixtures")]
        ),
    ]
)
