import Flutter
import UIKit

public class AppleLockdownModePlugin: NSObject, FlutterPlugin {
    static let channelName = "tech.codegrowers.applelockdownmode/apple_lockdown_mode_plugin"

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: channelName, binaryMessenger: registrar.messenger())
        registrar.addMethodCallDelegate(AppleLockdownModePlugin(), channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard call.method == "IsLockdownModeEnabled" else {
            return result(FlutterMethodNotImplemented)
        }
        result((UserDefaults.standard.object(forKey: "LDMGlobalEnabled") as? Bool) ?? false)
    }
}
