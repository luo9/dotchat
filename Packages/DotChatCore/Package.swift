// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "DotChatCore",
    platforms: [.macOS(.v15)],
    products: [
        .library(name: "DotChatCore", targets: ["DotChatCore"]),
        .executable(name: "DotChatProbe", targets: ["DotChatProbe"])
    ],
    targets: [
        .target(name: "DotChatCore"),
        .executableTarget(name: "DotChatProbe", dependencies: ["DotChatCore"]),
        .testTarget(name: "DotChatCoreTests", dependencies: ["DotChatCore"])
    ],
    swiftLanguageModes: [.v6]
)
