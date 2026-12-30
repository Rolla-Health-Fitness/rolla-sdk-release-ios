// swift-tools-version:5.9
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
    dependencies: [
        // Firmware updates. Brings ZIPFoundation. Same version as the podspec.
        .package(url: "https://github.com/NordicSemiconductor/IOS-DFU-Library", exact: "4.16.0")
    ],
    targets: [
        // ObjC plugin registrant (separate target: SwiftPM/Xcode doesn't allow mixed-language in one target)
        .target(
            name: "FlutterPluginRegistrant",
            dependencies: ["Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus"],
            path: "FlutterPluginRegistrant",
            publicHeadersPath: "."
        ),

        // Swift wrapper API
        .target(
            name: "RollaSDK",
            dependencies: [.product(name: "NordicDFU", package: "IOS-DFU-Library"), "FlutterPluginRegistrant", "App", "Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus"],
            path: "Sources"
        ),

        // Flutter module (Dart code compiled to native)
        .binaryTarget(
            name: "App",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/App.xcframework.zip",
            checksum: "6acab56dd0b80ee272bbcc0c8c0b3d8425e6a4160188a4803904923d50337db5"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/Flutter.xcframework.zip",
            checksum: "7d19da804f3e5aa4538f04f88420c09be2b390b602b2680ff0bf3b6e3ba5e8c5"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/camera_avfoundation.xcframework.zip",
            checksum: "92bc191b600cd2329c436718e01381be639c7fc54b989fb4fd5c28f94cab366a"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/connectivity_plus.xcframework.zip",
            checksum: "67a58153d53e421dbb34ea372e9e7cd4b529b32592755355d5cd220b2830b4be"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/device_info_plus.xcframework.zip",
            checksum: "c55e9a35d4f7067464ffa0d65a610f4c2d60636b8646327b9577ed7dd2cd7202"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/flutter_local_notifications.xcframework.zip",
            checksum: "740d18c0a7c8b8ac26dda2f868f2b3f706e6f9a5e0181d1af26d0fe97a24eb83"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/flutter_native_timezone_latest.xcframework.zip",
            checksum: "be7ed1b5cd8a9fffa308bf51a7cc60e984faa08531a7c8793ab9f61f7afa7914"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/flutter_secure_storage.xcframework.zip",
            checksum: "6fcf59ba747b01218ea8f8d79c260fb3df77500692e1b07b2ec3f32f07cd13ce"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/flutter_web_auth_2.xcframework.zip",
            checksum: "29f9ef9691d954fd99824212f2b6dc446c674bf81515d188b1e72bac6f0a498f"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/health.xcframework.zip",
            checksum: "4469395704c4a9bfa73a6a6359e2ad2366c72a5ed81469841871d0c49e877a9b"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/image_picker_ios.xcframework.zip",
            checksum: "526f6bdf6d86a8bd6cd8489b7cde6c57aea94ce7052fac8fe2817e8e6fd6eb20"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/mapbox_maps_flutter.xcframework.zip",
            checksum: "3982d725268ebd36fbd545079f46cec4bad00162f7e7f652d157ed9a0aec64bd"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/MapboxCommon.xcframework.zip",
            checksum: "252d230b63b0cb2711f3581fb45bba955d51002b2bd659e2d1eae4da6c5db1e8"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/MapboxCoreMaps.xcframework.zip",
            checksum: "c96a04fd53fffb7356741764428e096d56f1809cb16dd770883d60fc897c2b0c"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/MapboxMaps.xcframework.zip",
            checksum: "3d5b331516a376c076d68783a63ff9b157a6083e754108cbd4cac1f99bb726c4"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/package_info_plus.xcframework.zip",
            checksum: "f8c830d91da0a6a72fc1189e3824e484fd3a366827b3a8a7c2977f8e4fbed166"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/path_provider_foundation.xcframework.zip",
            checksum: "d0e616dd1b9b2efa53fb717321b5ab7bbebd670cc50edc7b93fc0f96fd8520fb"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/permission_handler_apple.xcframework.zip",
            checksum: "1a82232ac23c7ca865fb1429d4dd715089fab4daf347ebf780b562bf8c57e616"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/share_plus.xcframework.zip",
            checksum: "e75b8963351dc42fbe4ec4b353fa495bf11c89ab216a3e9dd767fbb6ae27ef7e"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/shared_preferences_foundation.xcframework.zip",
            checksum: "6cd55f96ba4292f9c39dd6ee7b447f092e1fd78148ccc83698fd4e9728c22625"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/sqflite_darwin.xcframework.zip",
            checksum: "9903fe0c87ce5ebe71e74df0fbbada6d558b66b629e3a27b0c1c5d962ec661da"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/Turf.xcframework.zip",
            checksum: "4b318061b4fd2ea7d38f9b1098694092360ee2477bd7475cf761f228b7b40e44"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/url_launcher_ios.xcframework.zip",
            checksum: "0877cd1c5647c5be8a646cb14f43d3ab8cc2042f6afefb3bbf97f06215651c8c"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/video_player_avfoundation.xcframework.zip",
            checksum: "3c1707be8f70895b44a347c1b92eddfcaa8e6ed7292e877c3593a047ef8db6ea"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.6/wakelock_plus.xcframework.zip",
            checksum: "249e96d2e6e7299f2680310187df0b1ef9bc28528abe62d4adb7bc4c178cd32f"
        )
    ]
)
