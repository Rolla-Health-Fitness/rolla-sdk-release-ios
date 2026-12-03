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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/App.xcframework.zip",
            checksum: "cc4188a935ffcf312fd3e69c9c2e1b384cd3aaeab77bf47d5d351a961c45a8b1"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/Flutter.xcframework.zip",
            checksum: "d8213e5d9c6bbf7aed9c8a0fdbb7731054109758e65161d84e3699ba758196df"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/camera_avfoundation.xcframework.zip",
            checksum: "8f931033b0408f66409819d96320b158a93f48803f3b263fceca87bfb405dfc1"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/connectivity_plus.xcframework.zip",
            checksum: "9fa2a006e7babfdff11a3b6ce289e9403ece69cc529603dd5db02bec7d9bd516"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/device_info_plus.xcframework.zip",
            checksum: "50906b6b118a7042955088cb3eef597d0d157130e0baa62d0dcf617bf65801f1"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "7ba433dfc1c4e7036750684d245f26c193577915ae2b7951beba11a22c5b308c"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/flutter_local_notifications.xcframework.zip",
            checksum: "00fb387e3eab36689d543c3ffecc63c2856a5a8c307bac84c17549cd197f869b"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/flutter_native_timezone_latest.xcframework.zip",
            checksum: "bbeae65fdd0b2d913582a7cf0e6a376217d6eaa0bc1d48c95963423224fadc1c"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/flutter_secure_storage.xcframework.zip",
            checksum: "2e3392fddcf12a756b9e17de33850ace82c2707a7f7678386ab0764bbb2c1537"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/flutter_web_auth_2.xcframework.zip",
            checksum: "313d97cc90d0db91f876e58fe4214e5d5e801cc1af4666f066e943ba2e6e29b9"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/geolocator_apple.xcframework.zip",
            checksum: "882b04b8901c258134d50aef3b23dd795743cc306ba26e7b37c04a1bc0f1695d"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/health.xcframework.zip",
            checksum: "08ec4c7fc93e8a438bc050b63412bd9e5a302ce9d8fe7eebea8317fde1a12724"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/image_picker_ios.xcframework.zip",
            checksum: "b981b2941c014a6a72af308baadbb0dfc2dff56a73c319aa7ef9e0d4c5debdbf"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/mapbox_maps_flutter.xcframework.zip",
            checksum: "60dd293bc697d8e5ed417f773a5c7782f87c3863a94f8c8b03d48a8957870038"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/MapboxCommon.xcframework.zip",
            checksum: "8c9f6c77f156eeb1e78683cb1684d41376e301f77c13b9cc2b98f8c592320bb1"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/MapboxCoreMaps.xcframework.zip",
            checksum: "50adf6a7a78d60c0622c4bcc9d03fc743acd1fa96217725db8c13b205cd30fad"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/MapboxMaps.xcframework.zip",
            checksum: "7dd69992e85e4b863d0bb74c40805252bcf51f959e2a6436a0de3d87d5d249c0"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/NordicDFU.xcframework.zip",
            checksum: "429757bae81af3aea86cdcbc3800203b86e716cc1e3384ef73b7cde3278f6a5e"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/package_info_plus.xcframework.zip",
            checksum: "b6bb25078535f6282ffb827e6a89d5ac68f753f68d918ce5776d480248cebe85"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/path_provider_foundation.xcframework.zip",
            checksum: "44b118242baf6c69d9c4abe273169435f17e418fd39bc57ac113eb023c98ea9b"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/permission_handler_apple.xcframework.zip",
            checksum: "fd602b3301e6ce857db3311641e065da348d143e7fc9e0b613c9d14405f2ca57"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/share_plus.xcframework.zip",
            checksum: "f5a187be4ba6cf026574b9ac4489aadd83e7c7ee9684979c23f5b92603e741c5"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/shared_preferences_foundation.xcframework.zip",
            checksum: "07f50371788a4b8ad0b39724933712be82fac99aea9b0654397ed8d0dac5b0e5"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/sqflite_darwin.xcframework.zip",
            checksum: "7782c7175a4a73e1cf0a53786d24358cd8ac40cf0aafc99bbb1469bf9663fd6a"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/Turf.xcframework.zip",
            checksum: "406d40320b9f30e592a6cd04e67165cd82c91b56c122d1d2b4fe5ff8d533a915"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/url_launcher_ios.xcframework.zip",
            checksum: "79791a37205767bbb3c90488655832e050b55a7827b325a874863b98eab139d9"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/video_player_avfoundation.xcframework.zip",
            checksum: "2b23032edc8ba7bb478baff7b2f124c8198e7ac195ffb7310ef356ab6ea335d2"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/wakelock_plus.xcframework.zip",
            checksum: "a812980540fb5f8d4b66a9ee046b11090a1cadf0742053a64a54705b49e2df59"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.1/ZIPFoundation.xcframework.zip",
            checksum: "d9768d6b5e046ac04469b4cdc3ff258448aa278075d096d2470f32724bbce2a3"
        )
    ]
)
