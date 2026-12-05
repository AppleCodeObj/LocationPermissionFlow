// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "LocationPermissionFlow",
    platforms: [.iOS(.v16)],
    products: [.library(name: "LocationPermissionFlow", type: .static, targets: ["LocationPermissionFlow"])],
    targets: [.target(name: "LocationPermissionFlow")]
)
