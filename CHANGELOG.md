## 1.1.0

- Require Dart 3.14 and Flutter 3.50. Apps on an older Flutter keep getting 1.0.1.
- Require iOS 15, like Flutter 3.50 itself.
- Fix `isLockdownModeEnabled()` throwing on the web. It returns false there, like on other platforms without Lockdown Mode.
- Read the setting on every call instead of once at app start.
- Build CocoaPods and Swift Package Manager from the same source file, and declare the `FlutterFramework` dependency that Flutter asks for.
- Add integration tests that read the setting through the native plugin on a simulator.

## 1.0.1

- Add documentation comments to the public API
- Remove the deprecated Material import from the example

## 1.0.0

- Bump to SDK 3.10+
- Support Swift package manager

## 0.0.1

- Initial release.
