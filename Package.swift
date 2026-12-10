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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/App.xcframework.zip",
            checksum: "630324197df1b0e75a0c164311a368f533fc8fc9da7cdea515cf55ba627652a4"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/Flutter.xcframework.zip",
            checksum: "ae03483afd5864efb4e1017c69cd6c225ef9438736dc0dca5b0bff3c50a97f45"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/camera_avfoundation.xcframework.zip",
            checksum: "0790c4fde04300bb98e869fe634a177759d0a4a67c44952ba2b8c36e577fdc2e"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/connectivity_plus.xcframework.zip",
            checksum: "c2e032d80c7378cd85a261a2db917974c5c7d0106b7702fc67a578fab9772461"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/device_info_plus.xcframework.zip",
            checksum: "cc125df3d88f9ff5d3159e8267d0b7d14bca8ef1b2b489265872cfd963c5f3d1"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "17cc459803302778be41b5e217d1565ac98cb7e1a8e8ac374af06a6369d28aa2"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/flutter_local_notifications.xcframework.zip",
            checksum: "535e722777e966d6e63c9c4360a7302a8495f0dfd040c9fccd055d2de6125e2d"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/flutter_native_timezone_latest.xcframework.zip",
            checksum: "b7f9ece25199c1ee58dccaa8804799ba50b2e8dd2444861ea7878235b6e73abd"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/flutter_secure_storage.xcframework.zip",
            checksum: "623c4658fe131c2cd1e8f4764e2b33841e3ab1e8d849eb01666655898fccc980"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/flutter_web_auth_2.xcframework.zip",
            checksum: "d3339d7fd0df4e825aca1c26719104dac0aaca7ef869f5f9378eb223656d0d52"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/geolocator_apple.xcframework.zip",
            checksum: "c72ea088b810bb32110e6e4d05d1b225848dc403e67ba64d23291443eb10a387"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/health.xcframework.zip",
            checksum: "867034239b01115ba2f5a5e998229f4168fb276aae197d926f22ea96a7ed5075"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/image_picker_ios.xcframework.zip",
            checksum: "02452ca37a473cffeceda3b6f54b25087fda0967e3b904c8124ec679836a60d7"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/mapbox_maps_flutter.xcframework.zip",
            checksum: "14489d9aa2cdf296f084aa4b96201af1fd77a3871ba4e2d66cf7d880747456dc"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/MapboxCommon.xcframework.zip",
            checksum: "319a4dcad587d058b99183a6e43334b15d9bfb071f5a85fb56bed2e056424c53"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/MapboxCoreMaps.xcframework.zip",
            checksum: "b38e6da192cabde2efca428f55a916db161d4d0ef04b469d31280420788db6f3"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/MapboxMaps.xcframework.zip",
            checksum: "4b220c930e3985b436e5454df1e2fd6fd6899252fc5983516cc1e8a559efb403"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/NordicDFU.xcframework.zip",
            checksum: "acd49d40880cca8937d348f44a938eb74210b27074e08a4992ec4a8fddc17d47"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/package_info_plus.xcframework.zip",
            checksum: "e5fbeedebda4158c0ac5a49589f67aa4a1e7e99615e591d7fdfa6bca3683b3fa"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/path_provider_foundation.xcframework.zip",
            checksum: "352bf687bd0404f915cbb4a23e27bc9b10c7dae2973241cde724c8d810caebd0"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/permission_handler_apple.xcframework.zip",
            checksum: "3511d8e1f49ecc09de67b4e9511b3749827feb03b23e83ef459bad8c07d1f2eb"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/share_plus.xcframework.zip",
            checksum: "c014b5ab05221cf4bf14c2e0cf19528b6a1008640d7a68bc603701f7878a6ba2"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/shared_preferences_foundation.xcframework.zip",
            checksum: "f67966bee91474a25dd70b6cfe60981f15fd4bb4e31b2e697673422f4ebceebd"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/sqflite_darwin.xcframework.zip",
            checksum: "080f704ed5f1631d3eb1ad861e11f8cce8c60ec016fc12748761e2b65cd87892"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/Turf.xcframework.zip",
            checksum: "302f69d27a32ae1a92e53f13633c9111463a4970731c6d4647f83be2bd0a55ef"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/url_launcher_ios.xcframework.zip",
            checksum: "ebb63d0be65245f42caf280987d3f5094038d2bd78d447f5358895899e49d77f"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/video_player_avfoundation.xcframework.zip",
            checksum: "c17dc56520ee1bc123f67cff79f2ccf71294be15e994d004cf031811f506dbc0"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/wakelock_plus.xcframework.zip",
            checksum: "2421f7a2ced2f00e3f609a42be54c201a2850cd9759a1ca5d9021cafd5cef535"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-ios/releases/download/0.2.2/ZIPFoundation.xcframework.zip",
            checksum: "746535067096eddedd489e371d37e00bdbb0699ed7b7404bdf3958ae44b97fb9"
        )
    ]
)
