// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Plain",
    platforms: [.macOS(.v14)],
    products: [.executable(name: "Plain", targets: ["Plain"])],
    targets: [.executableTarget(name: "Plain")]
)
