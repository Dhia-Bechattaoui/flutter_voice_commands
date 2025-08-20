// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "flutter_voice_commands",
    platforms: [
        .iOS(.v11)
    ],
    products: [
        .library(
            name: "flutter_voice_commands",
            targets: ["flutter_voice_commands"]),
    ],
    dependencies: [
        // Add any Swift dependencies here if needed
    ],
    targets: [
        .target(
            name: "flutter_voice_commands",
            dependencies: [],
            path: "Classes"),
        .testTarget(
            name: "flutter_voice_commandsTests",
            dependencies: ["flutter_voice_commands"]),
    ]
)
