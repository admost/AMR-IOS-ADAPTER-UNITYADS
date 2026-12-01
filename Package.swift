// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "AMRAdapterUnity",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AMRAdapterUnity",
            targets: ["AMRAdapterUnity"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.85")
    ],
    targets: [
        .target(
            name: "AMRAdapterUnity",
            dependencies: [
                "AMRAdapterUnityLib",
                "UnityAdsLib",
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterUnity",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterUnityLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-UNITYADS/releases/download/4.22.0/AMRAdapterUnity.xcframework.zip",
            checksum: "31d43cf5fab36845104b6a00a5325cfd34403553b101ac0b2b44df849d8e66b4"
        ),
        .binaryTarget(
            name: "UnityAdsLib",
            url: "https://github.com/Unity-Technologies/unity-ads-ios/releases/download/4.22.0/UnityAds.zip",
            checksum: "2fa07953b2a35a041b80b581174425f06fb3cd91af8d1f50117717bf652e40ad"
        )
    ]
)
