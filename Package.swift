// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "UnitestProbeSwift",
    products: [.library(name: "UnitestProbeSwift", targets: ["UnitestProbeSwift"])],
    targets: [
        .target(name: "UnitestProbeSwift"),
        .testTarget(name: "UnitestProbeSwiftTests", dependencies: ["UnitestProbeSwift"]),
    ]
)
