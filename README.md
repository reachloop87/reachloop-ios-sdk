# Reachloop iOS SDK

Connects an iPhone app to [Reachloop](https://reachloop.org): the app
reports who its users are and what they do, and you send them push
notifications from the Reachloop dashboard.

Needs iOS 15 or newer. Brings no other libraries. Version 0.1.0.

The full guide, with your own SDK key filled in, is at
**https://reachloop.org/developers/ios**.

## Add it to your app

1. In Xcode choose **File > Add Package Dependencies…** and paste this
   address into the search field:

   ```
   https://github.com/reachloop87/reachloop-ios-sdk
   ```

2. Choose **Up to Next Major Version** and add the product **ReachloopSDK**
   to your app target.
3. Select the app target, **Signing & Capabilities**, **+ Capability**, and
   add **Push Notifications**.

## Start it

```swift
import UIKit
import UserNotifications
import ReachloopSDK

@main
class AppDelegate: UIResponder, UIApplicationDelegate, UNUserNotificationCenterDelegate {

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // The SDK key is on the Setup page of your app in the dashboard.
        Reachloop.start(sdkKey: "rl_...")
        UNUserNotificationCenter.current().delegate = self
        return true
    }

    // iOS gives the app its push token here. Pass it on.
    func application(_ application: UIApplication,
                     didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Reachloop.setPushToken(deviceToken)
    }

    // The person tapped a notification.
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        Reachloop.handleNotificationResponse(response)
        completionHandler()
    }
}
```

## Use it

```swift
// Ask for permission at a moment that makes sense to the person.
Reachloop.requestPushPermission { allowed in }

// After login, and at every start while logged in.
Reachloop.identify(userId: user.id, attributes: ["plan": "free"])

// Something the person did, and something that is true about them.
Reachloop.track("video_started", properties: ["video_id": "v42", "minute": 0])
Reachloop.setAttributes(["has_subscription": true])

// At logout.
Reachloop.logout()
```

## Pictures in notifications

iOS shows a picture only when the app has a Notification Service Extension.

1. In Xcode choose **File > New > Target… > Notification Service Extension**.
2. Select the new target and add **ReachloopNotificationService** under
   **General > Frameworks and Libraries**. Not `ReachloopSDK`.
3. Replace the whole content of the file Xcode made with:

```swift
import ReachloopNotificationService

final class NotificationService: ReachloopServiceExtension {}
```

## What is in this repository

The SDK in compiled form, for iPhones, iPads and the Simulator. The terms
of use are in [LICENSE.md](LICENSE.md).
