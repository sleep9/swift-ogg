// swift-tools-version:5.5.0
import PackageDescription

let package = Package(
    name: "SwiftOGG",
    platforms: [
        .iOS(.v10), .macOS(.v10_15),
    ],
    products: [
        .library(name: "SwiftOGG", targets: ["SwiftOGG"]),
    ],
    dependencies: [
        .package(
            name: "YbridOpus",
            url: "https://github.com/vector-im/opus-swift",
            from: "0.8.4"),
        .package(
            url: "https://github.com/HealsCodes/ogg-swift",
            from: "1.3.5"
        )
    ],
    targets: [
        // To debug with a local framework
//        .binaryTarget(name: "YbridOpus", path: "YbridOpus.xcframework"),
        .target(name: "Copustools", path: "Sources/SupportingFiles/Dependencies/Copustools"),
        .target(
            name: "SwiftOGG",
            dependencies: [
                "YbridOpus",
                .product(name: "LibOgg", package: "ogg-swift"),
                "Copustools"
            ],
            path: "Sources/SwiftOgg"
        ),
        .testTarget(name: "EncoderDecoderTests", dependencies: ["SwiftOGG"], resources: [.process("Resources")]),
    ]
)
