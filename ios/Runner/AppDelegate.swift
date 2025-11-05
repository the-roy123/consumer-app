import UIKit
import Flutter
import FirebaseCore
import GoogleMaps
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    GMSServices.provideAPIKey("AIzaSyD7siDS5wiHnMH_PnEaLJIG-0-TxNjlNdE")

    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self
    }

    UNUserNotificationCenter.current().requestAuthorization(options: [.sound, .alert, .badge]) { granted, error in
      if granted {
        UIApplication.shared.registerForRemoteNotifications()
      }
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
