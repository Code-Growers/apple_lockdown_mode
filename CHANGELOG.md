## 1.2.0

- Ask WebKit for the state through [`isLockdownModeEnabled`](https://developer.apple.com/documentation/webkit/wkwebpagepreferences/islockdownmodeenabled), which Apple documents, instead of reading a system setting that it does not document.
- The result should now be `false` in an app that the user excluded from Lockdown Mode. It used to be `true` there. This follows from the source code of WebKit and is not tested on a device, because a simulator cannot show it.
- WebKit remembers the state while the app runs, so a change can need a restart of the app. Turning Lockdown Mode on restarts the device anyway.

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
