import Flutter
import UIKit
import UserNotifications
import AVFoundation
import MediaPlayer

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
        if let error = error {
            print("❌ iOS Notification request error: \(error)")
        } else {
            print("🔔 iOS Notification permission granted: \(granted)")
        }
    }

    UNUserNotificationCenter.current().getNotificationSettings { settings in
        print("🔍 Native iOS authorization status: \(settings.authorizationStatus.rawValue)")
    }

    if let controller = window?.rootViewController as? FlutterViewController {
      let channel = FlutterMethodChannel(name: "race.audio.session",
                                         binaryMessenger: controller.binaryMessenger)

      channel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
        if call.method == "updateNowPlaying" {
          if let args = call.arguments as? [String: Any],
             let time = args["time"] as? String,
             let distance = args["distance"] as? String {

            var nowPlayingInfo: [String: Any] = [
              MPMediaItemPropertyTitle: "🏃 Race in Progress",
              MPMediaItemPropertyArtist: "Mielo App",
              MPMediaItemPropertyAlbumTitle: "Race Stats",
              MPNowPlayingInfoPropertyElapsedPlaybackTime: Date().timeIntervalSince1970
            ]

            nowPlayingInfo[MPMediaItemPropertyComposer] = "⏱ \(time) | 📏 \(distance)"
            MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo

            print("📲 Now Playing updated: \(time), \(distance)")
            result(true)
          } else {
            result(false)
          }
        } else {
          result(FlutterMethodNotImplemented)
        }
      }
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
