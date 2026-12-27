import Flutter
import WebKit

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
        result(isLockdownModeEnabled)
    }

    /// New preferences for a web page start with the state that the system has for this app.
    private var isLockdownModeEnabled: Bool {
        guard #available(iOS 16.0, *) else {
            return false
        }
        return WKWebpagePreferences().isLockdownModeEnabled
    }
}
