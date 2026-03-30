// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "omiigo-mouse",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "omiigo-mouse", targets: ["OmiigoMouseApp"])
    ],
    targets: [
        .executableTarget(
            name: "OmiigoMouseApp",
            path: "Sources/OmiigoMouseApp",
            swiftSettings: [
                .unsafeFlags(["-parse-as-library"])
            ],
            linkerSettings: [
                .linkedFramework("SwiftUI"),
                .linkedFramework("AppKit")
            ]
        )
    ]
)
