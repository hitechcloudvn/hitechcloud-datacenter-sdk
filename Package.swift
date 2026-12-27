// swift-tools-version:5.9
// Swift Package for the HiTechCloud Data Center SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudDatacenter",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudDatacenter", targets: ["HiTechCloudDatacenter"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudDatacenter",
            path: "swift/Sources/HiTechCloudDatacenter"
        ),
        .testTarget(
            name: "HiTechCloudDatacenterTests",
            dependencies: ["HiTechCloudDatacenter"],
            path: "swift/Tests/HiTechCloudDatacenterTests"
        ),
        .executableTarget(
            name: "HiTechCloudDatacenterExample",
            dependencies: ["HiTechCloudDatacenter"],
            path: "swift/Examples/Basic"
        ),
    ]
)
