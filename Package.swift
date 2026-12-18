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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/App.xcframework.zip",
            checksum: "225e64aae2114f230e441d3ba0bb4503cbee5398a62eed3783eec0adc70592c5"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/Flutter.xcframework.zip",
            checksum: "2dfdf607f4366ea98dd672e4611458c14a95fc8b4a32e3301900995c15faf241"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/camera_avfoundation.xcframework.zip",
            checksum: "bcff43442dddede14f5edf31b0f27abfc67253ade66a0b2d9eb5e549a5ef9541"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/connectivity_plus.xcframework.zip",
            checksum: "8d3d3e7f4c0d0723049248224b3dc94752d496d9f1922b79dbe9aef6538272f2"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/device_info_plus.xcframework.zip",
            checksum: "d474f4f48d7d0ed3b77e37054c81dd9effd4087d92d83f336509efd62bbddbe0"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/flutter_local_notifications.xcframework.zip",
            checksum: "ac499fcf8c927c94d85219864a791a3023c1fa2414d6fd734bd149502760e6b0"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/flutter_native_timezone_latest.xcframework.zip",
            checksum: "1533b391aa584615d3d8fc8924e0c9ca6b24544b81b77eb03c1fa458a779d6e4"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/flutter_secure_storage.xcframework.zip",
            checksum: "0c2b9a7a57cbf9ecae29ed97501d65945bfb9a0620bee5fa487131ab911b9063"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/flutter_web_auth_2.xcframework.zip",
            checksum: "01304484619cc79cc6be617062c828687d54b65fb437bf76b216f88457aefd61"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/health.xcframework.zip",
            checksum: "107e31633727a1defcaf5dfb6d1d74b4da84b7e4f23f0dc29bb4bf7453809d9e"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/image_picker_ios.xcframework.zip",
            checksum: "c2366ff0655ffb672b797ac9bcbacce5ff4243b67fe50f3bf0e1a7f7f545ff29"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/mapbox_maps_flutter.xcframework.zip",
            checksum: "29ab4ccc3ae7b6fe664848d908bf3509a03a4c42cfd6c7383ad96716a29c36d6"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/MapboxCommon.xcframework.zip",
            checksum: "49f000f3bd06f1162f57a71db787031929cd78b83fd1169d1c932f3b80173d4a"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/MapboxCoreMaps.xcframework.zip",
            checksum: "5b57f5de3db93e53f269ab1036a22f3d9bfdb253711b897ce44a98db5104f1bf"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/MapboxMaps.xcframework.zip",
            checksum: "332ed346a1c519df802bfdbabeee507f4361efb9372f504ab022235b97f4fa77"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/NordicDFU.xcframework.zip",
            checksum: "d3de6f5044cebd2fe7a1d58e52766a823e5a6c81177aaadd15eb4e65192c3073"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/package_info_plus.xcframework.zip",
            checksum: "4de358329328b8b0b00765de14f3e2be80238be83e85bdc36f5d735a1c98851a"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/path_provider_foundation.xcframework.zip",
            checksum: "b625d3ffec9ee448287162fbff5884a03e94bcfc6bda24c50d58015ddab961d3"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/permission_handler_apple.xcframework.zip",
            checksum: "c2cfb28e9587826cf65a216f397e2d678c7ed26571ae563d40a347e00e3931a0"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/share_plus.xcframework.zip",
            checksum: "d3a427c5e17f2c284ad78f448b79430ee3e1f35926856700547bcf5a02b63d55"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/shared_preferences_foundation.xcframework.zip",
            checksum: "9c3c9746b7eb886f5b725d139cdde57604d54d626309a7db1d871094fac354f1"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/sqflite_darwin.xcframework.zip",
            checksum: "7bed4315918fee947764944da9089776c2c073195ebf5ef14920f7842f6feb82"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/Turf.xcframework.zip",
            checksum: "3f6ee30af8091fd25cef85d423be4ad2f8cadd3f3079973fd1486a2817d71a29"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/url_launcher_ios.xcframework.zip",
            checksum: "8c85a860f6dfe8a1915b4bc09bbf94b67f2d5e4a08e66a6713828e1cf7812154"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/video_player_avfoundation.xcframework.zip",
            checksum: "f76d3ae2506eef2a1936deb526d3420d8be873cb870756b3fd9033e0a03c12ea"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/wakelock_plus.xcframework.zip",
            checksum: "9f186db56fcfbc65ce950e990139e0e3777e1a0c8ea17b1ceab885267b05e028"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.4/ZIPFoundation.xcframework.zip",
            checksum: "102d66bdebb04b1c519be9556b5a4212413336c497e44910c1ed72c56577b85a"
        )
    ]
)
