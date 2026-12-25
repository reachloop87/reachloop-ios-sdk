// swift-tools-version: 5.9
import PackageDescription

// The Reachloop iOS SDK, compiled.
//
//   ReachloopSDK                  for the app itself
//   ReachloopNotificationService  for the Notification Service Extension
//                                 (shows the picture of a rich notification)
let package = Package(
    name: "Reachloop",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "ReachloopSDK", targets: ["ReachloopSDK"]),
        .library(name: "ReachloopNotificationService", targets: ["ReachloopNotificationService"]),
    ],
    targets: [
        .binaryTarget(name: "ReachloopSDK", path: "ReachloopSDK.xcframework"),
        .binaryTarget(name: "ReachloopNotificationService", path: "ReachloopNotificationService.xcframework"),
    ]
)
