// swift-tools-version:5.5
// Rolla SDK for iOS
//
// Usage in Xcode:
// PROJECT → Package Dependencies → Add Package Dependency
// URL: https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios.git

import PackageDescription

let package = Package(
    name: "RollaSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "RollaSDK",
            targets: ["RollaSDK"]
        )
    ],
    targets: [
        // ObjC plugin registrant (separate target: SwiftPM/Xcode doesn't allow mixed-language in one target)
        .target(
            name: "FlutterPluginRegistrant",
            dependencies: ["Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_blue_plus_darwin", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "geolocator_apple", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "FlutterPluginRegistrant",
            publicHeadersPath: "."
        ),

        // Swift wrapper API
        .target(
            name: "RollaSDK",
            dependencies: ["FlutterPluginRegistrant", "App", "Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_blue_plus_darwin", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "geolocator_apple", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "Sources"
        ),

        // Flutter module (Dart code compiled to native)
        .binaryTarget(
            name: "App",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/App.xcframework.zip",
            checksum: "a5bd7735141c0494f88bc6454f477cbcdf2c348ba4b9f53adf8b86ede8235877"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/Flutter.xcframework.zip",
            checksum: "53ca7b4abf996d59f3d487b27b3ed19e45f7eed81d457261d507a24a5bd336a6"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/camera_avfoundation.xcframework.zip",
            checksum: "afc306a0df2a713967dba73703f06bfb3b7de3e5aa9f9008fdf197d5e305f589"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/connectivity_plus.xcframework.zip",
            checksum: "48f702e1c487e9e366d34f42966f3f512debd86cffb0d057cf21ca3ac44962b0"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/device_info_plus.xcframework.zip",
            checksum: "aae8918fcdb3f75ed1d52a373f6fe35c3b1898cbcf627fb4b5dabe9f4d60b5b6"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "f025d3f2554f23d62fd89b03677d2f064c65c0837d5c3f7ad8ee2c793a568a4a"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/flutter_local_notifications.xcframework.zip",
            checksum: "e117561a221e30542493584b55d1c841049fc0f79cd7c6e575af6040b76d3e13"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/flutter_native_timezone_latest.xcframework.zip",
            checksum: "445d0ab712e5850d19b7be6b1aa3bcc3e67d7ee87332d55102e3c9491bdc51bd"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/flutter_secure_storage.xcframework.zip",
            checksum: "d5d9401a6db5beb88c9569c009572d16fffd1eef3c971be8c60cf41ba845aa61"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/flutter_web_auth_2.xcframework.zip",
            checksum: "62e1ed623a7f301016cd20ffdfdb81feb89922e93dc35b3d50b0902ad455f741"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/geolocator_apple.xcframework.zip",
            checksum: "373e77bf995f8f898355f8f413fe41761ed47812bb095c39c52b6193b98d7a1b"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/health.xcframework.zip",
            checksum: "a6ceee3b739cf122cd6d5bb7f91a728b34ee5f444ecd1c47130a74bbe52e3577"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/image_picker_ios.xcframework.zip",
            checksum: "073981ec87b3c945a92cd9c8f33c46cf90687fbbcc703ea7c4b0ffc410d197c9"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/mapbox_maps_flutter.xcframework.zip",
            checksum: "24976a308962e719b3c6b752a7211900896585aef4a8a8c4993eeb98ae6aa32e"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/MapboxCommon.xcframework.zip",
            checksum: "95a1339acbe2099766a797d503db93f030f5c56a6cece6137d46e9489be25d07"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/MapboxCoreMaps.xcframework.zip",
            checksum: "94f57d0601ed062811ef47256882315dcb5a3217e0481666b0086f133c67d638"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/MapboxMaps.xcframework.zip",
            checksum: "91e8f3581e658022a1f68aefde41d721d5d3c552b826c100a5d442fb37fa9283"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/NordicDFU.xcframework.zip",
            checksum: "f6c3228fcf6d680cf606449223bef507a9d32dbaaf6e9123c7fe61bc2f46fd47"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/package_info_plus.xcframework.zip",
            checksum: "6dd744c7fb5482996eca5a25d8229ec2b91f16d23093cab34c0708c88cddc679"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/path_provider_foundation.xcframework.zip",
            checksum: "249de42188afb48870f57af99e0b70dfb5fa2991680219accee61e9666fd81cd"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/permission_handler_apple.xcframework.zip",
            checksum: "057f57c9c9247f44111d8f268bef2b6c69dc72948df9f4a47f2ab98324762331"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/share_plus.xcframework.zip",
            checksum: "47cf8a3222ef90e2706a4e66d8cbb5727be9fc41833ff7e2a10d067214c8ca8f"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/shared_preferences_foundation.xcframework.zip",
            checksum: "e0c3bf01dbe8bfd94cba27ace9ecd1a0cf52ad752895f5ae3fd718705201e9b3"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/sqflite_darwin.xcframework.zip",
            checksum: "b1ed2a51b78f826c8d1d25dd33cf9248394e5b56c336bd0116d585de592d8cab"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/Turf.xcframework.zip",
            checksum: "5809c29852eed414a5f93e7d43556e6e7faf81a4dddeb3eea0eb9a96b7d7c5a2"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/url_launcher_ios.xcframework.zip",
            checksum: "9c6bc51ecfd73d7e090a6c2d3808289f551777d93aced8b5e31961d0c542f869"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/video_player_avfoundation.xcframework.zip",
            checksum: "6847108175a9bd6aa32e70e77a11d1c6067e214518198cc75c1c90d5cd09997b"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/wakelock_plus.xcframework.zip",
            checksum: "d13c17bddaf82e84fba8b3940b80b08adc7adefa9b160c674fc6b40a283775ea"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.3/ZIPFoundation.xcframework.zip",
            checksum: "31787c50e2e34c3dd1fc0e305cb47e82540a7fed953a4d9ae28f0ed8e602c247"
        )
    ]
)
