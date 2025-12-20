// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "SaleSleuth",
    platforms: [.iOS(.v16), .macOS(.v13), .visionOS(.v1)],
    dependencies: [
        .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.2.0"),
        .package(url: "https://github.com/Eisenhuth/xivapi-swift.git", branch: "master"),
        .package(url: "https://github.com/Eisenhuth/universalis-swift.git", branch: "master"),
        .package(url: "https://github.com/onevcat/Rainbow", branch: "master")
    ],
    targets: [
        .executableTarget(
            name: "SaleSleuth",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                "xivapi-swift",
                "universalis-swift",
                "Rainbow"
            ]
        ),
    ]
)
