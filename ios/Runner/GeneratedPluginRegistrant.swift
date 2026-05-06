import UIKit
import Flutter

@UIApplicationMain
@objc class GeneratedPluginRegistrant : NSObject {
 public static func register(with registry: FlutterPluginRegistry) {
   // Generated plugin registration will be added here
 }
}

@main
class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller = window?.rootViewController as! FlutterViewController
    let batteryChannel = FlutterMethodChannel(name: "com.example.workshop/channel",
                                              binaryMessenger: controller.binaryMessenger)
    batteryChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
      result(FlutterMethodNotImplemented)
    }
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
