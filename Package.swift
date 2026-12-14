// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillOctopusAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "OctopusAdapter", targets: ["OctopusAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/sigmob-sdk/WindMillSDK-RC-spm.git", exact: "5.12.0"),
        .package(url: "https://gitee.com/zy_octopus/octopus_ios_sdk.git", exact: "26.11.19")
    ],
    targets: [
        .binaryTarget(name: "WindMillOctopusAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/76a3e4a3043083c1c5d412b4bd6f68186c3bdfc07289d6c6c8add25c6a0fd5aa/WindMillOctopusAdapter.xcframework.zip", checksum: "76a3e4a3043083c1c5d412b4bd6f68186c3bdfc07289d6c6c8add25c6a0fd5aa"),
        .target(name: "OctopusAdapterSupport", dependencies: [
            .target(name: "WindMillOctopusAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "OctopusSDK", package: "octopus_ios_sdk")
        ])
    ]
)
