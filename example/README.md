# apple_lockdown_mode_example

Shows whether Lockdown Mode is enabled on the device.

## Integration tests

Run them on a simulator or a device where Lockdown Mode is off:

```sh
flutter test integration_test
```

A simulator has no switch for Lockdown Mode, but you can change the setting behind it. In a simulator, WebKit looks for it in the folder of the app:

```sh
flutter build ios --simulator --debug
xcrun simctl install booted build/ios/iphonesimulator/Runner.app
data=$(xcrun simctl get_app_container booted tech.codegrowers.applelockdownmode data)
xcrun simctl spawn booted defaults write "$data/Library/Preferences/.GlobalPreferences" LDMGlobalEnabled -bool true
flutter test integration_test --dart-define=LOCKDOWN_MODE=true
```

The test removes the app afterwards, and the setting with it. Whether an app that the user excluded from Lockdown Mode gets `false` only shows on a real device.
