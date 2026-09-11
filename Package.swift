// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "RetailBrainSDK",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "RetailBrainSDK", targets: ["RetailBrainSDKWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/MappedIn/ios.git", exact: "6.4.0")
    ],
    targets: [
        .binaryTarget(
            name: "RetailBrainSDKCore",
            url: "https://github.com/nadeemworkspace/RetailBrainSDKCore/releases/download/1.0.0/RetailBrainSDK.xcframework.zip",
            checksum: "04e73cde9b02c42f85e9f5329d669b40b50bf54a6a0cbe10564ba489d08da4ec"
        ),
        .binaryTarget(
            name: "VusionSDK",
            url: "https://github.com/nadeemworkspace/RetailBrainSDKCore/releases/download/1.0.0/VusionSDK.xcframework.zip",
            checksum: "8bd7c2dfa449e14c6755cc9d73626072d3623df501526d54eb8c25193bfb8fea"
        ),
        .target(
            name: "RetailBrainSDKWrapper",
            dependencies: [
                "RetailBrainSDKCore",
                "VusionSDK",
                .product(name: "Mappedin", package: "ios")
            ],
            path: "Sources/RetailBrainSDKWrapper"
        )
    ]
)
