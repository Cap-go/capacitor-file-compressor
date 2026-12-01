// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorFileCompressor",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorFileCompressor",
            targets: ["FileCompressorPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "FileCompressorPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/FileCompressorPlugin"),
        .testTarget(
            name: "FileCompressorPluginTests",
            dependencies: ["FileCompressorPlugin"],
            path: "ios/Tests/FileCompressorPluginTests")
    ]
)
