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
            dependencies: ["Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "FlutterPluginRegistrant",
            publicHeadersPath: "."
        ),

        // Swift wrapper API
        .target(
            name: "RollaSDK",
            dependencies: ["FlutterPluginRegistrant", "App", "Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "Sources"
        ),

        // Flutter module (Dart code compiled to native)
        .binaryTarget(
            name: "App",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/App.xcframework.zip",
            checksum: "400ce39af967d51748824627c9b032db7ea7a35be25c9b69215d534e14447e58"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/Flutter.xcframework.zip",
            checksum: "0051946dba40f2d758f39f86aee9906982bc370dea28cd3019972a92aba52d9f"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/camera_avfoundation.xcframework.zip",
            checksum: "6af57ad6545806cdb63ede9a485e9253c3a7a7c5f4b6e2ce4292073dff8d2aae"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/connectivity_plus.xcframework.zip",
            checksum: "453a69f3348dfb2a73d43e36cd3a9480777b87f9c9e8e22fe900dbc857e44d6a"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/device_info_plus.xcframework.zip",
            checksum: "e395b9e5f750326d6dccc45bd5d077b3c2a66f7183777628f45b87fbc4d66b43"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/flutter_local_notifications.xcframework.zip",
            checksum: "b4d4216887f586756956a6719a7c8e60de1bdec98e5ab5e9a79343a60ee14518"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/flutter_native_timezone_latest.xcframework.zip",
            checksum: "0d9dfcfb91772b5a12a2c26c6bc42ca743f7149775ec674a9b897baf51aeee3b"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/flutter_secure_storage.xcframework.zip",
            checksum: "3fe67f20441e74dd53c4e5627a741868861ab9be735e908e44bbdcddc5960a05"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/flutter_web_auth_2.xcframework.zip",
            checksum: "1e0d9af8a0e0e233dc06fcd43e1a374ac322276730a1ef2ed4b259f84540274b"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/health.xcframework.zip",
            checksum: "b098c429bb4c843bf9d2bbf93eb6a2df3191c88e64ffcf92d457923e2b44922a"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/image_picker_ios.xcframework.zip",
            checksum: "5b6c428ea0f3e312b6f2e4df9e72f7c4cd6113257da029ae6df0fc1f4aa67fee"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/mapbox_maps_flutter.xcframework.zip",
            checksum: "755ecba438cae42d22d916c77f5292698d52c091e88b4ad5d8d091b42db74e2d"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/MapboxCommon.xcframework.zip",
            checksum: "f0aaead689cf063c56039a705f1076f6e2163cfb7d7a3478b5b4f6a0aa6f1280"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/MapboxCoreMaps.xcframework.zip",
            checksum: "deccd25f602ac1883be147b27060c75f0fae23f9f304eaa00ca962207c8b2e65"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/MapboxMaps.xcframework.zip",
            checksum: "0b1e8bc61d41bfa002f2424dbd8efe118189e8dd883391c1c63d0c3bde32e27b"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/NordicDFU.xcframework.zip",
            checksum: "db9f7d701885eabf9e96315e278ca40a7a12f8cc047a824c5688e1ef9d415380"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/package_info_plus.xcframework.zip",
            checksum: "107e8ad2ec324bc17b60f63e48a39117d504562dacd6bf06b77b98b33b1e2809"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/path_provider_foundation.xcframework.zip",
            checksum: "7082cfcf44873201aedd47bcb808c0d90d48fd45c872632773ac6231a7360abd"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/permission_handler_apple.xcframework.zip",
            checksum: "b7038110130246aa03aa451aaaec688eb94a81dc98b8d44fe56b82e8f5d7dc26"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/share_plus.xcframework.zip",
            checksum: "c51531dc34b06dfb9f2519e31a85c9776c7ef43e09ac71b2b558e1b991031e99"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/shared_preferences_foundation.xcframework.zip",
            checksum: "bed1917484e7f9cf34f5aba63b4d554086950bd484ad27275408df7845edfefd"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/sqflite_darwin.xcframework.zip",
            checksum: "cd8d78ff2610eaa30ed4985e7801ef84505b4ebd2923be278eada4eb76932b8f"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/Turf.xcframework.zip",
            checksum: "46ef671e474f4d1af5e848bf6e0b03230c84db6c0b892d7c62ad4d9595989c99"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/url_launcher_ios.xcframework.zip",
            checksum: "9ee8bc35517446f9b7b6207ef086caa9ec8bb3c1ca9ac6b46ee027b00c9bcafc"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/video_player_avfoundation.xcframework.zip",
            checksum: "7f152c63b80bd0473f563cbb8220f7e8c1d7afb4c9ef4db76c1d274cb7845e46"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/wakelock_plus.xcframework.zip",
            checksum: "87ed65cf4f88071600bf4959a1ab3feefa70976c7fe0371b52c940e88dc4cf89"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.5/ZIPFoundation.xcframework.zip",
            checksum: "bf10ad1a48e3b4f5d838c02180d2b0ed9f488dc1dee7e52c01fa1ae561c2a5e2"
        )
    ]
)
